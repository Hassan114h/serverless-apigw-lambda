import json
import boto3
import os

client = boto3.client('dynamodb')
eventbridge = boto3.client('events')

def lambda_handler(event, context):
    body = json.loads(event['body'])

    username = body['username']
    first_name = body['first_name']
    last_name = body['last_name']
    age = body['age']
    CustomerID = body['CustomerID']

    # Step 1: Validate customer information
    try:
        int(age)
        int(CustomerID)

    except (ValueError, TypeError):
        return {
            'statusCode': 400,
            'body': json.dumps({
                'message': 'Age and/or CustomerID must be integers'
            })
        }

    # Step 2: Insert customer into DynamoDB
    response = client.put_item(
        TableName='Order_Table',
        Item={
            'username': {'S': username},
            'first_name': {'S': first_name},
            'last_name': {'S': last_name},
            'age': {'N': age},
            'CustomerID': {'N': CustomerID}
        }
    )

    # Step 3: Publish event to EventBridge
    event_response = eventbridge.put_events(
        Entries=[
            {
                'Source': 'customer.service',
                'DetailType': 'item.created',
                'Detail': json.dumps({
                    'CustomerID': CustomerID,
                    'username': username,
                    'first_name': first_name,
                    'last_name': last_name,
                    'age': age
                }),
            }
        ]
    )

    # Step 4: Return response
    return {
        'statusCode': 201,
        'body': json.dumps({
            'message': 'Customer created successfully',
            'CustomerID': CustomerID
        })
    }