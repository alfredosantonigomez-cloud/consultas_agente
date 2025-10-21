"# consultas_agente" 
# 🧠 RAG Local con Ollama: Comparativa de Enfoques

Este repositorio documenta tres implementaciones distintas de agentes RAG (Retrieval-Augmented Generation) ejecutados de forma completamente local, sin depender de servicios externos. Todos los proyectos utilizan modelos alojados en Ollama y están diseñados para preservar la privacidad, maximizar la extensibilidad y facilitar la comparación entre frameworks.

## 📦 Estructura del Repositorio

rag-local-comparativo/ ├── langchain_puro/ │ ├── main.py │ ├── utils.py │ └── README.md ├── crewai_langchain/ │ ├── agents.py │ ├── tasks.py │ ├── main.py │ └── README.md ├── llamaindex_ollama/ │ ├── agent_workflow.py │ ├── settings.py │ ├── main.py │ └── README.md ├── docs/ │ ├── comparativa.pdf │ └── slides_google/ └── README.md ← este archivo


---

## 🚀 Objetivo

Explorar y comparar tres enfoques para construir agentes RAG locales:

1. **LangChain puro**: flujo secuencial y control total del pipeline.
2. **Crew AI + LangChain**: arquitectura multiagente con roles especializados.
3. **LlamaIndex + Ollama**: enfoque declarativo, asincrónico y extensible.

---

## 🛠️ Requisitos

- Python 3.10+
- Ollama instalado y corriendo localmente (`ollama run qwen:3b` o similar)
- Modelos compatibles con embeddings (`qwen`, `mistral`, etc.)
- FAISS (`pip install faiss-cpu`)
- HuggingFace (`pip install sentence-transformers`)
- LangChain (`pip install langchain`)
- Crew AI (`pip install crewai`)
- LlamaIndex (`pip install llama-index`)

---

## 📁 Descripción de los Proyectos

### 1. LangChain puro

- Flujo manual: carga, chunking, embeddings, FAISS, generación.
- Control total sobre cada paso.
- Ideal para entornos minimalistas y debugging fino.

### 2. Crew AI + LangChain

- Agentes definidos con roles (`retriever`, `responder`).
- Trazabilidad clara y modularidad alta.
- Requiere configuración explícita de tareas y agentes.

### 3. LlamaIndex + Ollama

- Uso de `Settings` globales para LLM y embeddings.
- `AgentWorkflow` para combinar herramientas asincrónicas.
- Flujo declarativo y extensible.

---

## 🧪 Errores Detectados y Soluciones

Cada proyecto incluye su propio `README.md` con los errores encontrados y cómo se resolvieron. Algunos comunes:

- Simulación de `OPENAI_API_KEY` para compatibilidad con Ollama.
- Conversión de embeddings para FAISS.
- Ajuste de `chunk_size` y `context_window`.
- Refactorización para asincronía (`asyncio.run()` en LlamaIndex).

---

## 📊 Comparativa Técnica

| Criterio                | LangChain puro   | Crew AI + LangChain | LlamaIndex + Ollama      |
|-------------------------|------------------|---------------------|--------------------------|
| Modularidad             | Media            | Alta                | Alta                     |
| Asincronía              | No               | No                  | Sí                       |
| Trazabilidad            | Limitada         | Clara por agente    | Clara por herramienta    |
| Embeddings              | Ollama HTTP      | Ollama HTTP         | HuggingFace + Ollama     |
| Recuperación semántica  | FAISS manual     | FAISS manual        | Integrada                |
| Facilidad de depuración | Alta             | Media               | Media                    |

---

## 📚 Documentación y Presentación

- [Comparativa en Google Slides](docs/slides_google/)
- [Informe técnico PDF](docs/comparativa.pdf)

---

## 🧩 Próximos pasos

- Validación automática de respuestas  
- Interfaz CLI o web para usuarios finales  
- Métricas de precisión y rendimiento  
- Logging estructurado y monitorización  

---

## 🧑‍💻 Autor

**Alfredo**  
Desarrollador independiente enfocado en agentes de IA locales, privacidad y eficiencia.  
Especializado en Python, Ollama, FAISS, LangChain, Crew AI y LlamaIndex.

---

## 📄 Licencia

Este repositorio se distribuye bajo la licencia MIT.  
Puedes usar, modificar y compartir libremente con atribución.

