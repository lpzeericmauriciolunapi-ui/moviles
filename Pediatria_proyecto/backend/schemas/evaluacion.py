from pydantic import BaseModel
from typing import Optional
from datetime import datetime

class EvaluacionCreate(BaseModel):
    paciente_id: Optional[int] = None
    edad: int
    genero: str
    peso: float
    talla: float

class EvaluacionResponse(BaseModel):
    id: int
    edad: int
    genero: str
    peso: float
    talla: float
    imc: float
    resultado_oms: str
    resultado_frisancho: str
    created_at: datetime

    class Config:
        from_attributes = True