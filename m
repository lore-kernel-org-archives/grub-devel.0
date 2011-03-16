Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PzsPx-0005eH-86
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2011 11:13:45 -0400
Received: from [140.186.70.92] (port=50428 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PzsPs-0005az-IH
	for grub-devel@gnu.org; Wed, 16 Mar 2011 11:13:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1PzsPp-0000ZM-GA
	for grub-devel@gnu.org; Wed, 16 Mar 2011 11:13:38 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:35007)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1PzsPp-0000Y7-DR
	for grub-devel@gnu.org; Wed, 16 Mar 2011 11:13:37 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 14E4C416; Wed, 16 Mar 2011 11:13:33 -0400 (EDT)
Date: Wed, 16 Mar 2011 11:13:33 -0400
To: grub-devel@gnu.org
Message-ID: <20110316151332.GC343@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Subject: How to debug 'out of disk' error.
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
X-List-Received-Date: Wed, 16 Mar 2011 15:13:43 -0000

I am trying to figure out why grub2 (from Debian Squeeze) gives an 'out
of disk' error when trying to boot from the HD after doing an install.
It ends up at a grub rescue prompt, given it can't even read the disk
well enough to load the full grub.  Doing ls shows the disks, and I can
show the root directory of a partition, but anything further seems to
hit the same 'out of disk' error.

The system is a Compulab CM-iTC which uses an intel tunnelcreek atom
(the new one) with a phoenix bios.  So far Compulab's response when told
it won't boot grub2 was "We know, but syslinux works fine.", which to
me is not a solution at all.  The same system also hangs the Linux 2.6.32
kernel unless 'edd=off' is added to the kernel command line.

So any suggestions on how to go about debuagging this?  Or even any
ideas why grub would give such an error.

-- 
Len Sorensen

