Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CxU7t-0004x9-FL
	for mharc-grub-devel@gnu.org; Sat, 05 Feb 2005 12:53:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CxU7d-0004oe-TJ
	for grub-devel@gnu.org; Sat, 05 Feb 2005 12:53:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CxU7J-0004j0-Nn
	for grub-devel@gnu.org; Sat, 05 Feb 2005 12:53:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CxU7H-0004fi-Vj
	for grub-devel@gnu.org; Sat, 05 Feb 2005 12:53:08 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CxTkT-00074W-Fa
	for grub-devel@gnu.org; Sat, 05 Feb 2005 12:29:33 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id CDDC686EB
	for <grub-devel@gnu.org>; Sat,  5 Feb 2005 18:24:20 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 03584-06 for <grub-devel@gnu.org>;
	Sat,  5 Feb 2005 18:24:19 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id B5EED86D7
	for <grub-devel@gnu.org>; Sat,  5 Feb 2005 18:24:19 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 68A40C046
	for <grub-devel@gnu.org>; Sat,  5 Feb 2005 18:24:19 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050201045632.GC3969@zulo.hadrons.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 05 Feb 2005 17:24:22 +0000
In-Reply-To: <20050201045632.GC3969@zulo.hadrons.org> (Guillem Jover's
	message of "Tue, 1 Feb 2005 05:56:32 +0100")
Message-ID: <87k6pmrkc9.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: new ELF loader module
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
X-List-Received-Date: Sat, 05 Feb 2005 17:53:32 -0000

Guillem Jover <guillem@hadrons.org> writes:

Hi Guillem,

> This patch merges some of the ELF static image loading functionality
> into an independent elf module. Please test on PPC as I've only tested
> this on x86.

It does not work on the PPC, unfortunately.  it gives the error:

error: Segment doesn't fit in memory reserved for the image

I will get back to this later in this email.

>
> 2005-02-01  Guillem Jover  <guillem@hadrons.org>
>
> 	* conf/i386-pc.rmk (pkg_MODULES): Add `elf.mod'.

I would prefer elf32.mod because we need something similar for 64 bits
ELFs.  Perhaps some macro magic can be used to use the same sourcecode
for 64 bits ELFs...?

> diff -Naupr -x CVS grub2.dl/loader/elf.c grub2.elf/loader/elf.c
> --- grub2.dl/loader/elf.c	1970-01-01 01:00:00.000000000 +0100
> +++ grub2.elf/loader/elf.c	2005-02-01 05:52:12.000000000 +0100

[...]

> +#if GRUB_HOST_SIZEOF_VOID_P == 4
> +
> +typedef Elf32_Addr Elf_Addr;
> +typedef Elf32_Ehdr Elf_Ehdr;
> +typedef Elf32_Phdr Elf_Phdr;
> +
> +#elif GRUB_HOST_SIZEOF_VOID_P == 8
> +
> +typedef Elf64_Addr Elf_Addr;
> +typedef Elf64_Ehdr Elf_Ehdr;
> +typedef Elf64_Phdr Elf_Phdr;
> +
> +#endif

I think the type of loader should not be dependent of the processor.
Perhaps we want a 64 bits ELF loader on the PPC.  Or the other way
around.

> +
> +Elf_Phdr *
> +grub_elf_get_phdr (grub_file_t file, Elf_Ehdr *ehdr)
> +{
> +  Elf_Phdr *phdr = 0;
> +
> +  phdr = (Elf_Phdr *) grub_malloc (ehdr->e_phnum * ehdr->e_phentsize);

You did not check if the allocation was successful.  This can be done
using:

if (!phdr)
  return 0;

> +grub_err_t
> +grub_elf_load_static (grub_file_t file, Elf_Ehdr *ehdr, Elf_Phdr *phdrs,
> +		      Elf_Addr base_offs,
> +		      grub_addr_t base_addr, grub_size_t base_size)

Can you explain what all arguments do and which effect they will have?
I tried fixing this function so it would work for me, but I got
confused and stopped.

On the PPC base_addr and base_offs are the same.  They are set to the
address the kernel should be loaded to.  Here you just load to what is
requested in the ELF, but this is not always the right thing to do.
For example on the PPC you have to claim memory.  If the memory can
not be claimed, the linux loader just uses another address to load
linux to.

Hopefully we can work on this so we can define the right interface
that can handle all weird requirements we could have and still be
flexible enough.  It looks nice already so it should not be too much
work. :)

> --- grub2.dl/loader/powerpc/ieee1275/linux.c	2005-02-01 04:03:26.000000000 +0100
> +++ grub2.elf/loader/powerpc/ieee1275/linux.c	2005-02-01 04:41:31.000000000 +0100

[...]

> +  if (grub_elf_load_static (file, ehdr, phdrs, entry, linux_addr, linux_size))
> +    goto fail;

linux_addr and entry are set to the same values at this point.



When compiling GRUB 2 after committing this patch the following
warnings are shown:

loader/powerpc/ieee1275/linux.c: In function `grub_rescue_cmd_linux':
loader/powerpc/ieee1275/linux.c:150: warning: implicit declaration of function `grub_elf_get_phdr'
loader/powerpc/ieee1275/linux.c:150: warning: assignment makes pointer from integer without a cast
loader/powerpc/ieee1275/linux.c:185: warning: implicit declaration of function `grub_elf_load_static'
loader/powerpc/ieee1275/linux.c:104: warning: unused variable `offset'

Perhaps this an be fixed by adding prototypes.  I am not sure if elf.h
would be the right file to add this because it looks like a copy from
glibc.

Hopefully we can cooperate to fix these remaining issues.  In the
linux loader on the PPC works and after thinking about how the elf64
loader can be implemented.  no need to implement it already, I just
don't want this to make it hard to implement one later.

Thanks,
Marco



