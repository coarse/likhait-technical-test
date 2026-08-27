import { useState, useEffect } from "react";
import { fetchCategories } from "../services/api";
import { Category } from "../types";

export function useCategories() {
  const [data, setData] = useState<Category[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const controller = new AbortController();
    fetchData(controller.signal);
  }, []);

  const fetchData = async (signal?: AbortSignal) => {
    try {
      setLoading(true);
      const responseData = await fetchCategories(signal);
      setData(responseData);
    } catch (error: any) {
      if (error.name === "AbortError") {
        return;
      }
      console.error("Error fetching categories:", error);
    } finally {
      if (signal?.aborted) {
        return;
      }
      setLoading(false);
    }
  };

  return {
    data,
    options: data.map((category) => ({
      value: category.id.toString(),
      label: `${category.icon} - ${category.name}`,
    })),
    loading,
    fetchData,
  };
}
