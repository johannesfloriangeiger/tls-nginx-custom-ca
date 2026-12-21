import requests
import sys

def main():
    host = sys.argv[1]

    try:
        if len(sys.argv) > 2:
            certificate_authority_path = sys.argv[2]
            response = requests.get(host, verify=certificate_authority_path)
        else:
            response = requests.get(host)

        print(response.status_code)
    except:
        print('000')

if __name__ == "__main__":
    main()