Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcMfH-0008Ag-E9
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 14:08:07 -0400
Received: from [140.186.70.92] (port=59601 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcMfE-00088M-DK
	for grub-devel@gnu.org; Fri, 23 Jul 2010 14:08:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OcMfC-0001DT-Ou
	for grub-devel@gnu.org; Fri, 23 Jul 2010 14:08:03 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:35515)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OcMfC-0001DN-LU
	for grub-devel@gnu.org; Fri, 23 Jul 2010 14:08:02 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 09AFCB56D
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 14:08:02 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id EA93AB71E; Fri, 23 Jul 2010 14:08:01 -0400 (EDT)
Date: Fri, 23 Jul 2010 14:08:01 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100723180801.GP2632@caffeine.csclub.uwaterloo.ca>
References: <20100722212326.GJ2632@caffeine.csclub.uwaterloo.ca>
	<4C492F0B.6020701@gmail.com>
	<20100723135737.GK2632@caffeine.csclub.uwaterloo.ca>
	<20100723153925.GL2632@caffeine.csclub.uwaterloo.ca>
	<1279906135.16005.17.camel@abranches-laptop>
	<20100723174657.GN2632@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100723174657.GN2632@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub2 on power6 box.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 23 Jul 2010 18:08:05 -0000

On Fri, Jul 23, 2010 at 01:46:57PM -0400, Lennart Sorensen wrote:
> Hmm.  Neat.  I will give that a try.
> 
> So with /dev/sda4 a fat partition, I still didn't have any luck with:
> 
> boot hd:4,\grub
> 
> I just get:
> 
> 0 > boot hd:4,\grub  ok                                                                                                                                                                                                                                                        
> 0 >

So right now I have this state:

If I go to the open firmware prompt and do:

devalias hd /pci@800000020000200/pci1014,02BD@1/sas/disk@20000
boot hd

Then I can boot the grub image I dd'd to the /dev/sda1 PReP boot
partition.  I can then boot linux after loading the configfile manually
(grub doesn't seem to know /dev/sda4 is where to look for it since it
booted from /dev/sda1 I guess).

The devalias won't stay across reboots (Rather annoying).

So I can now boot from disk with some manual intervention.  That's getting
really close then.

-- 
Len Sorensen

