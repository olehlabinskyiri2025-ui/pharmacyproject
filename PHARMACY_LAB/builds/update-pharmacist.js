const { DynamoDBClient } = require("@aws-sdk/client-dynamodb");
const { DynamoDBDocumentClient, UpdateCommand } = require("@aws-sdk/lib-dynamodb");

const client = new DynamoDBClient({});
const docClient = DynamoDBDocumentClient.from(client);

exports.handler = async (event) => {
  try {
    const id = event.pathParameters?.id;
    if (!id) return { statusCode: 400, body: "Missing id in path" };

    const body = JSON.parse(event.body || "{}");
    let updateExpression = "set";
    let expressionAttributeValues = {};
    
    if (body.firstName) {
      updateExpression += " firstName = :f,";
      expressionAttributeValues[":f"] = body.firstName;
    }
    if (body.lastName) {
      updateExpression += " lastName = :l,";
      expressionAttributeValues[":l"] = body.lastName;
    }

    if (updateExpression === "set") return { statusCode: 400, body: "No update fields provided" };
    updateExpression = updateExpression.slice(0, -1);

    const params = {
      TableName: process.env.TABLE_NAME,
      Key: { id },
      UpdateExpression: updateExpression,
      ExpressionAttributeValues: expressionAttributeValues,
      ReturnValues: "ALL_NEW"
    };

    const data = await docClient.send(new UpdateCommand(params));
    return {
      statusCode: 200,
      headers: { "Content-Type": "application/json", "Access-Control-Allow-Origin": "*" },
      body: JSON.stringify(data.Attributes)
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
