Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OELq2-0004jR-GS
	for mharc-grub-devel@gnu.org; Tue, 18 May 2010 08:23:58 -0400
Received: from [140.186.70.92] (port=40513 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OELpz-0004j6-LK
	for grub-devel@gnu.org; Tue, 18 May 2010 08:23:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OELpx-0002UQ-75
	for grub-devel@gnu.org; Tue, 18 May 2010 08:23:55 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:44611)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OELpx-0002U7-2Q
	for grub-devel@gnu.org; Tue, 18 May 2010 08:23:53 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1OELpu-0006qY-PI; Tue, 18 May 2010 12:23:50 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1OELpt-000567-00; Tue, 18 May 2010 13:23:49 +0100
Date: Tue, 18 May 2010 13:23:49 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100518122349.GN21862@riva.ucam.org>
References: <20100518121723.GM21862@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100518121723.GM21862@riva.ucam.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Anthony DeRobertis <anthony@derobert.net>,
	Surbhi Palande <surbhi.palande@canonical.com>,
	Joey Hess <joeyh@debian.org>, 540786@bugs.debian.org,
	Robert Wohlrab <robert.wohlrab@gmx.de>
Subject: Re: btrfs-probe branch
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
X-List-Received-Date: Tue, 18 May 2010 12:23:57 -0000

On Tue, May 18, 2010 at 01:17:24PM +0100, Colin Watson wrote:
> I've done basic testing, but would appreciate testing from others as
> well.  For those who don't want to bother checking it out from revision
> control, the patch follows.  It's against trunk, but should apply with
> only a little bit of fuzz to 1.98; just note that in that case you'll
> need to apply the patch for kern/emu/hostdisk.c to util/hostdisk.c
> instead.

Err, just checking whether you were paying attention ... obviously I
meant "you'll need to apply the patch for kern/emu/getroot.c to
util/getroot.c instead".

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

