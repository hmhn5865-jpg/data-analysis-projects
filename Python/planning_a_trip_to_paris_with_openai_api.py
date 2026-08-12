# Project: Planning a Trip to Paris with the OpenAI API
# Build an AI-powered travel guide for Paris using the OpenAI API

from openai import OpenAI

# Define the model
model = "gpt-4o-mini"

# Define the client
client = OpenAI()

# Start the conversation
conversation = [
    {
        "role": "system",
        "content": "You are an expert Paris travel guide who provides accurate and concise answers about Paris."
    }
]

questions = [
    "How far away is the Louvre from the Eiffel Tower (in miles) if you are driving?",
    "Where is the Arc de Triomphe?",
    "What are the must-see artworks at the Louvre Museum?"
]

# Ask each question and store the conversation
for question in questions:
    conversation.append(
        {"role": "user", "content": question}
    )

    response = client.chat.completions.create(
        model=model,
        messages=conversation,
        temperature=0.0,
        max_tokens=100
    )

    conversation.append(
        {
            "role": "assistant",
            "content": response.choices[0].message.content
        }
    )

print(conversation)
