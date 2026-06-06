from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session
from typing import List
from database import get_db
from models.evaluacion import EvaluacionNutricional
from schemas.evaluacion import EvaluacionCreate, EvaluacionResponse
from utils.auth import get_current_user
from models.user import Usuario

router = APIRouter(prefix="/evaluaciones", tags=["Evaluaciones"])

def calcular_oms(imc: float) -> str:
    if imc < 18.5: return "Bajo peso"
    elif imc < 25: return "Peso normal"
    elif imc < 30: return "Sobrepeso"
    else: return "Obesidad"

def calcular_frisancho(imc: float) -> str:
    percentil = int(imc * 10)
    categoria = "Por debajo del promedio" if imc < 18.5 else "Normal" if imc < 25 else "Por encima del promedio"
    return f"Percentil {percentil} - {categoria}"

@router.post("/", response_model=EvaluacionResponse)
def crear_evaluacion(evaluacion: EvaluacionCreate, db: Session = Depends(get_db), current_user: Usuario = Depends(get_current_user)):
    talla_m = evaluacion.talla / 100
    imc = round(evaluacion.peso / (talla_m ** 2), 2)
    nueva = EvaluacionNutricional(**evaluacion.model_dump(), imc=imc,
                                   resultado_oms=calcular_oms(imc),
                                   resultado_frisancho=calcular_frisancho(imc),
                                   creado_por=current_user.id)
    db.add(nueva)
    db.commit()
    db.refresh(nueva)
    return nueva

@router.get("/", response_model=List[EvaluacionResponse])
def listar_evaluaciones(db: Session = Depends(get_db), current_user: Usuario = Depends(get_current_user)):
    return db.query(EvaluacionNutricional).all()