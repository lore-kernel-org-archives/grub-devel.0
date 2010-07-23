Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcMLV-0000iP-OW
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 13:47:41 -0400
Received: from [140.186.70.92] (port=41924 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcMLM-0000aM-Hr
	for grub-devel@gnu.org; Fri, 23 Jul 2010 13:47:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OcMKo-0005ey-B4
	for grub-devel@gnu.org; Fri, 23 Jul 2010 13:46:59 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:47064)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OcMKo-0005eq-7M
	for grub-devel@gnu.org; Fri, 23 Jul 2010 13:46:58 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 6CBEB7E38
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 13:46:57 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 5CC2B971B; Fri, 23 Jul 2010 13:46:57 -0400 (EDT)
Date: Fri, 23 Jul 2010 13:46:57 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100723174657.GN2632@caffeine.csclub.uwaterloo.ca>
References: <20100722212326.GJ2632@caffeine.csclub.uwaterloo.ca>
	<4C492F0B.6020701@gmail.com>
	<20100723135737.GK2632@caffeine.csclub.uwaterloo.ca>
	<20100723153925.GL2632@caffeine.csclub.uwaterloo.ca>
	<1279906135.16005.17.camel@abranches-laptop>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1279906135.16005.17.camel@abranches-laptop>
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
X-List-Received-Date: Fri, 23 Jul 2010 17:47:40 -0000

On Fri, Jul 23, 2010 at 02:28:55PM -0300, Manoel Rebelo Abraches wrote:
> OF can read FAT12 filesystem.

FAT12, but not FAT16?  How convinient.  Must try that.

> you could format it with fat 12 and then mount it at /boot/grub.
> then you can use grub-install and grub-mkconfig to create a grub.cfg
>  I think the easiest way  is to set a devalias in OF to point to you
> device:
> devalias hd /pci@800000020000200/pci1014,02BD@1/sas/disk@20000 
> then it should appear when you use the 'ls' command.
> you could also set boot-device to
> hd:<parnumber>,grub 
> since OF can read FAT12 filesystem it will be able to find grub there.

Hmm.  Neat.  I will give that a try.

So with /dev/sda4 a fat partition, I still didn't have any luck with:

boot hd:4,\grub

I just get:

0 > boot hd:4,\grub  ok                                                                                                                                                                                                                                                        
0 >

-- 
Len Sorensen

