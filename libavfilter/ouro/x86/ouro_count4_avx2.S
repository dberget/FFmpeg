/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.text.unlikely.,"ax",@progbits
	.globl	ouro_count4_avx2
	.p2align	4
	.type	ouro_count4_avx2,@function
ouro_count4_avx2:
	pushq	%rbx
	cmpq	$8, %rsi
	jb	.LBB0_3
	movq	%rsi, %rax
	shrq	$3, %rax
	xorl	%ecx, %ecx
	movl	$255, %r9d
	movl	$1020, %r10d
.LBB0_2:
	movq	(%rdi,%rcx,8), %r11
	movl	%r11d, %ebx
	andl	%r9d, %ebx
	incl	(%r8,%rbx,4)
	movl	%r11d, %ebx
	shrl	$8, %ebx
	andl	%r9d, %ebx
	incl	1024(%r8,%rbx,4)
	movl	%r11d, %ebx
	shrl	$14, %ebx
	andl	$1020, %ebx
	incl	2048(%r8,%rbx)
	movl	%r11d, %ebx
	shrl	$24, %ebx
	incl	3072(%r8,%rbx,4)
	movq	%r11, %rbx
	shrq	$32, %rbx
	andl	%r9d, %ebx
	incl	(%r8,%rbx,4)
	movq	%r11, %rbx
	shrq	$38, %rbx
	andq	%r10, %rbx
	incl	1024(%r8,%rbx)
	movq	%r11, %rbx
	shrq	$46, %rbx
	andq	%r10, %rbx
	incl	2048(%r8,%rbx)
	shrq	$56, %r11
	incl	3072(%r8,%r11,4)
	incq	%rcx
	cmpq	%rcx, %rax
	jne	.LBB0_2
.LBB0_3:
	movq	%rsi, %rax
	andq	$7, %rax
	je	.LBB0_11
	movabsq	$281474976710648, %rcx
	andq	%rcx, %rsi
	movzbl	(%rdi,%rsi), %ecx
	incl	(%r8,%rcx,4)
	cmpl	$1, %eax
	je	.LBB0_11
	movzbl	1(%rdi,%rsi), %ecx
	incl	(%r8,%rcx,4)
	cmpl	$2, %eax
	je	.LBB0_11
	movzbl	2(%rdi,%rsi), %ecx
	incl	(%r8,%rcx,4)
	cmpl	$3, %eax
	je	.LBB0_11
	movzbl	3(%rdi,%rsi), %ecx
	incl	(%r8,%rcx,4)
	cmpl	$4, %eax
	je	.LBB0_11
	movzbl	4(%rdi,%rsi), %ecx
	incl	(%r8,%rcx,4)
	cmpl	$5, %eax
	je	.LBB0_11
	movzbl	5(%rdi,%rsi), %ecx
	incl	(%r8,%rcx,4)
	cmpl	$6, %eax
	je	.LBB0_11
	movzbl	6(%rdi,%rsi), %eax
	incl	(%r8,%rax,4)
