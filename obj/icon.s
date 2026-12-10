	.assume adl=1

	.section .header.icon

	.local ___icon
___icon_jump:
	jp	__start
	.db	$02

	.global ___description
___description:
	.db	"Turn a TI-84 Plus CE into a MP3 player", 0
	.extern __start
