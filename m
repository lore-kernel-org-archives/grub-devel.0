Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IgSbf-0001Sq-3s
	for mharc-grub-devel@gnu.org; Fri, 12 Oct 2007 18:03:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IgSbd-0001SG-Hx
	for grub-devel@gnu.org; Fri, 12 Oct 2007 18:03:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IgSbc-0001S4-Mc
	for grub-devel@gnu.org; Fri, 12 Oct 2007 18:03:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IgSbc-0001S1-Jl
	for grub-devel@gnu.org; Fri, 12 Oct 2007 18:03:40 -0400
Received: from khepri.openbios.org ([80.190.231.112])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <stepan@openbios.org>) id 1IgSbb-00030G-VE
	for grub-devel@gnu.org; Fri, 12 Oct 2007 18:03:40 -0400
Received: from stepan by khepri.openbios.org with local (Exim 4.68)
	(envelope-from <stepan@openbios.org>) id 1IgSbZ-0001zu-D4
	for grub-devel@gnu.org; Sat, 13 Oct 2007 00:03:37 +0200
Date: Sat, 13 Oct 2007 00:03:37 +0200
From: Stefan Reinauer <stepan@openbios.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071012220337.GB21996@coresystems.de>
References: <20071012161955.GA26491@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20071012161955.GA26491@thorin>
X-Operating-System: Linux 2.6.22.5-29-default on an x86_64
User-Agent: Mutt/1.5.16 (2007-06-09)
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] ELF program header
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
X-List-Received-Date: Fri, 12 Oct 2007 22:03:41 -0000

* Robert Millan <rmh@aybabtu.com> [071012 18:19]:
> It seems that grub-mkimage generates awkward ELF files, in which the Program
> header table is at the end of the file instead of right after the ELF header.
> 
> 
>   - Our own ELF loader doesn't like phdroff > 0x2000 either, from
>     loader/i386/pc/multiboot.c:

I think such a fixed address makes little sense, however there are
reasons to put the phdr in front.

>   /* FIXME: Should we support program headers at strange locations?  */
>   if (ehdr->e_phoff + ehdr->e_phnum * ehdr->e_phentsize > MULTIBOOT_SEARCH)
>     return grub_error (GRUB_ERR_BAD_OS, "program header at a too high offset");
> 
> This breaks self-boot in the LinuxBIOS target.  Moving the Program header
> (see attached patch) fixed it, with no apparent drawbacks or regressions in
> any of the ELF loaders around (tested on LinuxBIOS ELF loader and Efika OF).

I assume this was with LinuxBIOSv3 and Qemu?

> I'm not completely sure of its correctness though, and would appreciate if
> someone with a better understanding of ELF can comment on it.  

There's one good reason to put ELF headers in the beginning, that is
streaming of ELF files. If you get your ELF from a streaming
decompression algorithm you have to 
- either copy your elf to memory completely before loading it a second
  time
- or decompress it twice
- or you put the phdr in the beginning :-)

> I don't know if my proposed solution could overwrite valid data.  Are the
> segments garanteed to always leave room for the program header, do we
> have to explicitly check for that, or perhaps we need to relocate the segments
> when needed?

We tried the same but the patch was a lot bigger, trying to actually
leave space in the beginning. Your patch might be enough, that would be
really nice. I didn't really get the sense behind the layers of grub
magic around read() and write(). Looking at the code, it looks
completely wrong, but it surprisingly seemed to work in LBv3.

>    /* Append entire segment table to the file.  */
> -  phdroff = ALIGN_UP (grub_util_get_fp_size (out), sizeof (long));
> +  phdroff = ALIGN_UP (sizeof (ehdr), sizeof (long));
>    grub_util_write_image_at (phdrs, grub_target_to_host16 (ehdr.e_phentsize)
>  			    * grub_target_to_host16 (ehdr.e_phnum), phdroff,
>  			    out);

Stefan

-- 
coresystems GmbH • Brahmsstr. 16 • D-79104 Freiburg i. Br.
      Tel.: +49 761 7668825 • Fax: +49 761 7664613
Email: info@coresystems.de  • http://www.coresystems.de/


