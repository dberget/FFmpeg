/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	3
	.short	3
	.short	3
	.short	3
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_1:
	.short	23
	.short	23
	.short	23
	.short	23
	.short	23
	.short	23
	.short	23
	.short	23
.LCPI0_2:
	.short	42
	.short	42
	.short	42
	.short	42
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_3:
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_4:
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.text
	.globl	ouro_fmsums_any
	.p2align	4
	.type	ouro_fmsums_any,@function
ouro_fmsums_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%r8, -64(%rsp)
	movq	152(%rsp), %r9
	xorl	%r10d, %r10d
	movq	%rsi, -80(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_1
	movq	136(%rsp), %r9
	movq	120(%rsp), %r10
	movq	104(%rsp), %rax
	movq	%rax, -48(%rsp)
	movq	88(%rsp), %rbx
	movq	72(%rsp), %r15
	movq	56(%rsp), %r14
	cmpq	$4, -80(%rsp)
	jae	.LBB0_4
	movl	$0, -84(%rsp)
	xorl	%r13d, %r13d
	xorl	%r11d, %r11d
	movq	$0, -72(%rsp)
	xorl	%r12d, %r12d
	xorl	%ebp, %ebp
	movq	%r14, %r8
	xorl	%esi, %esi
	jmp	.LBB0_7
.LBB0_1:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	xorl	%edx, %edx
	xorl	%edi, %edi
	xorl	%r8d, %r8d
	jmp	.LBB0_10
.LBB0_4:
	movabsq	$281474976710652, %r12
	andq	-80(%rsp), %r12
	pxor	%xmm5, %xmm5
	xorl	%eax, %eax
	pxor	%xmm9, %xmm9
	pxor	%xmm4, %xmm4
	pxor	%xmm3, %xmm3
	pxor	%xmm2, %xmm2
	pxor	%xmm1, %xmm1
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_1(%rip), %xmm10
	movdqa	.LCPI0_2(%rip), %xmm11
	.p2align	4
.LBB0_5:
	movl	(%r9,%rax), %ecx
	orl	(%r10,%rax), %ecx
	movd	%ecx, %xmm8
	movd	(%rdx,%rax), %xmm13
	punpcklbw	%xmm5, %xmm13
	movd	(%rdi,%rax), %xmm14
	punpcklbw	%xmm5, %xmm14
	psllw	$2, %xmm14
	movq	-64(%rsp), %rcx
	movd	(%rcx,%rax), %xmm12
	punpcklbw	%xmm5, %xmm12
	paddw	%xmm13, %xmm12
	paddw	%xmm14, %xmm12
	movd	(%r14,%rax), %xmm13
	punpcklbw	%xmm5, %xmm13
	movd	(%r15,%rax), %xmm15
	punpcklbw	%xmm5, %xmm15
	paddw	%xmm13, %xmm15
	movdqa	.LCPI0_0(%rip), %xmm6
	pmullw	%xmm6, %xmm15
	psubw	%xmm12, %xmm15
	pxor	%xmm14, %xmm14
	psubw	%xmm15, %xmm14
	pmaxsw	%xmm15, %xmm14
	movd	(%rbx,%rax), %xmm13
	punpcklbw	%xmm5, %xmm13
	movq	104(%rsp), %rcx
	movd	(%rcx,%rax), %xmm15
	punpcklbw	%xmm5, %xmm15
	paddw	%xmm13, %xmm15
	pmullw	%xmm6, %xmm15
	psubw	%xmm12, %xmm15
	pxor	%xmm13, %xmm13
	psubw	%xmm15, %xmm13
	pmaxsw	%xmm15, %xmm13
	movdqa	%xmm14, %xmm12
	punpcklwd	%xmm14, %xmm12
	pcmpgtw	%xmm10, %xmm12
	movdqa	%xmm8, %xmm15
	punpcklbw	%xmm15, %xmm15
	punpcklwd	%xmm15, %xmm15
	pand	%xmm15, %xmm12
	pslld	$31, %xmm12
	psrad	$31, %xmm12
	movdqa	%xmm14, %xmm7
	punpcklwd	%xmm5, %xmm7
	pand	%xmm7, %xmm12
	paddd	%xmm12, %xmm9
	pcmpgtw	%xmm11, %xmm14
	punpcklbw	%xmm8, %xmm8
	movdqa	%xmm8, %xmm6
	movdqa	.LCPI0_3(%rip), %xmm12
	pand	%xmm12, %xmm6
	pcmpeqb	%xmm12, %xmm6
	movdqa	%xmm6, %xmm12
	pand	%xmm14, %xmm12
	punpcklwd	%xmm12, %xmm12
	pand	%xmm7, %xmm12
	paddd	%xmm12, %xmm4
	movdqa	.LCPI0_4(%rip), %xmm12
	pand	%xmm12, %xmm8
	pcmpeqb	%xmm12, %xmm8
	pand	%xmm8, %xmm14
	punpcklwd	%xmm14, %xmm14
	pand	%xmm7, %xmm14
	paddd	%xmm14, %xmm3
	movdqa	%xmm13, %xmm7
	punpcklwd	%xmm13, %xmm7
	pcmpgtw	%xmm10, %xmm7
	pand	%xmm15, %xmm7
	pslld	$31, %xmm7
	psrad	$31, %xmm7
	movdqa	%xmm13, %xmm12
	punpcklwd	%xmm5, %xmm12
	pand	%xmm12, %xmm7
	paddd	%xmm7, %xmm2
	pcmpgtw	%xmm11, %xmm13
	pand	%xmm13, %xmm6
	punpcklwd	%xmm6, %xmm6
	pand	%xmm12, %xmm6
	paddd	%xmm6, %xmm0
	pand	%xmm8, %xmm13
	punpcklwd	%xmm13, %xmm13
	pand	%xmm12, %xmm13
	paddd	%xmm13, %xmm1
	addq	$4, %rax
	cmpq	%rax, %r12
	jne	.LBB0_5
	pshufd	$238, %xmm9, %xmm5
	paddd	%xmm9, %xmm5
	pshufd	$85, %xmm5, %xmm6
	paddd	%xmm5, %xmm6
	movd	%xmm6, %eax
	movq	%rax, -72(%rsp)
	pshufd	$238, %xmm4, %xmm5
	paddd	%xmm4, %xmm5
	pshufd	$85, %xmm5, %xmm4
	paddd	%xmm5, %xmm4
	movd	%xmm4, -84(%rsp)
	pshufd	$238, %xmm3, %xmm4
	paddd	%xmm3, %xmm4
	pshufd	$85, %xmm4, %xmm3
	paddd	%xmm4, %xmm3
	movd	%xmm3, %r13d
	pshufd	$238, %xmm2, %xmm3
	paddd	%xmm2, %xmm3
	pshufd	$85, %xmm3, %xmm2
	paddd	%xmm3, %xmm2
	movd	%xmm2, %r11d
	pshufd	$238, %xmm1, %xmm2
	paddd	%xmm1, %xmm2
	pshufd	$85, %xmm2, %xmm1
	paddd	%xmm2, %xmm1
	movd	%xmm1, %ebp
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movq	%r14, %r8
	movd	%xmm0, %esi
	cmpq	%r12, -80(%rsp)
	je	.LBB0_9
.LBB0_7:
	movl	$0, %eax
	.p2align	4
.LBB0_8:
	movq	%rbx, -32(%rsp)
	movq	%r15, -24(%rsp)
	movq	%r9, -16(%rsp)
	movq	%rdx, -40(%rsp)
	movl	%r13d, -52(%rsp)
	movq	%r10, -8(%rsp)
	movzbl	(%r9,%r12), %r14d
	orb	(%r10,%r12), %r14b
	movq	-40(%rsp), %rcx
	movzbl	(%rcx,%r12), %edx
	movq	%rdi, %r13
	movzbl	(%rdi,%r12), %edi
	leal	(%rdx,%rdi,4), %edi
	movq	-64(%rsp), %rcx
	movzbl	(%rcx,%r12), %edx
	addl	%edi, %edx
	movzbl	(%r8,%r12), %edi
	movzbl	(%r15,%r12), %r9d
	addl	%edi, %r9d
	leal	(%r9,%r9,2), %edi
	movl	%edi, %r9d
	subl	%edx, %r9d
	movl	%edx, %r10d
	subl	%edi, %r10d
	cmovbl	%r9d, %r10d
	movzbl	(%rbx,%r12), %edi
	movq	-48(%rsp), %rcx
	movzbl	(%rcx,%r12), %r9d
	addl	%edi, %r9d
	leal	(%r9,%r9,2), %edi
	movl	%edi, %r9d
	subl	%edx, %r9d
	subl	%edi, %edx
	cmovbl	%r9d, %edx
	cmpw	$24, %r10w
	movzwl	%r10w, %edi
	movl	$0, %r9d
	cmovael	%edi, %r9d
	cmpw	$43, %di
	cmovbl	%eax, %edi
	cmpw	$24, %dx
	movzwl	%dx, %edx
	movl	$0, %r10d
	cmovael	%edx, %r10d
	cmpw	$43, %dx
	cmovbl	%eax, %edx
	testb	$4, %r14b
	movq	%r8, %r15
	movl	%esi, %r8d
	movl	%ebp, %esi
	movl	%r11d, %ebp
	movl	$0, %r11d
	cmovnel	%edi, %r11d
	movl	$0, %ebx
	cmovnel	%edx, %ebx
	testb	$2, %r14b
	cmovel	%eax, %edi
	cmovel	%eax, %edx
	testb	$1, %r14b
	cmovel	%eax, %r9d
	cmovel	%eax, %r10d
	movq	-72(%rsp), %r14
	addl	%r9d, %r14d
	movq	%r14, -72(%rsp)
	movq	-16(%rsp), %r9
	movq	-80(%rsp), %r14
	addl	%edi, -84(%rsp)
	movq	%r13, %rdi
	movl	-52(%rsp), %r13d
	addl	%r11d, %r13d
	movl	%ebp, %r11d
	movl	%esi, %ebp
	movl	%r8d, %esi
	movq	%r15, %r8
	addl	%r10d, %r11d
	movq	-8(%rsp), %r10
	addl	%edx, %esi
	movq	-40(%rsp), %rdx
	addl	%ebx, %ebp
	movq	-32(%rsp), %rbx
	movq	-24(%rsp), %r15
	decq	%r14
	incq	%rcx
	movq	%rcx, -48(%rsp)
	incq	%rbx
	incq	%r15
	incq	%r8
	incq	-64(%rsp)
	incq	%rdi
	incq	%rdx
	incq	%r9
	incq	%r10
	movq	%r14, -80(%rsp)
	cmpq	%r14, %r12
	jne	.LBB0_8
.LBB0_9:
	movl	-72(%rsp), %r8d
	movl	-84(%rsp), %edi
	movl	%r13d, %edx
	movl	%r11d, %eax
	movl	%esi, %r10d
	movl	%ebp, %ecx
	movq	152(%rsp), %r9
.LBB0_10:
	addq	%r8, (%r9)
	addq	%rdi, 8(%r9)
	addq	%rdx, 16(%r9)
	addq	%rax, 24(%r9)
	addq	%r10, 32(%r9)
	addq	%rcx, 40(%r9)
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_fmsums_any, .Lfunc_end0-ouro_fmsums_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
