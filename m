Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kt1q5-0008RW-2n
	for mharc-grub-devel@gnu.org; Thu, 23 Oct 2008 11:11:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kt1q2-0008PJ-9k
	for grub-devel@gnu.org; Thu, 23 Oct 2008 11:11:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kt1pz-0008NF-FN
	for grub-devel@gnu.org; Thu, 23 Oct 2008 11:11:01 -0400
Received: from [199.232.76.173] (port=38110 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kt1pz-0008Mx-6O
	for grub-devel@gnu.org; Thu, 23 Oct 2008 11:10:59 -0400
Received: from e35.co.us.ibm.com ([32.97.110.153]:49659)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <hollisb@us.ibm.com>)
	id 1Kt1pq-0001nR-MT; Thu, 23 Oct 2008 11:10:51 -0400
Received: from d03relay02.boulder.ibm.com (d03relay02.boulder.ibm.com
	[9.17.195.227])
	by e35.co.us.ibm.com (8.13.8/8.13.8) with ESMTP id m9NF8JIV027318;
	Thu, 23 Oct 2008 11:08:19 -0400
Received: from d03av04.boulder.ibm.com (d03av04.boulder.ibm.com [9.17.195.170])
	by d03relay02.boulder.ibm.com (8.13.8/8.13.8/NCO v9.1) with ESMTP id
	m9NF6tGm141818; Thu, 23 Oct 2008 09:06:59 -0600
Received: from d03av04.boulder.ibm.com (loopback [127.0.0.1])
	by d03av04.boulder.ibm.com (8.12.11.20060308/8.13.3) with ESMTP id
	m9NF6rXf019120; Thu, 23 Oct 2008 09:06:53 -0600
Received: from [9.53.41.42] (slate.austin.ibm.com [9.53.41.42])
	by d03av04.boulder.ibm.com (8.12.11.20060308/8.12.11) with ESMTP id
	m9NF6pho018723; Thu, 23 Oct 2008 09:06:52 -0600
From: Hollis Blanchard <hollisb@us.ibm.com>
To: Pavel Roskin <proski@gnu.org>
In-Reply-To: <20081023012558.mlk1yefps0ws4k4c-cebfxv@webmail.spamcop.net>
References: <1224622323.31194.81.camel@localhost.localdomain>
	<1224626697.3267.19.camel@dv>
	<1224628806.31194.99.camel@localhost.localdomain>
	<20081023012558.mlk1yefps0ws4k4c-cebfxv@webmail.spamcop.net>
Content-Type: text/plain
Organization: IBM Linux Technology Center
Date: Thu, 23 Oct 2008 10:06:49 -0500
Message-Id: <1224774409.16720.22.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Carlos Roberto do Nascimento Costa <crncosta@linux.vnet.ibm.com>,
	Manoel <mrabran@linux.vnet.ibm.com>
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
X-List-Received-Date: Thu, 23 Oct 2008 15:11:02 -0000

On Thu, 2008-10-23 at 01:25 -0400, Pavel Roskin wrote:
> Quoting Hollis Blanchard <hollisb@us.ibm.com>:
> > On IBM POWER servers, there is no HFS partition at all. Instead, there
> > is a "raw" partition onto which you dd an ELF file. Firmware loads the
> > whole thing into memory and jumps at offset 0. Traditionally, yaboot is
> > installed there, and when it runs it does a shoddy job of trying to walk
> > the (DOS) partition table, searching for /etc/yaboot.conf.
> >
> > Once GRUB replaces yaboot/ybin we can happily wave both of these
> > anachronisms goodbye. Firmware on both systems is fully capable of
> > loading ELF files from a filesystem, and since it's on a filesystem
> > there is no need to embed anything or search anywhere: all files
> > (grub.cfg and the modules) should be placed adjacent to the executable.
> 
> Actually, I would prefer all files that don't have to be on HFS or on  
> the raw partition to be on the native partition, so that they can be  
> easily accessed.  That includes grub.cfg.

FWIW, I ran for years with an HFS partition "natively" mounted
on /boot/grub, and I never experienced any instability. Do you have
reason (other than hearsay) to mistrust the Linux HFS driver?

> > As for embedding the path in the executable itself, that's a nice idea
> > until you copy the executable to another system or move your hard disk
> > to another system where devices have different Open Firmware paths and
> > aliases. Another big pain point is building bootable CDs, since these
> > also unfortunately cannot make assumptions about the Open Firmware
> > devices available.
> 
> We can use UUIDs now.  That should alleviate most issues.

Agreed.

> > Just put all the files in the same directory on a real filesystem and be
> > happy. I know I am. :)
> 
> I'm afraid I'm missing something.
> 
> Anyway, I think it's too much to ask from users to change the existing  
> partitioning or mount points.  GRUB can be more compatible with both  
> its i386 implementation and with yaboot by keeping modules in  
> /boot/grub on ext2 or another native filesystem and placing the  
> minimal core to the machine specific boot partition (whether it's HFS  
> or raw or something else).

Actually I don't remember if I had to change the partitioning scheme at
all: isn't GRUB + modules small enough to fit into the typical "ybin
boot partition"?

I don't think asking the user to add an entry to /etc/fstab is an
onerous restriction. After all, they are trying to replace their
distribution's bootloader in the first place, so they almost certainly
have some familiarity with the boot process. Once distributions use
GRUB2 of course, no user intervention would be required.

My basic point is that requiring grub-install and this mystical "hidden
partition in the mist" is just silly. It's completely unnecessary on
systems with filesystem support in firmware, and it's silly to
artificially limit those systems by imposing historical x86 restrictions
onto them.

-- 
Hollis Blanchard
IBM Linux Technology Center



