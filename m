Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYSnL-0000N3-9z
	for mharc-grub-devel@gnu.org; Tue, 04 Aug 2009 18:47:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYSnJ-0000Mq-Ka
	for grub-devel@gnu.org; Tue, 04 Aug 2009 18:47:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYSnE-0000Me-6c
	for grub-devel@gnu.org; Tue, 04 Aug 2009 18:47:44 -0400
Received: from [199.232.76.173] (port=36996 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYSnE-0000Mb-1J
	for grub-devel@gnu.org; Tue, 04 Aug 2009 18:47:40 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:48709 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MYSnD-00089T-AL
	for grub-devel@gnu.org; Tue, 04 Aug 2009 18:47:39 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MYSnB-0005YU-HH
	for grub-devel@gnu.org; Wed, 05 Aug 2009 00:47:37 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MYSn9-0001LP-0y
	for grub-devel@gnu.org; Wed, 05 Aug 2009 00:47:35 +0200
Date: Wed, 5 Aug 2009 00:47:35 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090804224735.GB5078@thorin>
References: <d7ead6de0908021253n1a41659chde5cdbd598dcbbd7@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908021253n1a41659chde5cdbd598dcbbd7@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] multiboot on EFI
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
X-List-Received-Date: Tue, 04 Aug 2009 22:47:45 -0000

On Sun, Aug 02, 2009 at 09:53:32PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Was successfully tested with qemu-tianocore with example multiboot
> kernel from multiboot specification. Since real EFI has no VGA video
> fields play a crucial feature and need to be supported. Patch is
> coming but it will surely rely on gfxsplit patch. I also have plans to
> extend it to x86-64 too

Very nice.

>  static grub_err_t
>  grub_multiboot_boot (void)
>  {
> +#ifdef GRUB_MACHINE_EFI
> +  if (! grub_efi_finish_boot_services ())
> +     grub_fatal ("cannot exit boot services");
> +#endif

grub_fatal() terminates GRUB.  I suggest you just error out instead, so that
user can try other things.

> -      mmap_entry->type = type;
> +      switch (type)
> +        {
> +        case GRUB_MACHINE_MEMORY_AVAILABLE:
> +	  mmap_entry->type = GRUB_MULTIBOOT_MEMORY_AVAILABLE;
> +	  break;
> +
> +	default:
> +	  mmap_entry->type = GRUB_MULTIBOOT_MEMORY_RESERVED;
> +	  break;

Is this going to be extended with more `case' stanzas later?  If not,
it'd be more readable with an if/else, or ?:.

> -  grub_loader_set (grub_multiboot_boot, grub_multiboot_unload, 1);
> +  grub_loader_set (grub_multiboot_boot, grub_multiboot_unload, 0);

This breaks text-mode payloads when they're loaded from gfxterm.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


