package main 


import 
(
	"encoding/json"
	"net/http"
)

type Response struct {
	Message string `json:"message"`
}

func homeHandler(w http.ResponseWriter,r *http.Request){
	w.Header().Set("Content-Type","application/json")
	response := Response{
		Message: "Hello from go docker CI/CD",
	}

	json.NewEncoder(w).Encode(response)
}

func main(){
	http.HandleFunc("/",homeHandler)
	println("Server running on :8080")
	http.ListenAndServe(":8080",nil)
}

