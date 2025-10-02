# -----------------------------
# Configure accounts after they've been created by Control Tower
# -----------------------------

import boto3
import logging
from string import Template

LOGGER = logging.getLogger()
LOGGER.setLevel(logging.INFO)
logging.basicConfig()

DRY_RUN = False
PROFILE_NAME = None

# Reuse the existing Control Tower role already present in each account
ASSUMED_PROFILE_NAME = Template(
    'arn:aws:iam::$acct_num:role/AWSControlTowerExecution')

session = boto3.Session(profile_name=PROFILE_NAME)
STS_CLIENT = session.client('sts')
SECRET_CLIENT = session.client('secretsmanager')


def get_target_credentials(account_number, region='us-east-1'):
    LOGGER.info(f'Creating credential session for {account_number}')

    # Get credentials for the new account
    assumed_role_object = STS_CLIENT.assume_role(
        RoleArn=ASSUMED_PROFILE_NAME.substitute(acct_num=account_number),
        RoleSessionName="NewAccountSetupLambda"
    )

    credentials = assumed_role_object['Credentials']

    return boto3.Session(
        region_name=region,
        aws_access_key_id=credentials['AccessKeyId'],
        aws_secret_access_key=credentials['SecretAccessKey'],
        aws_session_token=credentials['SessionToken'],
    )


def remove_default_vpcs(account_number, session):
    '''
    Loop through every region and remove the default VPC if it exists 
    '''
    REGIONS = session.get_available_regions(
        'ec2', partition_name='aws', allow_non_regional=False)

    LOGGER.debug(f'Region list {REGIONS}')
    LOGGER.info(
        f'Removing default VPCs all regions for account {account_number}')

    for region in REGIONS:
        LOGGER.info(f'Checking region {region}')
        EC2_CLIENT = session.client('ec2', region_name=region)

        # get default vpc
        try:
            LOGGER.info(f'Searching for default VPC in {region}')
            response = EC2_CLIENT.describe_vpcs(
                Filters=[
                    {
                        'Name': 'isDefault',
                        'Values': [True]
                    },
                ]
            )
            default_vpcs = list(
                map(lambda x: x.get('VpcId'), response.get('Vpcs')))
            LOGGER.info(f'Default VPC {default_vpcs} found')
        except Exception as e:
            LOGGER.info(f'No default VPC found, skipping region')
            continue

        # get internet gateway
        try:
            LOGGER.info('Searching for internet gateways in {default_vpcs}')
            response = EC2_CLIENT.describe_internet_gateways(
                Filters=[
                    {
                        'Name': 'attachment.vpc-id',
                        'Values': [default_vpcs]
                    },
                ]
            )
            igws = list(map(lambda x: x.get('InternetGatewayId'),
                        response.get('InternetGateways')))
            LOGGER.info(f'Internet gateway {igws} found')
        except Exception as e:
            LOGGER.info(f'No internet gateways found')

        # get subnets
        try:
            LOGGER.info('Searching for subnets in {default_vpcs}')
            response = EC2_CLIENT.describe_subnets(
                Filters=[
                    {
                        'Name': 'vpc-id',
                        'Values': [default_vpcs]
                    },
                ]
            )
            subnets = list(
                map(lambda x: x.get('SubnetId'), response.get('Subnets')))
            LOGGER.info(f'Subnets {subnets} found')
        except Exception as e:
            LOGGER.info(f'No subnets found')

        # delete the resourcs we found
        for igw in igws:
            LOGGER.info(f'Removing {igw} (DRY-RUN={DRY_RUN})')
            try:
                response = EC2_CLIENT.delete_internet_gateway(
                    DryRun=DRY_RUN,
                    InternetGatewayId=igws
                )
            except Exception as e:
                LOGGER.info(f'Failed to remove {igw}')
                LOGGER.info(e)

        for subnet in subnets:
            try:
                LOGGER.info(f'Removing {subnet} (DRY-RUN={DRY_RUN})')
                response = EC2_CLIENT.delete_subnet(
                    DryRun=DRY_RUN,
                    SubnetId=subnet
                )
            except Exception as e:
                LOGGER.info(f'Failed to remove {subnet}')
                LOGGER.info(e)

        for vpc in default_vpcs:
            try:
                LOGGER.info(f'Removing {vpc} (DRY-RUN={DRY_RUN})')
                response = EC2_CLIENT.delete_vpc(
                    DryRun=DRY_RUN,
                    VpcId=vpc
                )
            except Exception as e:
                LOGGER.info(f'Failed to remove {vpc}')
                LOGGER.info(e)

    return


