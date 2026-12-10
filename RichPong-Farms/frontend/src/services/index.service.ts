export interface TestResponse {
  cached?: boolean;
  message?: string;
}

const apiUrl = process.env.REACT_APP_API_URL ?? "/";

// test route
export const test = async (): Promise<TestResponse> => {
  const response = await fetch(apiUrl);

  if (!response.ok) {
    throw new Error(`Request failed with status ${response.status}`);
  }

  return response.json();
};
