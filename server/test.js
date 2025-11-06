// import OpenAI from 'openai';
// import readline from 'readline';
// import dotenv from 'dotenv';

// // Load environment variables
// dotenv.config();

// const openai = new OpenAI({
//   apiKey: process.env.API_KEY,
//   baseURL: 'https://integrate.api.nvidia.com/v1',
// });

// // Function to get user input
// const rl = readline.createInterface({
//   input: process.stdin,
//   output: process.stdout,
// });

// function askQuestion(query) {
//   return new Promise((resolve) => rl.question(query + "\n> ", resolve));
// }

// async function main() {
//   try {
//     console.log("\n🚗 Hey buddy! Welcome to **Suzuki Car Buddy!** 😃 Let's find your perfect ride!\n");

//     // Ask car-related questions
//     const budget = await askQuestion(
//       "💰 **What’s your budget?**\n(A) Under ₹8L (Affordable)\n(B) ₹8L - ₹12L (Mid-range)\n(C) ₹12L+ (Premium)"
//     );

//     const fuelType = await askQuestion(
//       "\n⛽ **Which fuel type do you prefer?**\n(A) Petrol (Smooth & cheaper upfront)\n(B) Diesel (Better mileage, powerful)\n(C) Hybrid (Eco-friendly, best mileage)"
//     );

//     const carType = await askQuestion(
//       "\n🚘 **What type of car do you like?**\n(A) Hatchback (Compact, city-friendly)\n(B) Sedan (Stylish, comfortable)\n(C) SUV (Spacious, powerful)"
//     );

//     const transmission = await askQuestion(
//       "\n⚙️ **Do you prefer automatic or manual?**\n(A) Automatic (Easier to drive)\n(B) Manual (More control, better mileage)"
//     );

//     const features = await askQuestion(
//       "\n🔍 **What’s most important to you?**\n(A) High safety rating (Airbags, ABS)\n(B) Luxury features (Sunroof, big touchscreen)\n(C) Sporty feel (Turbo engine, fast pickup)"
//     );

//     rl.close();

//     // Friendly, conversational system prompt
//     const messages = [
//       {
//         "role": "system",
//         "content": `You are a friendly car expert at Suzuki. 
//         Help the user pick a Suzuki car that **fits ONLY the category they selected** (SUV, Hatchback, Sedan). 
//         Keep it **fun and conversational**. Don't mix up categories.  
//         Example: If the user picks "SUV," **only recommend SUVs.**  
//         If the budget is low, suggest budget-friendly options first.  
//         If sporty performance is selected, suggest turbo models.  
//         Keep responses short, engaging, and direct.`
//       },
//       {
//         "role": "user",
//         "content": `Here are my choices:\n
//         Budget: ${budget}\n
//         Fuel Type: ${fuelType}\n
//         Car Type: ${carType}\n
//         Transmission: ${transmission}\n
//         Features: ${features}`
//       }
//     ];

//     console.log("\n🔍 Hang tight! Finding your perfect Suzuki... 🤔🚗\n");

//     // Send request to NVIDIA NIM API
//     const completion = await openai.chat.completions.create({
//       model: "thudm/chatglm3-6b",
//       messages,
//       temperature: 0.7, // Balanced randomness
//       max_tokens: 500,
//       stream: false, // Full response for better formatting
//     });

//     console.log("\n🚗 **Here’s the best Suzuki for you!** 🎉\n");
//     console.log(completion.choices?.[0]?.message?.content || "Hmm... Something went wrong. 😅 Try again?");

//   } catch (error) {
//     console.error("❌ Error:", error.response?.data || error.message);
//     rl.close();
//   }
// }

import OpenAI from 'openai';
import readlineSync from 'readline-sync';
import dotenv from 'dotenv';

// Load environment variables
dotenv.config();

const openai = new OpenAI({
  apiKey: process.env.API_KEY, // Set your NVIDIA NIM API Key in .env file
  baseURL: 'https://integrate.api.nvidia.com/v1',
});

async function getCarRecommendation(userInputs) {
  const response = await openai.chat.completions.create({
    model: "thudm/chatglm3-6b", // Using ChatGLM model for AI-based recommendations
    messages: [
      { "role": "system", "content": "You are a Suzuki car recommendation expert." },
      { "role": "user", "content": userInputs }
    ],
    temperature: 0.5,
    top_p: 1,
    max_tokens: 1024,
    stream: false,
  });

  return response.choices[0].message.content;
}

async function main() {
  console.log("🚗 Welcome to the Suzuki Car Finder!");

  // Step 1: Family Size
  const familySize = readlineSync.question("1️⃣ How many people will usually travel in the car? (4-5 / 6-7): ");

  // Step 2: Driving Terrain
  const terrain = readlineSync.question("2️⃣ Where will you drive most? (City & highways / Hills & rough roads / Mix of both): ");

  // Step 3: Priority
  const priority = readlineSync.question("3️⃣ What’s your top priority? (Best mileage / Comfort / Sporty feel): ");

  // Step 4: Luggage Space
  const luggageSpace = readlineSync.question("4️⃣ Do you need big luggage space? (Yes / No): ");

  // Step 5: Budget Flexibility
  const budgetFlexibility = readlineSync.question("5️⃣ Are you okay with slightly increasing the budget (~₹1-2L extra)? (Yes / No): ");

  // Create user input string
  const userInputs = `A Suzuki car is needed for a ${familySize} family. The car will be driven mostly on ${terrain}. The top priority is ${priority}. The user ${luggageSpace === 'Yes' ? 'needs' : 'does not need'} big luggage space. Budget flexibility: ${budgetFlexibility}. Recommend the best Suzuki car model.`

  console.log("\n⏳ Finding the best Suzuki car for you...\n");

  // Get AI-generated recommendation
  const recommendation = await getCarRecommendation(userInputs);

  console.log("🚘 **Recommended Suzuki Car:**");
  console.log(recommendation);
}

// Run the program
main();
