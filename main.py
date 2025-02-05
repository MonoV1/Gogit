import requests
from requests.auth import HTTPBasicAuth

def get_router_history(router_ip, username, password):
    try:
        # Endpoint para logs (varia conforme o roteador)
        url = f"http://{router_ip}/logs"
        
        # Autenticação básica
        auth = HTTPBasicAuth(username, password)
        
        # Faz a requisição
        response = requests.get(url, auth=auth)
        
        if response.status_code == 200:
            print("Histórico do roteador:")
            print(response.text)
        else:
            print(f"Erro ao acessar o roteador: {response.status_code}")
    except Exception as e:
        print(f"Erro: {e}")

if __name__ == "__main__":
    # Configurações do roteador
    router_ip = input("Digite o IP do roteador (ex: 192.168.1.1): ")
    username = input("Digite o nome de usuário: ")
    password = input("Digite a senha: ")
    
    # Obtém o histórico
    get_router_history(router_ip, username, password)