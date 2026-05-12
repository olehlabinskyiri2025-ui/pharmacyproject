const { DynamoDBClient } = require("@aws-sdk/client-dynamodb");
const { DynamoDBDocumentClient, DeleteCommand } = require("@aws-sdk/lib-dynamodb");

const client = new DynamoDBClient({});
const docClient = DynamoDBDocumentClient.from(client);

exports.handler = async (event) => {
  try {
    const id = event.pathParameters?.id;
    if (!id) return { statusCode: 400, body: "Missing id in path" };

    const params = {
      TableName: process.env.TABLE_NAME,
      Key: { id }
    };
    
    await docClient.send(new DeleteCommand(params));
    
    return {
      statusCode: 204, 
      headers: { "Content-Type": "application/json", "Access-Control-Allow-Origin": "*" },
      body: ""
    };
  } catch (error) {
    console.error(error);
    return {
      statusCode: 500,
      headers: { "Content-Type": "application/json", "Access-Control-Allow-Origin": "*" },
      body: JSON.stringify({ error: error.message })
    };
  }
};
