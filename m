Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VhDdG-0006A1-1M
	for mharc-grub-devel@gnu.org; Fri, 15 Nov 2013 02:15:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51955)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jljusten@gmail.com>) id 1VhDdE-00069v-16
	for grub-devel@gnu.org; Fri, 15 Nov 2013 02:15:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jljusten@gmail.com>) id 1VhDdC-0000fv-TN
	for grub-devel@gnu.org; Fri, 15 Nov 2013 02:15:55 -0500
Received: from mail-ie0-x233.google.com ([2607:f8b0:4001:c03::233]:61371)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jljusten@gmail.com>) id 1VhDdC-0000fn-OR
	for grub-devel@gnu.org; Fri, 15 Nov 2013 02:15:54 -0500
Received: by mail-ie0-f179.google.com with SMTP id u16so4392841iet.10
	for <grub-devel@gnu.org>; Thu, 14 Nov 2013 23:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=18pV+CB9Iwq2Xh8zavbfAHu1o8Tbk28U+d3IZueDAhY=;
	b=1Ch006JT6SqvZNiFNG7enLMudYr/o4gT6ZBvuIGsSs6oH8ttR+Gh88VvYBTBrLVHj9
	RnqQ5ZoJDJprMdFGVJhGTfeuBJSlg33tUydjqejdPEokdBnw8eZDHI2Lls6OLdh54AxL
	TZh32iXWk37h9l26bgXBsTkKyIxZMLWVBefrHcPra7ENiNOFQsqRn/1PRgSB9xasaOXg
	Gv14ss+DvmgQj0+tcb/6JiuuitUW41rtQNO/XO0/63a8OOFTOIBhMh4QIjfrjO6ZpOSe
	ddMKwb+l8N3yc2Ni+tBbykCMWsahSwgMOyZXjwuWi8DVsVvPL/aEAXagiI0iJCuonzEt
	xCow==
MIME-Version: 1.0
X-Received: by 10.50.30.229 with SMTP id v5mr3820110igh.27.1384499753874; Thu,
	14 Nov 2013 23:15:53 -0800 (PST)
Received: by 10.50.74.134 with HTTP; Thu, 14 Nov 2013 23:15:53 -0800 (PST)
In-Reply-To: <c4661d21b73f1b40a0da056b87ca867833c087a4.1384309081.git.josh@joshtriplett.org>
References: <cover.1384309081.git.josh@joshtriplett.org>
	<c4661d21b73f1b40a0da056b87ca867833c087a4.1384309081.git.josh@joshtriplett.org>
Date: Thu, 14 Nov 2013 23:15:53 -0800
Message-ID: <CAFe8ug-R2Y6ThW-udRi9UXBpgoEcLdsbORPwCrBgRugA9goEHA@mail.gmail.com>
Subject: Re: [PATCH 4/4] efi: On x86-64, align the stack to a 16-byte boundary
	as required by ABI
From: Jordan Justen <jljusten@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::233
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Nov 2013 07:15:57 -0000

On Tue, Nov 12, 2013 at 6:27 PM, Josh Triplett <josh@joshtriplett.org> wrote:
> The x86-64 ABI specification requires a 16-byte-aligned stack.  In some
> cases, GCC emits code that assumes this alignment, which crashes if not
> aligned.  The EFI firmware is also entitled to assume that stack
> alignment without checking, and some firmware does make that assumption.
> ---
>
> ChangeLog entry:
>
> 2013-11-13  Josh Triplett  <josh@joshtriplett.org>
>
>         * grub-core/kern/x86_64/efi/startup.S (_start): Align the stack to a
>           16-byte boundary, as required by the x86-64 ABI, before calling
>           grub_main.  In some cases, GCC emits code that assumes this
>           alignment, which crashes if not aligned.  The EFI firmware is also
>           entitled to assume that stack alignment without checking.
>
>  grub-core/kern/x86_64/efi/startup.S | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/x86_64/efi/startup.S b/grub-core/kern/x86_64/efi/startup.S
> index f86f019..94bd6ae 100644
> --- a/grub-core/kern/x86_64/efi/startup.S
> +++ b/grub-core/kern/x86_64/efi/startup.S
> @@ -29,7 +29,11 @@ start:
>  _start:
>         movq    %rcx, EXT_C(grub_efi_image_handle)(%rip)
>         movq    %rdx, EXT_C(grub_efi_system_table)(%rip)
> -
> +       mov     %rsp, %rax
> +       subq    $8, %rsp
> +       and     $~0xf, %rsp
> +       mov     %rax, (%rsp)
>         call    EXT_C(grub_main)
> +       mov     (%rsp), %rsp

You can assume that the firmware followed the alignment convention, so
you just need to subtract 8 from the stack before calling, and add it
back after. Since rcx is not an output, how about:
push %rcx
call    EXT_C(grub_main)
pop %rcx

Or, use sub/add. Code might be larger, but would be more readable.

As far as Vladimir's comment about never returning, it seems like it
would be better to keep the path safe. But, either way, the comment
seems like a good idea.

-Jordan

