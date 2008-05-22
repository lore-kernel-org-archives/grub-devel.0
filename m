Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JyzGK-0002Cp-7u
	for mharc-grub-devel@gnu.org; Wed, 21 May 2008 21:06:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JyzGI-0002BJ-9h
	for grub-devel@gnu.org; Wed, 21 May 2008 21:06:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JyzGE-000299-7p
	for grub-devel@gnu.org; Wed, 21 May 2008 21:06:29 -0400
Received: from [199.232.76.173] (port=35942 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JyzGE-000293-3a
	for grub-devel@gnu.org; Wed, 21 May 2008 21:06:26 -0400
Received: from c60.cesmail.net ([216.154.195.49]:57106)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JyzGD-0003IZ-KD
	for grub-devel@gnu.org; Wed, 21 May 2008 21:06:25 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 21 May 2008 21:06:24 -0400
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id E87BA619058;
	Wed, 21 May 2008 21:06:23 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: "Isaac M. Marcos" <isaacmarcos100010@gmail.com>
In-Reply-To: <200805212021.11751.isaacmarcos100010@gmail.com>
References: <200805080454.54578.isaacmarcos100010@gmail.com>
	<3ac92b10805161048q6b4e12b4kd8cca66644d904a9@mail.gmail.com>
	<1210960960.19414.6.camel@dv>
	<200805212021.11751.isaacmarcos100010@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Date: Wed, 21 May 2008 21:06:22 -0400
Message-Id: <1211418382.5913.60.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1 (2.22.1-2.fc9) 
Content-Transfer-Encoding: 8bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: grub-devel@gnu.org
Subject: Re: grub-probe gets a segfault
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
X-List-Received-Date: Thu, 22 May 2008 01:06:31 -0000

On Wed, 2008-05-21 at 20:20 -0430, Isaac M. Marcos wrote:
> El Friday 16 May 2008 13:32:40 Pavel Roskin escribió:

> > I think because it has no LVM label.  Maybe /dev/sda6 was holding a LVM
> > physical volume before, and the label was not erased when it became a
> > RAID partition.
> 
> I cheked, and both partitions (sda5,sda6) have LVM labels, and correctly so:
> 
> /dev/sda5 (for example):
> 0000:0200 LABELONE........?ÍÉC ...LVM2 001npzaBI7ZXIhG29Uxcg1lkUIlTNTS6wbR
> 0000:0240 .../.............................................ð..............
> 
> sda5,sdb5,sdc5,sdd5 form a RAID5 disk (md1) ON which LVM was set up.
> sda6,sdb6,sdc6,sdd6 form a RAID5 disk (md2) ON which LVM was set up.

I suspected something like that.

> pvck /dev/md1
>   Found label on /dev/md1, sector 1, type=LVM2 001
>   Found text metadata area: offset=4096, size=192512
> pvck /dev/md2
>   Found label on /dev/md2, sector 1, type=LVM2 001
>   Found text metadata area: offset=4096, size=192512
> 
> Some kind of deep interaction is going on?

Nothing deep, really.  It just shows that searching for some marker on a
partition is inherently wrong.  Whatever fixed marker is used, there is
a substantial probability of it being found without it being a valid
marker.  Data on partitions is not random.

> Let me explain something:
> Neither "/" or "/boot" has anything to do with RAID or LVM in this system. It 
> was setup like this exactly to prevent this kind of interferences on boot. 
> They are "/dev/sda1" and "/dev/sda2", plain ext3 partitions.
> 
> And here comes grub-probe, testing every disk and partition on the system, 
> testing for LVM, and many other things, and failing in the process.

I can fix the LVM code not to overrun the buffer.  The right solution
would be to improve check for LVM partitions to match pvck behavior (in
addition to the overrun check).

> I think it boils down to this main idea:
> Could it test simple partitions first and if / is found, stop scanning?
> Why it needs to scan anything else if the requested partition has been found?

I think the idea is to reuse the code used in the bootloader.  We want
to give the user the full list of partitions at the boot time.  And we
don't want the bootloader to hang.  It's better to check the same code
while in the OS and find possible problems early and in the protected
environment.

-- 
Regards,
Pavel Roskin


