Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cZIbs-0004lz-BR
	for mharc-grub-devel@gnu.org; Thu, 02 Feb 2017 09:43:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37067)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cZIbp-0004hT-FW
	for grub-devel@gnu.org; Thu, 02 Feb 2017 09:43:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cZIbk-0000ZV-2z
	for grub-devel@gnu.org; Thu, 02 Feb 2017 09:43:33 -0500
Received: from mail-qt0-x244.google.com ([2607:f8b0:400d:c0d::244]:35970)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cZIbj-0000YC-VE
	for grub-devel@gnu.org; Thu, 02 Feb 2017 09:43:32 -0500
Received: by mail-qt0-x244.google.com with SMTP id h53so4368333qth.3
	for <grub-devel@gnu.org>; Thu, 02 Feb 2017 06:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=eM1hkb/PnW0CXf516fSGcoYqbkjKJlY3s9eyGRGB7FA=;
	b=rcNgvKgwbEgsJ/M9xWUKFpVogrteW40ClAcNAsyGCt2+jtiNiHFncnxLwn5uXw0qpy
	eQ8zjhuo2DjwromF0q/D97gP/lzqlUoXfKvyWYFcWBAYJftsjZMeM8y6JDjkblnaTdgc
	0jJB0GG57UbkabCsC7/iuiMkFPOkA36LkuwD6Ep3vhz0uxpbKXEF8Nx+iQjUEA9/n/Db
	YkRlPaZJshMY8O7pFlIufU+ZaK7P0uIR42l/83nPtIQwUNdSViuVc54UkQQ/bqPG5NW/
	dAtQ7nR4IKnbVOqD8mh9yXTpw4spg+rsooJHhQ8Ocp/zxAvP/gtrINdPCtwhycav4Ka0
	HWYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=eM1hkb/PnW0CXf516fSGcoYqbkjKJlY3s9eyGRGB7FA=;
	b=t+EO5a0mIxThuG1dt9W4Khd6tNUyL2cIedNg0zIo4NbzBFXBxLoaUeOzeDAyfcRNVp
	XrBQCwmVZnbWBr6/XDQmkJq/5S/6vuS8uDQG52+M7uO/GV+9NOpff3MjFQd68QyBRUe/
	Ny9sjkqamnSrIwNaiIYj/1gGMMEFPUj9PzuOqPJrdiMvlN3S380UvV+gTaOXWQnPl6LZ
	FhDe6pG1Zppg0NgUxt5SbuEQKWI27bF6fCBcYMmiv/0MvEniPZ+byq52jLBHYMgbYTJB
	lgnmsdT1eAiwnDNw29xAP/pDRf1HHugpAUX/ydlOo63KdcCmUbao3cXUwOUZJJCELS5v
	We0Q==
X-Gm-Message-State: AIkVDXITIT1k9jjDhxTyu7BFwRkhpkqAPECpRqSFSw2GUYxFi2K3jv40EGsTf8w9Ot90OG48QVbEl2L4N5IFaA==
X-Received: by 10.237.35.231 with SMTP id k36mr8306204qtc.192.1486046608925;
	Thu, 02 Feb 2017 06:43:28 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.41.245 with HTTP; Thu, 2 Feb 2017 06:43:28 -0800 (PST)
In-Reply-To: <1486045677-3515-1-git-send-email-daniel.kiper@oracle.com>
References: <1486045677-3515-1-git-send-email-daniel.kiper@oracle.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Thu, 2 Feb 2017 17:43:28 +0300
Message-ID: <CAA91j0XtUVQHLh=45jSkOrAW3ouuMpPpsna3O3zpeZeTqcM==g@mail.gmail.com>
Subject: Re: [PATCH] i386/relocator: Align stack in grub_relocator64_efi
	relocator
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, 
	=?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c0d::244
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 02 Feb 2017 14:43:38 -0000

On Thu, Feb 2, 2017 at 5:27 PM, Daniel Kiper <daniel.kiper@oracle.com> wrote:
> Unified Extensible Firmware Interface Specification, Version 2.6,
> section 2.3.4, x64 Platforms, boot services, says among others:
> The stack must be 16-byte aligned. So, do it. Otherwise OS may
> boot only by chance as it happens right now.
>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/lib/i386/relocator64.S |   16 +++++++++++++---
>  1 file changed, 13 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/lib/i386/relocator64.S b/grub-core/lib/i386/relocator64.S
> index 75725cf..148f38a 100644
> --- a/grub-core/lib/i386/relocator64.S
> +++ b/grub-core/lib/i386/relocator64.S
> @@ -73,14 +73,22 @@ VARIABLE(grub_relocator64_rsp)
>
>         movq    %rax, %rsp
>
> +#ifdef GRUB_MACHINE_EFI
> +       jmp     LOCAL(skip_efi_stack_align)
> +
>         /*
> -        * Here is grub_relocator64_efi_start() entry point.
> -        * Following code is shared between grub_relocator64_efi_start()
> +        * Here is grub_relocator64_efi_start() entry point. Most of the
> +        * code below is shared between grub_relocator64_efi_start()
>          * and grub_relocator64_start().
>          *
> -        * Think twice before changing anything below!!!
> +        * Think twice before changing anything there!!!
>          */
>  VARIABLE(grub_relocator64_efi_start)
> +       /* Align the stack as UEFI spec requires. */
> +       andq    $~15, %rsp
> +

It sounds like it should be fixed on caller side instead. I mean,
caller allocated some memory, we cannot just arbitrary adjust it now.
It sounds wrong.

> +LOCAL(skip_efi_stack_align):
> +#endif
>         /* mov imm64, %rax */
>         .byte   0x48
>         .byte   0xb8
> @@ -128,8 +136,10 @@ LOCAL(jump_addr):
>  VARIABLE(grub_relocator64_rip)
>         .quad   0
>
> +#ifdef GRUB_MACHINE_EFI
>         /* Here grub_relocator64_efi_start() ends. Ufff... */
>  VARIABLE(grub_relocator64_efi_end)
> +#endif
>
>  #ifndef __x86_64__
>         .p2align        4
> --
> 1.7.10.4
>