.LBB0_11:
	vmovdqu	1024(%r8), %ymm0
	vmovdqu	1056(%r8), %ymm1
	vmovdqu	1088(%r8), %ymm2
	vmovdqu	1120(%r8), %ymm3
	vpaddd	(%r8), %ymm0, %ymm0
	vpaddd	32(%r8), %ymm1, %ymm1
	vpaddd	64(%r8), %ymm2, %ymm2
	vpaddd	96(%r8), %ymm3, %ymm3
	vpaddd	2048(%r8), %ymm0, %ymm0
	vpaddd	2080(%r8), %ymm1, %ymm1
	vpaddd	2112(%r8), %ymm2, %ymm2
	vpaddd	2144(%r8), %ymm3, %ymm3
	vpaddd	3072(%r8), %ymm0, %ymm0
	vpaddd	3104(%r8), %ymm1, %ymm1
	vpaddd	3136(%r8), %ymm2, %ymm2
	vpaddd	3168(%r8), %ymm3, %ymm3
	vmovdqu	%ymm0, (%rdx)
	vmovdqu	%ymm1, 32(%rdx)
	vmovdqu	%ymm2, 64(%rdx)
	vmovdqu	%ymm3, 96(%rdx)
	vmovdqu	1152(%r8), %ymm0
	vmovdqu	1184(%r8), %ymm1
	vmovdqu	1216(%r8), %ymm2
	vmovdqu	1248(%r8), %ymm3
	vpaddd	128(%r8), %ymm0, %ymm0
	vpaddd	160(%r8), %ymm1, %ymm1
	vpaddd	192(%r8), %ymm2, %ymm2
	vpaddd	224(%r8), %ymm3, %ymm3
	vpaddd	2176(%r8), %ymm0, %ymm0
	vpaddd	2208(%r8), %ymm1, %ymm1
	vpaddd	2240(%r8), %ymm2, %ymm2
	vpaddd	2272(%r8), %ymm3, %ymm3
	vpaddd	3200(%r8), %ymm0, %ymm0
	vpaddd	3232(%r8), %ymm1, %ymm1
	vpaddd	3264(%r8), %ymm2, %ymm2
	vpaddd	3296(%r8), %ymm3, %ymm3
	vmovdqu	%ymm0, 128(%rdx)
	vmovdqu	%ymm1, 160(%rdx)
	vmovdqu	%ymm2, 192(%rdx)
	vmovdqu	%ymm3, 224(%rdx)
	vmovdqu	1280(%r8), %ymm0
	vmovdqu	1312(%r8), %ymm1
	vmovdqu	1344(%r8), %ymm2
	vmovdqu	1376(%r8), %ymm3
	vpaddd	256(%r8), %ymm0, %ymm0
	vpaddd	288(%r8), %ymm1, %ymm1
	vpaddd	320(%r8), %ymm2, %ymm2
	vpaddd	352(%r8), %ymm3, %ymm3
	vpaddd	2304(%r8), %ymm0, %ymm0
	vpaddd	2336(%r8), %ymm1, %ymm1
	vpaddd	2368(%r8), %ymm2, %ymm2
	vpaddd	2400(%r8), %ymm3, %ymm3
	vpaddd	3328(%r8), %ymm0, %ymm0
	vpaddd	3360(%r8), %ymm1, %ymm1
	vpaddd	3392(%r8), %ymm2, %ymm2
	vpaddd	3424(%r8), %ymm3, %ymm3
	vmovdqu	%ymm0, 256(%rdx)
	vmovdqu	%ymm1, 288(%rdx)
	vmovdqu	%ymm2, 320(%rdx)
	vmovdqu	%ymm3, 352(%rdx)
	vmovdqu	1408(%r8), %ymm0
	vmovdqu	1440(%r8), %ymm1
	vmovdqu	1472(%r8), %ymm2
	vmovdqu	1504(%r8), %ymm3
	vpaddd	384(%r8), %ymm0, %ymm0
	vpaddd	416(%r8), %ymm1, %ymm1
	vpaddd	448(%r8), %ymm2, %ymm2
	vpaddd	480(%r8), %ymm3, %ymm3
	vpaddd	2432(%r8), %ymm0, %ymm0
	vpaddd	2464(%r8), %ymm1, %ymm1
	vpaddd	2496(%r8), %ymm2, %ymm2
	vpaddd	2528(%r8), %ymm3, %ymm3
	vpaddd	3456(%r8), %ymm0, %ymm0
	vpaddd	3488(%r8), %ymm1, %ymm1
	vpaddd	3520(%r8), %ymm2, %ymm2
	vpaddd	3552(%r8), %ymm3, %ymm3
	vmovdqu	%ymm0, 384(%rdx)
	vmovdqu	%ymm1, 416(%rdx)
	vmovdqu	%ymm2, 448(%rdx)
	vmovdqu	%ymm3, 480(%rdx)
	vmovdqu	1536(%r8), %ymm0
	vmovdqu	1568(%r8), %ymm1
	vmovdqu	1600(%r8), %ymm2
	vmovdqu	1632(%r8), %ymm3
	vpaddd	512(%r8), %ymm0, %ymm0
	vpaddd	544(%r8), %ymm1, %ymm1
	vpaddd	576(%r8), %ymm2, %ymm2
	vpaddd	608(%r8), %ymm3, %ymm3
	vpaddd	2560(%r8), %ymm0, %ymm0
	vpaddd	2592(%r8), %ymm1, %ymm1
	vpaddd	2624(%r8), %ymm2, %ymm2
	vpaddd	2656(%r8), %ymm3, %ymm3
	vpaddd	3584(%r8), %ymm0, %ymm0
	vpaddd	3616(%r8), %ymm1, %ymm1
	vpaddd	3648(%r8), %ymm2, %ymm2
	vpaddd	3680(%r8), %ymm3, %ymm3
	vmovdqu	%ymm0, 512(%rdx)
	vmovdqu	%ymm1, 544(%rdx)
	vmovdqu	%ymm2, 576(%rdx)
	vmovdqu	%ymm3, 608(%rdx)
	vmovdqu	1664(%r8), %ymm0
	vmovdqu	1696(%r8), %ymm1
	vmovdqu	1728(%r8), %ymm2
	vmovdqu	1760(%r8), %ymm3
	vpaddd	640(%r8), %ymm0, %ymm0
	vpaddd	672(%r8), %ymm1, %ymm1
	vpaddd	704(%r8), %ymm2, %ymm2
	vpaddd	736(%r8), %ymm3, %ymm3
	vpaddd	2688(%r8), %ymm0, %ymm0
	vpaddd	2720(%r8), %ymm1, %ymm1
	vpaddd	2752(%r8), %ymm2, %ymm2
	vpaddd	2784(%r8), %ymm3, %ymm3
	vpaddd	3712(%r8), %ymm0, %ymm0
	vpaddd	3744(%r8), %ymm1, %ymm1
	vpaddd	3776(%r8), %ymm2, %ymm2
	vpaddd	3808(%r8), %ymm3, %ymm3
	vmovdqu	%ymm0, 640(%rdx)
	vmovdqu	%ymm1, 672(%rdx)
	vmovdqu	%ymm2, 704(%rdx)
	vmovdqu	%ymm3, 736(%rdx)
	vmovdqu	1792(%r8), %ymm0
	vmovdqu	1824(%r8), %ymm1
	vmovdqu	1856(%r8), %ymm2
	vmovdqu	1888(%r8), %ymm3
	vpaddd	768(%r8), %ymm0, %ymm0
	vpaddd	800(%r8), %ymm1, %ymm1
	vpaddd	832(%r8), %ymm2, %ymm2
	vpaddd	864(%r8), %ymm3, %ymm3
	vpaddd	2816(%r8), %ymm0, %ymm0
	vpaddd	2848(%r8), %ymm1, %ymm1
	vpaddd	2880(%r8), %ymm2, %ymm2
	vpaddd	2912(%r8), %ymm3, %ymm3
	vpaddd	3840(%r8), %ymm0, %ymm0
	vpaddd	3872(%r8), %ymm1, %ymm1
	vpaddd	3904(%r8), %ymm2, %ymm2
	vpaddd	3936(%r8), %ymm3, %ymm3
	vmovdqu	%ymm0, 768(%rdx)
	vmovdqu	%ymm1, 800(%rdx)
	vmovdqu	%ymm2, 832(%rdx)
	vmovdqu	%ymm3, 864(%rdx)
	vmovdqu	1920(%r8), %ymm0
	vmovdqu	1952(%r8), %ymm1
	vmovdqu	1984(%r8), %ymm2
	vmovdqu	2016(%r8), %ymm3
	vpaddd	896(%r8), %ymm0, %ymm0
	vpaddd	928(%r8), %ymm1, %ymm1
	vpaddd	960(%r8), %ymm2, %ymm2
	vpaddd	992(%r8), %ymm3, %ymm3
	vpaddd	2944(%r8), %ymm0, %ymm0
	vpaddd	2976(%r8), %ymm1, %ymm1
	vpaddd	3008(%r8), %ymm2, %ymm2
	vpaddd	3040(%r8), %ymm3, %ymm3
	vpaddd	3968(%r8), %ymm0, %ymm0
	vpaddd	4000(%r8), %ymm1, %ymm1
	vpaddd	4032(%r8), %ymm2, %ymm2
	vpaddd	4064(%r8), %ymm3, %ymm3
	vmovdqu	%ymm0, 896(%rdx)
	vmovdqu	%ymm1, 928(%rdx)
	vmovdqu	%ymm2, 960(%rdx)
	vmovdqu	%ymm3, 992(%rdx)
	popq	%rbx
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_count4_avx2, .Lfunc_end0-ouro_count4_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
