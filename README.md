# Event-Driven Serverless API on AWS

## Overview

An end-to-end serverless application that processes customer information
using AWS API Gateway, Lambda, DynamoDB, EventBridge and S3.

The infrastructure is provisioned using reusable Terraform modules, with
separate development and production environments. LocalStack is used to
develop and test infrastructure locally before deploying to AWS.

## Event Flow

1. A client sends a POST request to API Gateway.
2. API Gateway invokes the first Lambda function.
3. The Lambda function validates the customer's age and CustomerID.
4. Customer information is inserted into DynamoDB.
5. An `item.created` event is published to the default EventBridge event bus.
6. An EventBridge rule matches the event source and detail type.
7. EventBridge asynchronously invokes the second Lambda function.
8. The second Lambda function stores the event as a JSON object in S3.
9. CloudWatch provides logging and monitoring for both Lambda functions.
    
## Repository Structure

```text
serverless-apigw-lambda/
├── .github/
│   └── workflows/
├── environments/
│   ├── dev/
│   └── prod/
├── modules/
│   ├── apigw/
│   ├── cloudwatch/
│   ├── ddb_s3/
│   ├── eventbridge/
│   ├── iam/
│   └── lambda/
└── src/
    ├── lambda_ddb/
    │   └── lambda_ddb.py
    └── lambda_s3/
        └── lambda_s3.py

```
## End-to-End Testing and Validation

The serverless architecture was tested by submitting customer data
through API Gateway and verifying that the data was successfully
stored in DynamoDB and asynchronously processed into Amazon S3.

### 1. Successful API Request

A POST request was submitted to API Gateway, returning an
HTTP 201 Created response.

![alt text](image-3.png)

### 2. Customer Data Stored in DynamoDB

The customer information was successfully validated and persisted
in the DynamoDB Order_Table.

![alt text](image-4.png)

### 3. Event-Driven Processing and S3 Storage

EventBridge triggered the second Lambda function, which processed
the customer event and stored it as a JSON object in Amazon S3.

![alt text](image-5.png)

## Future Improvements

Although the application is functional, several improvements
have been identified to enhance its reliability, scalability
and security. 

- **Amazon SQS:** Introduce an SQS queue between EventBridge and
  the second Lambda function to buffer events.

- **Enhanced Input Validation:** Improve Lambda validation.

- **API Security:** Implement authentication and authorisation
  to prevent unauthorised access to the API.