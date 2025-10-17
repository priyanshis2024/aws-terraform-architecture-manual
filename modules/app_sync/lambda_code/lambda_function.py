import boto3
import os

# Initialize clients
ssm = boto3.client("ssm")
sns = boto3.client("sns")

dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table(os.environ.get("TABLE_NAME", "dev-users"))

# Get SNS Topic ARN from SSM
def get_sns_topic_arn():
    response = ssm.get_parameter(
        Name='/dev/lambda/sns_topic_arn',  # adjust prefix for your environment
        WithDecryption=True
    )
    return response['Parameter']['Value']

def lambda_handler(event, context):
    print("Event:", event)

    sns_topic_arn = get_sns_topic_arn()

    sns.publish(
        TopicArn=sns_topic_arn,
        Message="Hello from Lambda triggered event!"
    )

    # Correct way to get fieldName
    info = event.get("info", {})    
    print("Info:", info)

    field = event.get("info", {}).get("fieldName")
    print("Field:", field)

    if field == "createUser":
        user = event.get("arguments", {})
        print("User:", user)
        table.put_item(Item=user)
        return user
    
    if field == "getAllUsers":
        response = table.scan()
        print("Response:", response)
        return response.get("Items", [])
    
    print("Message sent to SNS")
    return {"error": "Unknown field"}