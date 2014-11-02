Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xkk4Y-00020G-Om
	for mharc-grub-devel@gnu.org; Sat, 01 Nov 2014 21:35:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40859)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xkk4Q-0001vx-23
	for grub-devel@gnu.org; Sat, 01 Nov 2014 21:35:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xkk4I-0000L1-J4
	for grub-devel@gnu.org; Sat, 01 Nov 2014 21:35:05 -0400
Received: from [50.115.112.57] (port=41164 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xkk4I-0000Kw-DF
	for grub-devel@gnu.org; Sat, 01 Nov 2014 21:34:58 -0400
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:52127
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1Xkk4G-001P4x-Pr
	for grub-devel@gnu.org; Sat, 01 Nov 2014 19:34:57 -0600
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: workaround install boot on btrfs with windows partition scheme
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <CAA91j0UzByopA2oimUwba=bcuOcU47XHq1Leb8+CvbYTvWK5Fg@mail.gmail.com>
Date: Sat, 1 Nov 2014 19:34:56 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <128E41CD-F94A-4CAF-A90E-C6F007AFE28A@colorremedies.com>
References: <20141030083243.GA7083@linux-dsax.tai.apac.novell.com>
	<CAA91j0UzByopA2oimUwba=bcuOcU47XHq1Leb8+CvbYTvWK5Fg@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Sun, 02 Nov 2014 01:35:13 -0000


On Oct 30, 2014, at 6:42 AM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>=20
> I still believe this is more flexible; in particular, /boot/grub on
> btrfs has problems with unwritable grubenv (quite a few people are hit
> by this now, when openSUSE defaults to single btrfs partition) so
> having separate /boot as ext2 makes sense.

Hmm, interesting. What's the nature of this problem with grubenv on =
btrfs? Is the current grubenv code expecting the file to be contiguous, =
and due to COW on btrfs it ends up not being contiguous? Does setting =
xattr +C on grubenv fix the problem?

Having separate /boot on ext was fine as a short/medium term work =
around, but /boot on btrfs has use case benefits so it really needs to =
work eventually.


Chris Murphy=

