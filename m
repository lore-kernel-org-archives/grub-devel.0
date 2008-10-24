Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KtLUk-0003PF-KD
	for mharc-grub-devel@gnu.org; Fri, 24 Oct 2008 08:10:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KtLUi-0003Oh-W8
	for grub-devel@gnu.org; Fri, 24 Oct 2008 08:10:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KtLUi-0003OC-2D
	for grub-devel@gnu.org; Fri, 24 Oct 2008 08:10:20 -0400
Received: from [199.232.76.173] (port=55968 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KtLUh-0003O6-Tq
	for grub-devel@gnu.org; Fri, 24 Oct 2008 08:10:19 -0400
Received: from igw2.br.ibm.com ([32.104.18.25]:57968)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mrabran@linux.vnet.ibm.com>) id 1KtLUh-0002OT-Dj
	for grub-devel@gnu.org; Fri, 24 Oct 2008 08:10:19 -0400
Received: from d24relay01.br.ibm.com (unknown [9.8.31.16])
	by igw2.br.ibm.com (Postfix) with ESMTP id C817117F5CA
	for <grub-devel@gnu.org>; Fri, 24 Oct 2008 10:09:16 -0200 (BRDT)
Received: from d24av01.br.ibm.com (d24av01.br.ibm.com [9.18.232.46])
	by d24relay01.br.ibm.com (8.13.8/8.13.8/NCO v9.1) with ESMTP id
	m9OC9wnT1220846
	for <grub-devel@gnu.org>; Fri, 24 Oct 2008 09:09:58 -0300
Received: from d24av01.br.ibm.com (loopback [127.0.0.1])
	by d24av01.br.ibm.com (8.12.11.20060308/8.13.3) with ESMTP id
	m9OCACYH004047
	for <grub-devel@gnu.org>; Fri, 24 Oct 2008 10:10:13 -0200
Received: from [9.18.200.108] ([9.18.200.108])
	by d24av01.br.ibm.com (8.12.11.20060308/8.12.11) with ESMTP id
	m9OCA7G8003872; Fri, 24 Oct 2008 10:10:08 -0200
From: Manoel <mrabran@linux.vnet.ibm.com>
To: Hollis Blanchard <hollisb@us.ibm.com>
In-Reply-To: <1224788935.16720.38.camel@localhost.localdomain>
References: <1224622323.31194.81.camel@localhost.localdomain>
	<1224784802.9254.56.camel@manoel-laptop>
	<1224788935.16720.38.camel@localhost.localdomain>
Content-Type: text/plain
Date: Fri, 24 Oct 2008 10:10:15 -0200
Message-Id: <1224850215.7358.12.camel@manoel-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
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
X-List-Received-Date: Fri, 24 Oct 2008 12:10:21 -0000

I changed the load-base to 0x200000 in the note segment that mkelfimage
creates. After that grub2 found the modules info header in the correct
position (as stated in the program header) and was able to load all
modules correctly.
Maybe the Open Firmware detected the overlapping and tried to load the
segment in another place, and for some reason the data write was
corrupted.
Sounds like a OF's bug and I'll report it as you suggested. To me the
correct behavior would be load things in place and correctly even with
overlapping memory.

And about the note section, what is the point in create it with
hardcoded variables? I don't see a reason to have this note segment
unless the user want to use different variables values than the
configured in OF. 
 

Thanks for the help so far, it was very useful.
On Thu, 2008-10-23 at 14:08 -0500, Hollis Blanchard wrote:
> On Thu, 2008-10-23 at 16:00 -0200, Manoel wrote:
> > 
> > I talked with some folks at #pppc64 on freenode an they suggest that
> > the
> > OF is loading things in the wrong place could a problem with my
> > load-base:
> > 
> >         real-base                c00000              c00000 
> >         virt-base                ffffffff            ffffffff 
> >         real-size                1000000             1000000 
> >         virt-size                ffffffff            ffffffff 
> >         load-base                4000                4000
> > 
> > they suggested to change load-base from 4000 to 200000 but I hava yet
> > to try it.  They also said that the note section can override
> > load-base (and maybe we have some problem there?)
> 
> It's possible. See below.
> 
> > I'm now reading PARP documentation to learn more about OF behavior. I
> > thought these machine were CHRP but they are actually PARP (is that
> > right?). Son only today I was able to get the correct documentation.
> 
> PAPR was based on the older CHRP specification.
> 
> > > Look at the segment list again:
> > > > Program Headers:
> > > >  Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Align
> > > >  LOAD           0x0000b4 0x00010000 0x00010000 0x0cbe4 0x14098 RWE 0x10
> > > >  GNU_STACK      0x00cc98 0x00000000 0x00000000 0x00000 0x00000 RWE 0x4
> > > >  LOAD           0x00cc98 0x0002d000 0x0002d000 0x5c1c8 0x5c1c8 RWE 0x4
> > > >  NOTE           0x068e60 0x00000000 0x00000000 0x0002c 0x00000 R   0x4
> > > 
> > NOTE 0x068e60 0x00000000 0x00000000 0x0002c 0x00000 R 0x4
> > this line look somehow wrong. NOTE will be loaded at the address 0?
> > and will occupy no memory? that is the same as don't having NOTE at
> > all right?
> 
> NOTE is interpreted by the loader (firmware), but not actually loaded
> into memory. This is a binary structure that can be used to set some of
> the environment variables you mention above.
> 
> The NOTE segment (segment, not section) is created by
> util/elf/grub-mkimage.c . You can see that load-base is set to 0x4000 in
> that code. Since your text starts at 0x10000, that means your binary can
> be at most 0xc000 bytes (48KB) large before it overlaps the text area.
> That isn't necessarily a problem; firmware is probably using memmove()
> (which handles overlapping areas) to load the segments into place.
> 
> It's probably worth trying a different load-base to see if that could be
> the problem here.
> 
-- 
Best Regards,

Manoel Abranches <mrabran@linux.vnet.ibm.com>
IBM Linux Technology Center Brasil



