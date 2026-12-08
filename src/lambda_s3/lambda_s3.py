import json
import boto3
import os

s3 = boto3.client('s3')

def lambda_handler(event, context):
    print("Event received from EventBridge:")
    print(json.dumps(event, indent=2))
    # Extract customer information from EventBridge
    customer = event['detail']

    CustomerID = customer['CustomerID']

    # Store the event in S3
    response = s3.put_object(
        Bucket='event2131-tf-bucket',
        Key=f'customers/{CustomerID}.json',
        Body=json.dumps(event),
        ContentType='application/json'
    )

    print(f"Customer event {CustomerID} saved to S3")

    return {
        'statusCode': 200,
        'body': json.dumps({
            'message': 'Event processed successfully',
            'CustomerID': CustomerID
        })
    }