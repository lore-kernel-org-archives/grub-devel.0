Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DuXWA-0000vl-KI
	for mharc-grub-devel@gnu.org; Mon, 18 Jul 2005 11:26:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DuXW2-0000sb-Ie
	for grub-devel@gnu.org; Mon, 18 Jul 2005 11:26:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DuXVt-0000n3-KD
	for grub-devel@gnu.org; Mon, 18 Jul 2005 11:26:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DuXVt-0000iS-Gq
	for grub-devel@gnu.org; Mon, 18 Jul 2005 11:26:37 -0400
Received: from [204.127.202.56] (helo=sccrmhc12.comcast.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DuXWi-0001wG-QR
	for grub-devel@gnu.org; Mon, 18 Jul 2005 11:27:28 -0400
Received: from [192.168.1.102]
	(c-24-61-140-138.hsd1.ma.comcast.net[24.61.140.138])
	by comcast.net (sccrmhc12) with SMTP
	id <2005071815180801200hbfade>; Mon, 18 Jul 2005 15:18:11 +0000
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <20050716225439.96F7A6EEF6@ws1-5.us4.outblaze.com>
References: <20050716225439.96F7A6EEF6@ws1-5.us4.outblaze.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <11095bcfc8289c38cb4bd5cc613d1347@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 18 Jul 2005 11:18:06 -0400
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
Subject: Re: [PATCH] new ELF64 patch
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
X-List-Received-Date: Mon, 18 Jul 2005 15:26:47 -0000

On Jul 16, 2005, at 6:54 PM, Ruslan Nikolaev wrote:
>
> Ok patch for x86_64 ELF64 support was rewritten.
>
> diff -urN old/multiboot.c new/multiboot.c
> --- old/multiboot.c	2005-07-17 02:50:11.978394408 +0400
> +++ new/multiboot.c	2005-07-17 02:49:41.069093336 +0400
> @@ -89,7 +89,14 @@
>    struct grub_multiboot_header *header;
>    grub_ssize_t len;
>    int i;
> -  Elf32_Ehdr *ehdr;
> +  union {
> +    Elf32_Ehdr *ehdr32;
> +    Elf64_Ehdr *ehdr64;
> +  } hdr;
> +  union {
> +    Elf32_Phdr *phdr32;
> +    Elf64_Phdr *phdr64;
> +  } seg;

I don't like this. I would prefer having grub_rescue_cmd_multiboot() 
call two functions: grub_load_elf32() and grub_load_elf64():

grub_load_elf32(Elf32_Ehdr *header)
{
	if (header->e_ident[EI_CLASS] != ELFCLASS32)
		return error;

	/* load segments */
	...
}

-Hollis



