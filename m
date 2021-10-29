Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mgXOB-0000qM-Qn
	for mharc-grub-devel@gnu.org; Fri, 29 Oct 2021 15:18:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54384)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@monkeyircd.org>)
 id 1mgXO6-0000mG-6g
 for grub-devel@gnu.org; Fri, 29 Oct 2021 15:18:03 -0400
Received: from shcp25.hosting.zen.net.uk ([82.71.204.30]:50694)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@monkeyircd.org>)
 id 1mgXO1-0005fM-Bs
 for grub-devel@gnu.org; Fri, 29 Oct 2021 15:17:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=monkeyircd.org; s=default; h=Content-Transfer-Encoding:MIME-Version:
 Content-Type:References:In-Reply-To:Date:To:From:Subject:Message-ID:Sender:
 Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kQMnF6bcmjgKRtIAoIqxIFjP6BRJ+2I7K0fIEgZlULA=; b=hQr/6Mn5ldF0JKDmWHonN8Ne1x
 DzbZwqEUn0fLHR8ekdMqFaL28DTN2LcLGL/uJQKh04I2B2tWoAHbPXwspn5mRLjFApRRG/NkZaHBs
 PSipNU1B6tUZ2aUr/lxnCgaw78Bsvd8G/2is540hYUpoBP+JnYKEYPoU4gfAQNZ4GdKtwtaaG8A6c
 afvJPuFXWpnkABTfrL7HHZOutS2+8qqsVngufsXVkLGUnI4LwfEH/acqFmWtAhn8xdkj5TVLROT1I
 6XVMzXUAOkKASkY1mdJYUm1sNEER1JVPCmwAFjnUVS+57yltRxbKIloz1pr9C1HEVWO1TGXh3MgYp
 S79Fld3g==;
Received: from [82.69.123.44] (port=29704 helo=[172.28.133.230])
 by shcp25.hosting.zen.net.uk with esmtpsa (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.94.2)
 (envelope-from <chris@monkeyircd.org>)
 id 1mgXMq-00D2w0-IF; Fri, 29 Oct 2021 19:16:40 +0000
Message-ID: <98a3f9feac712cfed2d7377f9f7b1e92df689080.camel@monkeyircd.org>
Subject: Re: Multiboot ELF Loader - Alignment
From: Chris Plant <chris@monkeyircd.org>
To: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Date: Fri, 29 Oct 2021 20:16:36 +0100
In-Reply-To: <6D313D4F-96C8-4852-BA46-89FFD989E761@monkeyircd.org>
References: <20211026123413.7ykln34h66dvvd3i@tomti.i.net-space.pl>
 <6D313D4F-96C8-4852-BA46-89FFD989E761@monkeyircd.org>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.38.3-1 
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-OutGoing-Spam-Status: No, score=-1.0
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - shcp25.hosting.zen.net.uk
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - monkeyircd.org
X-Get-Message-Sender-Via: shcp25.hosting.zen.net.uk: authenticated_id:
 chris@monkeyircd.org
X-Authenticated-Sender: shcp25.hosting.zen.net.uk: chris@monkeyircd.org
Received-SPF: pass client-ip=82.71.204.30; envelope-from=chris@monkeyircd.org;
 helo=shcp25.hosting.zen.net.uk
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 29 Oct 2021 19:18:03 -0000

Daniel,

I'm back home now and I have access to my PC again, so I can answer
more completely.

On Tue, 2021-10-26 at 14:51 +0100, Chris Plant wrote:
> Thanks for the detailed reply, I think I’ve got to the bottom of this
> now, I realised what I missed just after I sent this email.
> 
> > On 26 Oct 2021, at 13:35, Daniel Kiper <dkiper@net-space.pl> wrote:
> > 
> > ﻿Hey,
> > 
> > > On Thu, Oct 21, 2021 at 08:46:06PM +0100, Chris Plant wrote:
> > > Hello,
> > > 
> > > I'm continuing to play with Multiboot2 on ARM64 on a Raspberry
> > > Pi, and
> > > I've run into something which I'm trying to understand.
> > 
> > Why do you use Multiboot2 on ARM64?
> 
> I guess the question is why wouldn’t I?  Is the assumption that I
> should use ARM32 and switch after booting?
> 
> > 
> > > I have an ELF file for my kernel which has two segments (I have
> > > no idea
> > > why rust is giving me two segments, but it is).  If I boot
> > > directly
> > > into the ELF file from the Pi firmware it boots fine, but if I
> > > boot via
> > > GRUB I have issues with data corruption in .rodata which is in
> > > the
> > > second segment.  The first segment (.text) appears to load
> > > correctly.
> > 
> > Could you share the output from "readelf -Wa <kernel>"?
> > Additionally,
> > how is your Multiboot2 header defined in the kernel?
> 
> I don’t have this to hand but I will share when I get back.  The
> multiboot2 header is defined in ASM at the very head of my code.

