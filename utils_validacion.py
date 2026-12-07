import re
from datetime import datetime


class ValidationError(Exception):
    """Excepción lanzada cuando un campo no cumple con el tipo o formato esperado."""
    pass


def validar_solo_letras(valor, nombre_campo, obligatorio=True):
    valor = (valor or "").strip()
    if not valor:
        if obligatorio:
            raise ValidationError(f"El campo '{nombre_campo}' es obligatorio.")
        return ""
    if not re.fullmatch(r"[A-Za-zÁÉÍÓÚáéíóúÑñÜü\s]+", valor):
        raise ValidationError(f"El campo '{nombre_campo}' solo debe contener letras (no se permiten números ni símbolos).")
    return valor


def validar_telefono(valor, nombre_campo="Teléfono", obligatorio=True):
    valor = (valor or "").strip()
    if not valor:
        if obligatorio:
            raise ValidationError(f"El campo '{nombre_campo}' es obligatorio.")
        return ""
    if not re.fullmatch(r"\d{10}", valor):
        raise ValidationError(f"El campo '{nombre_campo}' debe contener exactamente 10 dígitos numéricos (ej. 6181234567).")
    return valor


def validar_alfanumerico(valor, nombre_campo, obligatorio=True):
    valor = (valor or "").strip()
    if not valor:
        if obligatorio:
            raise ValidationError(f"El campo '{nombre_campo}' es obligatorio.")
        return ""
    if not re.fullmatch(r"[A-Za-z0-9\-]+", valor):
        raise ValidationError(f"El campo '{nombre_campo}' solo admite letras, números y guiones.")
    return valor


def validar_tipo_sangre(valor):
    valor = (valor or "").strip().upper()
    validos = {"A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"}
    if valor not in validos:
        raise ValidationError("El 'Tipo de Sangre' debe ser válido: A+, A-, B+, B-, AB+, AB-, O+ u O-.")
    return valor


def validar_fecha(valor, nombre_campo="Fecha"):
    valor = (valor or "").strip()
    try:
        datetime.strptime(valor, "%Y-%m-%d")
        return valor
    except ValueError:
        raise ValidationError(f"El campo '{nombre_campo}' debe tener el formato AAAA-MM-DD (ej. 2026-11-23).")


def validar_hora(valor, nombre_campo="Hora"):
    valor = (valor or "").strip()
    try:
        datetime.strptime(valor, "%H:%M")
        return valor
    except ValueError:
        raise ValidationError(f"El campo '{nombre_campo}' debe tener el formato HH:MM en 24 horas (ej. 14:30).")