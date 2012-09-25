Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGdB1-0003r5-VU
	for mharc-grub-devel@gnu.org; Tue, 25 Sep 2012 18:00:23 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38692)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGdAy-0003qz-Tl
	for grub-devel@gnu.org; Tue, 25 Sep 2012 18:00:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGdAw-0001LQ-Se
	for grub-devel@gnu.org; Tue, 25 Sep 2012 18:00:20 -0400
Received: from chiark.greenend.org.uk ([212.13.197.229]:57475)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGdAw-0001Kv-M5
	for grub-devel@gnu.org; Tue, 25 Sep 2012 18:00:18 -0400
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1TGdAu-0001HW-JI
	for grub-devel@gnu.org; Tue, 25 Sep 2012 23:00:16 +0100
Received: from localhost ([127.0.0.1] helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGdAt-0004KY-D9
	for grub-devel@gnu.org; Tue, 25 Sep 2012 23:00:15 +0100
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id AA1F73E43ED
	for <grub-devel@gnu.org>; Tue, 25 Sep 2012 23:00:13 +0100 (BST)
Date: Tue, 25 Sep 2012 23:00:12 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: pxe failing on grub 2.00 for files larger than 50KiB
Message-ID: <20120925220012.GC25791@riva.dynamic.greenend.org.uk>
References: <876272dja0.fsf@pip.fifthhorseman.net>
	<alpine.GSO.2.00.1209251200280.1611@oretfbsg>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <alpine.GSO.2.00.1209251200280.1611@oretfbsg>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 212.13.197.229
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
X-List-Received-Date: Tue, 25 Sep 2012 22:00:23 -0000

On Tue, Sep 25, 2012 at 12:09:16PM -0700, Seth Goldberg wrote:
>  Is it possible that debian mismerged some changes from 2.00?

It would have been extremely hard to do that by mistake, and I'm quite
confident that I didn't.  All our patches are done by explicit *.patch
files in the debian/patches/ directory, and I tightened things up while
packaging 2.00 so that the packaging system now checks that there are no
changes to upstream source beyond what's in those patch files.

We don't patch tftp.c at all.  Indeed, our only patch to anything under
grub-core/net/ is a backport of r4587.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

