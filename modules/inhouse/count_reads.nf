process count_reads {
	def rawdata = file(params.samplesheet).getBaseName()
	label 'count_reads'
	module = [ params.htsLibVersion ]

	input:
	val(dummy)

	shell:
		template 'count_reads.sh'
}