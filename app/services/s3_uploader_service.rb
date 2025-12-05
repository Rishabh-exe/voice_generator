require "aws-sdk-s3"

class S3UploaderService
  def self.upload(file_path, filename)
    s3 = Aws::S3::Resource.new(
      endpoint: ENV["AWS_S3_ENDPOINT"],
      region: ENV["AWS_REGION"] || "us-east-1",
      access_key_id: ENV["AWS_ACCESS_KEY_ID"],
      secret_access_key: ENV["AWS_SECRET_ACCESS_KEY"],
      force_path_style: true
    )

    bucket = s3.bucket(ENV["S3_BUCKET"])
    obj = bucket.object(filename)

    obj.upload_file(file_path.to_s)

    signer = Aws::S3::Presigner.new(client: s3.client)
    signer.presigned_url(:get_object, bucket: ENV["S3_BUCKET"], key: filename, expires_in: 3600)
  end
end
