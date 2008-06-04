Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K3qkB-0001vD-6F
	for mharc-grub-devel@gnu.org; Wed, 04 Jun 2008 07:01:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K3qk7-0001rs-Lz
	for grub-devel@gnu.org; Wed, 04 Jun 2008 07:01:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K3qk6-0001qR-0r
	for grub-devel@gnu.org; Wed, 04 Jun 2008 07:01:23 -0400
Received: from [199.232.76.173] (port=34449 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K3qk5-0001q6-KT
	for grub-devel@gnu.org; Wed, 04 Jun 2008 07:01:21 -0400
Received: from mta31.charter.net ([216.33.127.82]:56399)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1K3qk5-0001FK-Aq
	for grub-devel@gnu.org; Wed, 04 Jun 2008 07:01:21 -0400
Received: from aarprv04.charter.net ([10.20.200.74]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080604110118.ZAPV2641.mta31.charter.net@aarprv04.charter.net>
	for <grub-devel@gnu.org>; Wed, 4 Jun 2008 07:01:18 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv04.charter.net with ESMTP
	id <20080604110118.HHML4495.aarprv04.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Wed, 4 Jun 2008 07:01:18 -0400
Message-ID: <48467600.9090203@isaac.cedarswampstudios.org>
Date: Wed, 04 Jun 2008 07:01:20 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4840123A.5020003@isaac.cedarswampstudios.org>	<48402B87.6060201@isaac.cedarswampstudios.org>	<20080530192626.GA29768@thorin>	<48406B3F.1070704@isaac.cedarswampstudios.org>	<20080531093501.GA6619@thorin>	<48419F91.3070408@isaac.cedarswampstudios.org>	<20080531192640.GA25920@thorin>	<4841C728.5070008@isaac.cedarswampstudios.org>	<ca0f59980806022306s18ce9fc2y32aff0f645aea128@mail.gmail.com>	<48457141.3020405@isaac.cedarswampstudios.org>
	<ca0f59980806031128q3753f536s72bf3cb3d90ac1a5@mail.gmail.com>
In-Reply-To: <ca0f59980806031128q3753f536s72bf3cb3d90ac1a5@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: macbook EFI experiences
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
X-List-Received-Date: Wed, 04 Jun 2008 11:01:24 -0000

how do you apply this patch?  With `patch -p1` I'm getting:
2 out of 4 hunks FAILED -- saving rejects to file 
loader/i386/efi/linux.c.rej

any more infos needed?
-Isaac

Bean wrote:
> Hi,
> 
> I figure it out now, there is some problem with the initrd allocation
> algorithm, the following patch should fix it:
> 
> diff --git a/loader/i386/efi/linux.c b/loader/i386/efi/linux.c
> index ee3fb99..8d0e0c2 100644
> --- a/loader/i386/efi/linux.c
> +++ b/loader/i386/efi/linux.c
> @@ -601,7 +604,7 @@ grub_rescue_cmd_initrd (int argc, char *argv[])
> 
>    lh = (struct linux_kernel_header *) real_mode_mem;
> 
> -  addr_max = grub_cpu_to_le32 (lh->initrd_addr_max);
> +  addr_max = (grub_cpu_to_le32 (lh->initrd_addr_max) << 10);
>    if (linux_mem_size != 0 && linux_mem_size < addr_max)
>      addr_max = linux_mem_size;
> 
> @@ -612,7 +615,8 @@ grub_rescue_cmd_initrd (int argc, char *argv[])
>    addr_max -= 0x10000;
> 
>    /* Usually, the compression ratio is about 50%.  */
> -  addr_min = (grub_addr_t) prot_mode_mem + ((prot_mode_pages * 3) << 12);
> +  addr_min = (grub_addr_t) prot_mode_mem + ((prot_mode_pages * 3) << 12)
> +     + page_align (size);
> 
>    /* Find the highest address to put the initrd.  */
>    mmap_size = find_mmap_size ();
> @@ -625,8 +629,6 @@ grub_rescue_cmd_initrd (int argc, char *argv[])
>         desc = NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
>      {
>        if (desc->type == GRUB_EFI_CONVENTIONAL_MEMORY
> -	  && desc->physical_start >= addr_min
> -	  && desc->physical_start + size < addr_max
>  	  && desc->num_pages >= initrd_pages)
>  	{
>  	  grub_efi_physical_address_t physical_end;
> @@ -635,6 +637,9 @@ grub_rescue_cmd_initrd (int argc, char *argv[])
>  	  if (physical_end > addr_max)
>  	    physical_end = addr_max;
> 
> +          if (physical_end  < addr_min)
> +            continue;
> +
>  	  if (physical_end > addr)
>  	    addr = physical_end - page_align (size);
>  	}
> 



