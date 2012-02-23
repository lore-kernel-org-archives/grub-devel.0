Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0fYq-0007Zo-TE
	for mharc-grub-devel@gnu.org; Thu, 23 Feb 2012 15:46:44 -0500
Received: from eggs.gnu.org ([140.186.70.92]:57845)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kees.bakker@xs4all.nl>) id 1S0fYo-0007Za-Sm
	for grub-devel@gnu.org; Thu, 23 Feb 2012 15:46:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kees.bakker@xs4all.nl>) id 1S0fYn-0004il-Gc
	for grub-devel@gnu.org; Thu, 23 Feb 2012 15:46:42 -0500
Received: from mandjes.xs4all.nl ([82.95.177.154]:51018)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kees.bakker@xs4all.nl>) id 1S0fYn-0004iU-5i
	for grub-devel@gnu.org; Thu, 23 Feb 2012 15:46:41 -0500
Received: from profit.local (profit.local [172.29.0.17])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested) (Authenticated sender: kees)
	by mandjes.xs4all.nl (Postfix) with ESMTPSA id C8D5C19D95E
	for <grub-devel@gnu.org>; Thu, 23 Feb 2012 21:46:37 +0100 (CET)
Message-ID: <4F46A5AD.5080804@xs4all.nl>
Date: Thu, 23 Feb 2012 21:46:37 +0100
From: Kees Bakker <kees.bakker@xs4all.nl>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.2) Gecko/20120216 Thunderbird/10.0.2
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: grub-mount (ubuntu) hangs with hfs+ partition
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 82.95.177.154
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 23 Feb 2012 20:46:43 -0000

Hi,

In Ubuntu (and Debian I guess) there is a grub-mount command.
It's added to grub with branch_fuse.patch, and in that file it mentions
http://lists.gnu.org/archive/html/grub-devel/2011-01/msg00056.html

I have a MacPro system with Ubuntu installed and some HFS+
partitions. Everytime I do a kernel update (and update-grub)
it hangs when a grub-mount command is used on one of the HFS+
partitions.

The grub-mount command does not hang on all my HFS+ partitions.
But the fact that it hangs on one of them makes it very annoying.

I've tried to debug this problem, but I am not making any progress.
The program hangs in a while(1) loop at line 657 in grub-core/fs/hfsplus.c

BTW. I've also tried to contact Macro Gerards (the contributor of the HFS+
code), but I didn't get a reply from him.
-- 
Kees


