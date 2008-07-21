Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKpPw-00054E-KZ
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2008 03:02:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKpPv-00052X-BN
	for grub-devel@gnu.org; Mon, 21 Jul 2008 03:02:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKpPr-0004xS-JM
	for grub-devel@gnu.org; Mon, 21 Jul 2008 03:02:42 -0400
Received: from [199.232.76.173] (port=60803 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKpPr-0004xK-DM
	for grub-devel@gnu.org; Mon, 21 Jul 2008 03:02:39 -0400
Received: from mx20.gnu.org ([199.232.41.8]:60215)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1KKpPq-00071r-KW
	for grub-devel@gnu.org; Mon, 21 Jul 2008 03:02:38 -0400
Received: from ti-out-0910.google.com ([209.85.142.189])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KKpPp-0001hp-JM
	for grub-devel@gnu.org; Mon, 21 Jul 2008 03:02:38 -0400
Received: by ti-out-0910.google.com with SMTP id u5so687098tia.10
	for <grub-devel@gnu.org>; Mon, 21 Jul 2008 00:02:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=d5P2m5moWNRlg4B/mz0KlnLUrlC4qJmRVyY7Vd/vzj4=;
	b=T67XWJM4cGRytNhU8EsAkZYCEVgQNK1m9bIjdOMBxPsBUr5bVwCOkfNnQdaHceTmR+
	eXhpfw/94R2QvpCplLtFhAb5qhWoGQysfzeHtUhzs82c0KMcF36ZTVYPnd25DUWwiOl8
	EJKF9u6DWOXt/xlJ7ugrW3oghRvZmnI008JdE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=UvsfiA4V530+feEbw8hBQmAmXc0HSTrvWYJaPsu5YBzl0cUvjHOI81fvT6+TgsS5Qh
	4Te+TmsJV6bdHAi4KEVGGryyTctDCzSZlsId9CCVOtE51eEvzwKAfX2pxeb99bvlgZc4
	H99BkY4OZEpo2IOdgyxl29h22posqrh+2juCA=
Received: by 10.110.63.6 with SMTP id l6mr3439629tia.4.1216623753478;
	Mon, 21 Jul 2008 00:02:33 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 21 Jul 2008 00:02:33 -0700 (PDT)
Message-ID: <ca0f59980807210002v479176bcm363e11aa52454f56@mail.gmail.com>
Date: Mon, 21 Jul 2008 15:02:33 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <4883A568.10709@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <4883A568.10709@t-online.de>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] Kernel fixes for Cygwin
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
X-List-Received-Date: Mon, 21 Jul 2008 07:02:43 -0000

On Mon, Jul 21, 2008 at 4:51 AM, Christian Franke
<Christian.Franke@t-online.de> wrote:
> This adds Cygwin support to kernel sources. It handles the issues introduced
> by PE->ELF conversion and adds support for HAVE_ASM_USCORE.
>
> Christian
>
> 2007-07-20      Christian Franke  <franke@computer.org>
>
>        * include/grub/dl.h: Remove .previous, gas supports this only
>        for ELF format.
>
>        * include/grub/symbol.h [__CYGWIN__] (#define FUNCTION/VARIABLE):
>        Remove .type, gas supports this only for ELF format.
>
>        * kern/dl.c (grub_dl_resolve_symbols): Add check for grub_mod_init
>        and grub_mod_fini for symbols without a type. Handle HAVE_ASM_USCORE
>        case for these symbols.
>        (grub_dl_resolve_dependencies): Add check for trailing nullbytes
>        in symbol table. This fixes an infinite loop if table is zero filled.
>
>        * kern/i386/dl.c [__CYGWIN__] (fix_pc_rel_relocation): New function
>        to fix bad PC relative relocation produced by objcopy.
>        [__CYGWIN__] (grub_arch_dl_relocate_symbols): Add fix of PC relative
> relocation.
>        (grub_arch_dl_relocate_symbols): Abort on unknown relocation type.

Hi,

I'm not fond of fixing elf relocation bug in dl.c. First of all, this
is an objcopy bug, it may be changed in the future, also, it makes
modules compiled by cygwin not compatible with those compiled by elf
gcc.

Perhaps you can write a small tool, which fix various bugs after using
objcopy to generate the module file.

-- 
Bean


