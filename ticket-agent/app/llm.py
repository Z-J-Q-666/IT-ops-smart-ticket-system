from functools import lru_cache

from langchain_openai import ChatOpenAI
from langchain_ollama import OllamaEmbeddings
import os


@lru_cache(maxsize=1)
def get_llm() -> ChatOpenAI:
    return ChatOpenAI(
        api_key=os.getenv("OPENAI_API_KEY"),
        base_url=os.getenv("OPENAI_BASE_URL"),
        model=os.getenv("LLM_MODEL"),
        temperature=os.getenv("LLM_TEMPERATURE")
    )


@lru_cache(maxsize=1)
def get_embedding() -> OllamaEmbeddings:
    # 向量化走本机 Ollama（EMBEDDING_MODEL 是模型名，如 bge-m3，不再是本地路径）
    # 结果缓存，避免每次请求都重建客户端
    return OllamaEmbeddings(
        model=os.getenv("EMBEDDING_MODEL", "bge-m3"),
        base_url=os.getenv("OLLAMA_BASE_URL", "http://127.0.0.1:11434"),
    )