def set_account_password_policy(account_number, session):
    '''
    Set IAM Password policy defaults 
    '''
    try:
        LOGGER.info(f'Setting IAM password policy for {account_number}')
        IAM_CLIENT = session.resource('iam')
        account_password_policy = IAM_CLIENT.AccountPasswordPolicy()

        account_password_policy.update(
            MinimumPasswordLength=24,
            RequireSymbols=True,
            RequireNumbers=True,
            RequireUppercaseCharacters=True,
            RequireLowercaseCharacters=True,
            AllowUsersToChangePassword=True,
            MaxPasswordAge=365,
            PasswordReusePrevention=24,
            HardExpiry=False
        )
    except Exception as e:
        LOGGER.error(f'Failed to set IAM password policy for {account_number}')
        print(e)


def enable_s3_pab(account_number, session):
    '''
    Set IAM Password policy defaults 
    '''
    try:
        LOGGER.info(f'Setting S3 public access block for {account_number}')
        S3_CLIENT = session.client('s3control')
        S3_CLIENT.put_public_access_block(
            AccountId=account_number,
            PublicAccessBlockConfiguration={
                'BlockPublicAcls': True,
                'IgnorePublicAcls': True,
                'BlockPublicPolicy': True,
                'RestrictPublicBuckets': True
            }
        )
        LOGGER.info(f'Set S3 public access block for {account_number}')
    except Exception as e:
        LOGGER.error(
            f'Failed to set S3 public access block for {account_number}')


def enable_ebs_pab(account_number, session):
    '''
    Loop through every region and block EBS snapshot sharing 
    '''
    REGIONS = session.get_available_regions(
        'ec2', partition_name='aws', allow_non_regional=False)

    LOGGER.debug(f'Region list {REGIONS}')
    LOGGER.info(
        f'Disabling EBS Snapshot Sharing in all regions for account {account_number}')

    for region in REGIONS:
        try:
            EC2_CLIENT = session.client('ec2', region_name=region)
            response = EC2_CLIENT.enable_snapshot_block_public_access(
                State='block-new-sharing'
            )
            LOGGER.info(f'Disabled EBS Snapshot sharing in {region}')
        except Exception as e:
            LOGGER.info(f'Failed disabling EBS Snapshot sharing in {region}')
            continue

def set_imds_v2_defaults(account_number, session):
    '''
    Set IMDSv2 defaults for the new accounts 
    '''
    try:
        LOGGER.info(f'Setting IMDSv2 defaults for {account_number}')
        EC2_CLIENT = session.client('ec2')
        EC2_CLIENT.modify_instance_metadata_defaults(
            HttpTokens='required',
            HttpEndpoint='enabled',
            InstanceMetadataTags='enabled'
        )

        LOGGER.info(f'Set IMDSv2 defaults for {account_number}')
    except Exception as e:
        LOGGER.error(f'Failed to set IMDSv2 defaults for {account_number}')

def create_backup_slr(account_number, session):
    '''
    Create Backup Service SLR 
    '''
    try:
        LOGGER.info(f'Creating Backup SLR for {account_number}')
        IAM_CLIENT = session.client('iam')
        IAM_CLIENT.create_service_linked_role(
            AWSServiceName='backup.amazonaws.com'
        )
        LOGGER.info(f'Created Backup SLR for {account_number}')
    except Exception as e:
        LOGGER.error(f'Failed to create Backup SLR for {account_number}')


def lambda_handler(event, context):
    '''
    Setup new account 
    '''
    account_number = event.get('detail').get('serviceEventDetails').get(
        'createManagedAccountStatus').get('account').get('accountId')

    # Double check that we're triggering on the correct event
    event_name = event.get('detail').get('eventName')
    if event_name != 'CreateManagedAccount':
        LOGGER.error(
            f'Triggering event is not a new account {account_number}, aborting ')
        return False

    LOGGER.info(f'Processing new account {account_number}')

    session = get_target_credentials(account_number)

    # Remove any default VPCs
    remove_default_vpcs(account_number, session)

    # Set password defaults
    set_account_password_policy(account_number, session)

    # Turn on S3 public access block
    enable_s3_pab(account_number, session)

    # Turn on EBS public access block
    enable_ebs_pab(account_number, session)

    # Set IMDSv2 as default
    set_imds_v2_defaults(account_number, session)

    # Create Backup SLR
    create_backup_slr(account_number, session)

    LOGGER.info(f'Account setup complete for {account_number}')
    return