I've used readelf -la rather than -Wa to avoid including the debugging
symbols which I don't believe add any value here.

First, the original, which fails to boot correctly:

Elf file type is EXEC (Executable file)
Entry point 0x800000
There are 3 program headers, starting at offset 64

Program Headers:
  Type           Offset             VirtAddr           PhysAddr
                 FileSiz            MemSiz              Flags  Align
  LOAD           0x0000000000000200 0x0000000000800000
0x0000000000800000
                 0x0000000000000fd4 0x0000000000000fd4  R E    0x100
  LOAD           0x00000000000011e0 0x0000000000800fe0
0x0000000000800fe0
                 0x00000000000000e0 0x00000000000000e0  R      0x10
  GNU_STACK      0x0000000000000000 0x0000000000000000
0x0000000000000000
                 0x0000000000000000 0x0000000000000000  RW     0x0

 Section to Segment mapping:
  Segment Sections...
   00     .text
   01     .rodata
   02

And the revised, working code, with ld script used to force alignment
of the second segment to 0x1000 (i.e. page aligned):

Elf file type is EXEC (Executable file)
Entry point 0x800000
There are 3 program headers, starting at offset 64

Program Headers:
  Type           Offset             VirtAddr           PhysAddr
                 FileSiz            MemSiz              Flags  Align
  LOAD           0x0000000000000200 0x0000000000800000
0x0000000000800000
                 0x0000000000000fd4 0x0000000000000fd4  R E    0x100
  LOAD           0x00000000000011e0 0x0000000000801000
0x0000000000801000
                 0x0000000000001000 0x0000000000001000  R      0x10
  GNU_STACK      0x0000000000000000 0x0000000000000000
0x0000000000000000
                 0x0000000000000000 0x0000000000000000  RW     0x0

 Section to Segment mapping:
  Segment Sections...
   00     .text
   01     .rodata
   02
> 
> > 
> > > Digging into this, the ELF headers specify a load base address of
> > > 0x801060 for the second segment, but GRUB allocates and loads
> > > this to
> > > 0x802000.  If I change my linker to align the second segment onto
> > > 0x1000 everything works fine.
> > 
> > The Multiboot2 protocol does not tolerate "holes" in the image. You
> > can
> > find good explanation what I mean by that here [1].
> 
> I’ll look into this.

I've read the article and I think my "fixed" linking *is* an image with
a hole as you describe, since we now ask for loading at 0x800000 - less
than 0x801000, and then from 0x801000 to whatever.

> 
> > 
> > > Is this alignment to 0x1000 a defined behaviour of the GRUB
> > > allocator
> > > or Multiboot2?  I'm assuming it's not a problem with the ELF file
> > > as
> > > it's generated by usual means and runs fine otherwise.
> > 
> > I think you should take closer look at grub-
> > core/loader/multiboot_elfxx.c
> > and especially lines starting from 258. It seems to me something
> > around
> > here overwrites part of the image in the memory.
> > 
> 
> I did this and I now understand what is causing the issue.  The
> memory allocator in grub allocates pages and hence aligns the memory
> region to 0x1000.  When the allocator returns it gives the start of
> the region allocated and the segment is loaded to that address, not
> the address specified by the elf file.
> 
> The workaround I’ve used is to align your second segment to 0x1000 or
> to only use one segment.
> 
> Should the defined behaviour be to require segments to be aligned on
> pages, or should grub load as per the elf file?

The issue is in grub-core/loader/multiboot_elfxx.c, line 134:

for (i = 0; i < ehdr->e_phnum; i++)

...

If the image is not relocatable, grub tries to allocate each segment
individually (line 149) (if it is relocatable, grub allocates the
entire requested, continuous block in one allocation, line 112)
  
err = grub_relocator_alloc_chunk_addr (GRUB_MULTIBOOT (relocator), &ch,
                            phdr(i)->p_paddr, phdr(i)->p_memsz);

Although we ask for the base address to be the segment load address,
the relocator allocates pages, and hence the result is page aligned.

We then convert this to a virtual address at line 158:

	      source = get_virtual_current_address (ch);

We then load the segment to the allocated region from line 149/158 at
line 167:

      if (grub_file_read (mld->file, (grub_uint8_t *) source +
load_offset, phdr(i)->p_filesz)
		  != (grub_ssize_t) phdr(i)->p_filesz)

So there is no check that the allocated region is the same as the load
address in the linked file, and because we allocate by page, if there
is > 1 segment, your segments must be page aligned for this code to
work.

I'm happy to fix this, mostly by copying the approach used for
relocatable code, which fits with your comments about there being no
holes in the image.

Thanks again,

Chris

> 
> Chris
> 
> 
> > Daniel
> > 
> > [1]  
> > https://lists.xenproject.org/archives/html/xen-devel/2021-05/msg01003.html
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



