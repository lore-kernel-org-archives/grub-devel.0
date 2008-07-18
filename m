Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJjIZ-00044t-GR
	for mharc-grub-devel@gnu.org; Fri, 18 Jul 2008 02:18:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJjIY-00044V-15
	for grub-devel@gnu.org; Fri, 18 Jul 2008 02:18:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJjIV-00043d-Vc
	for grub-devel@gnu.org; Fri, 18 Jul 2008 02:18:33 -0400
Received: from [199.232.76.173] (port=46898 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJjIV-00043V-Lm
	for grub-devel@gnu.org; Fri, 18 Jul 2008 02:18:31 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:59098)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KJjIU-0007Fz-Tq
	for grub-devel@gnu.org; Fri, 18 Jul 2008 02:18:31 -0400
Received: by ti-out-0910.google.com with SMTP id u5so175618tia.10
	for <grub-devel@gnu.org>; Thu, 17 Jul 2008 23:18:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=FgycTpEQpo0ek4GDqE7Fqb84uzhJYJoAY9eB30+FPLU=;
	b=W2tGd9GktVCcbHzYBdNYCXwDEYwiPpgSd5I5OR0jIy6dHw/FlGl1wIQNRlP7lrKMes
	nAlPCQfKPEQxcp/KWMx88vjSKtRosFX3uj+dvjvmMw7/Zw4bVnJefMKu6L7qwv6mpGt+
	yNuDbilwI0elPsW8YMsfZGJCWwz+i4QWDdl48=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=sBYlDzLqAhjC/UcVbT3R7RD+KK6SvNBigyiDUcUJYWK3S9qnZPFQYx4oEinktkmdKE
	laFC55+9vnb/DIYnx6mp3l3l8UWoXjzp3j0G9Nm7s/zo+3SAKq0xk/8tsnijSJShlO00
	Ciwb/L4xGhaviNT5nO4ULJisrXyxq/3EW5+mQ=
Received: by 10.110.26.20 with SMTP id 20mr2263415tiz.20.1216361908697;
	Thu, 17 Jul 2008 23:18:28 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 17 Jul 2008 23:18:28 -0700 (PDT)
Message-ID: <ca0f59980807172318w11441436md1d23c394a29de0c@mail.gmail.com>
Date: Fri, 18 Jul 2008 14:18:28 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080718013855.f0poewmohkwckcog-cebfxv@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080718013855.f0poewmohkwckcog-cebfxv@webmail.spamcop.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Warnings in kern/dl.c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 18 Jul 2008 06:18:34 -0000

On Fri, Jul 18, 2008 at 1:38 PM, Pavel Roskin <proski@gnu.org> wrote:
> Hello, Bean!
>
> I think this change from the x86_64 EFI patch should be reverted:
>
>        * kern/dl.c (GRUB_CPU_SIZEOF_VOID_P): Changed to
>         GRUB_TARGET_SIZEOF_VOID_P.
>
> It causes warnings when compiling grub-emu on x64_64 for i386:
>
> kern/dl.c: In function 'grub_dl_resolve_symbols':
> kern/dl.c:357: warning: cast from pointer to integer of different size
> kern/dl.c:368: warning: cast from pointer to integer of different size
> kern/dl.c:370: warning: cast to pointer from integer of different size
> kern/dl.c:376: warning: cast from pointer to integer of different size
> kern/dl.c:378: warning: cast to pointer from integer of different size
> kern/dl.c:382: warning: cast to pointer from integer of different size
> kern/dl.c:384: warning: cast to pointer from integer of different size
> kern/dl.c:389: warning: cast from pointer to integer of different size
>
> I'm really close to eliminating all warnings, and such additions are not
> making me happy.
>
> The warnings could be suppressed somehow, but I don't think it's the right
> thing to do.  64-bit grub-emu cannot load 32-bit modules (and vice versa).
>  64-bit grub-emu could load 64-bit modules in principle, although we don't
> compile them.   We could compile special grub-emu modules, but I would not
> spend any serious effort on it.
>
> Anyway, I would prefer that we compile support for loading 64-bit modules
> and possibly catch some useful warnings relevant to 64-bit platforms (even
> if our target is 32-bit).  It's better than to "implement"
> cross-architecture loading of modules that would not work anyway by filling
> the code with casts.  It's better than to tolerate several warnings.  Either
> increases the risk that a real warning would be missed.

Hi,

This is used for cross complication. For example, when we compile
x86_64-efi in i386, the host system is i386, but target system is
64-bit. I have been compiling the efi image using this method, there
is no problem.

As for grub-emu, does it matter if we can't load external modules ?
The import module are all static linked. Besides, some of the modules
depend on real mode component, so we can't load them anyway.

-- 
Bean


