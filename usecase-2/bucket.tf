
terraform {
  backend "gcs" {
    bucket ="terraform--b"
    prefix = "statefile"
    
  }
}
provider "google" {
    project = "academic-veld-465813-n7"
    region = "us-east1"
}

#create a bucket
resource "google_storage_bucket" "firstbuckeet" {
    name = "terraform--g"
    location = "US"
  
}
 resource "local_file" "file1" {
     filename = "f.txt"
   content = "hello,my villagename is tanuku-town"
  
}

#upload local file file create first in left side file.txt

resource "google_storage_bucket_object" "onetextfile" {
    name = "f.txt"
    bucket = google_storage_bucket.firstbuckeet.name
    source = "f.txt"
  
}
# curl "https://storage.googleapis.com/terraform-buckttt/file.txt"
#Hi,my name is priya


# #make object or is a public
resource "google_storage_bucket_iam_member" "allusers" {
    bucket = google_storage_bucket.firstbuckeet.name
    role = "roles/storage.objectViewer"
    member = "allUsers"
  Ss
}


#particular person 
# resource "google_storage_bucket_iam_member" "priya" {
#     bucket = google_storage_bucket.firstbuckeet.name
#   role   = "roles/storage.objectViewer"
#   member = "serviceAccount:my-sa-519@academic-veld-465813-n7.iam.gserviceaccount.com" 
#   }#Create a Cloud Storage bucket, push a local file into it and make show all files must access.