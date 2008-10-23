Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kt5YS-0006ze-Bm
	for mharc-grub-devel@gnu.org; Thu, 23 Oct 2008 15:09:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kt5YQ-0006zZ-8s
	for grub-devel@gnu.org; Thu, 23 Oct 2008 15:09:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kt5YN-0006yF-N5
	for grub-devel@gnu.org; Thu, 23 Oct 2008 15:09:04 -0400
Received: from [199.232.76.173] (port=39443 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kt5YN-0006y6-JP
	for grub-devel@gnu.org; Thu, 23 Oct 2008 15:09:03 -0400
Received: from e8.ny.us.ibm.com ([32.97.182.138]:51846)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <hollisb@us.ibm.com>) id 1Kt5YN-0007gd-JM
	for grub-devel@gnu.org; Thu, 23 Oct 2008 15:09:03 -0400
Received: from d01relay02.pok.ibm.com (d01relay02.pok.ibm.com [9.56.227.234])
	by e8.ny.us.ibm.com (8.13.1/8.13.1) with ESMTP id m9NJ5hm2028875
	for <grub-devel@gnu.org>; Thu, 23 Oct 2008 15:05:43 -0400
Received: from d01av03.pok.ibm.com (d01av03.pok.ibm.com [9.56.224.217])
	by d01relay02.pok.ibm.com (8.13.8/8.13.8/NCO v9.1) with ESMTP id
	m9NJ8wBJ135780
	for <grub-devel@gnu.org>; Thu, 23 Oct 2008 15:08:58 -0400
Received: from d01av03.pok.ibm.com (loopback [127.0.0.1])
	by d01av03.pok.ibm.com (8.12.11.20060308/8.13.3) with ESMTP id
	m9NJ8vxe010911
	for <grub-devel@gnu.org>; Thu, 23 Oct 2008 15:08:57 -0400
Received: from [9.53.41.42] (slate.austin.ibm.com [9.53.41.42])
	by d01av03.pok.ibm.com (8.12.11.20060308/8.12.11) with ESMTP id
	m9NJ8vQJ010881; Thu, 23 Oct 2008 15:08:57 -0400
From: Hollis Blanchard <hollisb@us.ibm.com>
To: Manoel <mrabran@linux.vnet.ibm.com>
In-Reply-To: <1224784802.9254.56.camel@manoel-laptop>
References: <1224622323.31194.81.camel@localhost.localdomain>
	<1224784802.9254.56.camel@manoel-laptop>
Content-Type: text/plain
Organization: IBM Linux Technology Center
Date: Thu, 23 Oct 2008 14:08:55 -0500
Message-Id: <1224788935.16720.38.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Carlos Roberto do Nascimento Costa <crncosta@linux.vnet.ibm.com>
Subject: Re: PPC64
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
X-List-Received-Date: Thu, 23 Oct 2008 19:09:06 -0000

On Thu, 2008-10-23 at 16:00 -0200, Manoel wrote:
> 
> I talked with some folks at #pppc64 on freenode an they suggest that
> the
> OF is loading things in the wrong place could a problem with my
> load-base:
> 
>         real-base                c00000              c00000 
>         virt-base                ffffffff            ffffffff 
>         real-size                1000000             1000000 
>         virt-size                ffffffff            ffffffff 
>         load-base                4000                4000
> 
> they suggested to change load-base from 4000 to 200000 but I hava yet
> to try it.  They also said that the note section can override
> load-base (and maybe we have some problem there?)

It's possible. See below.

> I'm now reading PARP documentation to learn more about OF behavior. I
> thought these machine were CHRP but they are actually PARP (is that
> right?). Son only today I was able to get the correct documentation.

PAPR was based on the older CHRP specification.

> > Look at the segment list again:
> > > Program Headers:
> > >  Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Align
> > >  LOAD           0x0000b4 0x00010000 0x00010000 0x0cbe4 0x14098 RWE 0x10
> > >  GNU_STACK      0x00cc98 0x00000000 0x00000000 0x00000 0x00000 RWE 0x4
> > >  LOAD           0x00cc98 0x0002d000 0x0002d000 0x5c1c8 0x5c1c8 RWE 0x4
> > >  NOTE           0x068e60 0x00000000 0x00000000 0x0002c 0x00000 R   0x4
> > 
> NOTE 0x068e60 0x00000000 0x00000000 0x0002c 0x00000 R 0x4
> this line look somehow wrong. NOTE will be loaded at the address 0?
> and will occupy no memory? that is the same as don't having NOTE at
> all right?

NOTE is interpreted by the loader (firmware), but not actually loaded
into memory. This is a binary structure that can be used to set some of
the environment variables you mention above.

The NOTE segment (segment, not section) is created by
util/elf/grub-mkimage.c . You can see that load-base is set to 0x4000 in
that code. Since your text starts at 0x10000, that means your binary can
be at most 0xc000 bytes (48KB) large before it overlaps the text area.
That isn't necessarily a problem; firmware is probably using memmove()
(which handles overlapping areas) to load the segments into place.

It's probably worth trying a different load-base to see if that could be
the problem here.

-- 
Hollis Blanchard
IBM Linux Technology Center



