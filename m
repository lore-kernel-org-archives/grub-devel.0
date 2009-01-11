Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LM3kD-0004vG-AD
	for mharc-grub-devel@gnu.org; Sun, 11 Jan 2009 12:05:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LM3kA-0004sj-Ub
	for grub-devel@gnu.org; Sun, 11 Jan 2009 12:04:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LM3k6-0004n7-1G
	for grub-devel@gnu.org; Sun, 11 Jan 2009 12:04:58 -0500
Received: from [199.232.76.173] (port=59025 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LM3k5-0004mz-Sj
	for grub-devel@gnu.org; Sun, 11 Jan 2009 12:04:53 -0500
Received: from wa-out-1112.google.com ([209.85.146.183]:27565)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LM3k5-00049V-DQ
	for grub-devel@gnu.org; Sun, 11 Jan 2009 12:04:53 -0500
Received: by wa-out-1112.google.com with SMTP id j32so5921254waf.26
	for <grub-devel@gnu.org>; Sun, 11 Jan 2009 09:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=ek6dzF4Rxx3heAmaqsTf31mKGyYaAdunA6R3/kKo8Ms=;
	b=A2eO0AEbk5nN7J3jDAa0aDQPN+mry4VrwtkUU8aLUEnGE0pkcoQ5rIepfhl4iFDcAU
	5ek8Wq0koObpK5iigM3Cey0EGHjHO7QR1DA5pLmh8k5TK5TTKoeS/2bREwlxaRI5tZUF
	sqYm4x80+sh9yIRTZzUAxJPgFo+OJLKb+DJRQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=EEHouZFz3y51zkEl7GwaOg3hzd+OhrFYmgUdF9gABpDcr6Uud/24c1NaJyVwnYm5FD
	cJpLK1QkcxGB1OxHyf26q2WfhdeUCVCGb0yh4pvzXDkEKv/lubb+/9bgEoaMyw497MoK
	9FdjNZmduW7+U+0T8xd3JNFLN8a+ANrQUzmF0=
Received: by 10.115.107.1 with SMTP id j1mr18436675wam.165.1231693491778;
	Sun, 11 Jan 2009 09:04:51 -0800 (PST)
Received: by 10.114.13.4 with HTTP; Sun, 11 Jan 2009 09:04:51 -0800 (PST)
Message-ID: <ca0f59980901110904s46b48dd6r365d591fd5602c2c@mail.gmail.com>
Date: Mon, 12 Jan 2009 01:04:51 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48f46e890901110800q3903b09u271f61a5d5a9392a@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901080402g678703a9xcd3261d16ec45427@mail.gmail.com>
	<48f46e890901101844j5563ad85w9d9d60ab782590c4@mail.gmail.com>
	<ca0f59980901102335h4d360129vcc62593c933ab5eb@mail.gmail.com>
	<48f46e890901110800q3903b09u271f61a5d5a9392a@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI Boot on MacPro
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
X-List-Received-Date: Sun, 11 Jan 2009 17:04:59 -0000

On Mon, Jan 12, 2009 at 12:00 AM, peter cros <pxwpxw8@gmail.com> wrote:
> It is here - (return  checked in refit efi shell and gui)
> Can't go any further until that is fixed.
>
> kern/x86_64/efi/startup.S
> -----------------------
>
> This hangs -
>
> codestart:
>     movq    %rcx, EXT_C(grub_efi_image_handle)
>     movq    %rdx, EXT_C(grub_efi_system_table)
>  +ret
>     call    EXT_C(grub_main)
>     ret
> -------------------------
>
> This returns -
>
> codestart:
>  +ret
>     movq    %rcx, EXT_C(grub_efi_image_handle)
>     movq    %rdx, EXT_C(grub_efi_system_table)
>     call    EXT_C(grub_main)
>     ret
> --------------------------
>
> Would really like to see the solution for the imac8,1.

Hi,

This is quite strange, it might be caused by the compiler. You can try
my version of grub.efi:

http://grub4dos.sourceforge.net/grub.zip

-- 
Bean


