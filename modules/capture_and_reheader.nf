process capture_and_reheader {

  publishDir "$samples.projectResultsDir/variants", mode: 'copy', overwrite: true
  label 'reheader'
   module = [ params.bedToolsVersion, params.bcfToolsVersion, params.htsLibVersion ]

  input: 
    tuple val(samples), path(genotypedVCFgz_in), path(vcf_index), path(gvcf_files) 

    output:
    tuple val(samples), path("*.captured.vcf.gz")

shell:  

  
  template 'capture_and_reheader.sh'

  stub:
	"""
   touch "${samples.externalSampleID}.captured.vcf.gz"
  """
}