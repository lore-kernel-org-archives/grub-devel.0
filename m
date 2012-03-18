Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S9PHy-00082W-K9
	for mharc-grub-devel@gnu.org; Sun, 18 Mar 2012 19:13:26 -0400
Received: from eggs.gnu.org ([208.118.235.92]:58869)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1S9PFw-0007TA-Is
	for grub-devel@gnu.org; Sun, 18 Mar 2012 19:11:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1S9PFt-0001OU-TY
	for grub-devel@gnu.org; Sun, 18 Mar 2012 19:11:20 -0400
Received: from qmta08.westchester.pa.mail.comcast.net ([76.96.62.80]:55583)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1S9PFt-0001O2-Q5
	for grub-devel@gnu.org; Sun, 18 Mar 2012 19:11:17 -0400
Received: from omta03.westchester.pa.mail.comcast.net ([76.96.62.27])
	by qmta08.westchester.pa.mail.comcast.net with comcast
	id nBAQ1i0010bG4ec58BBEWd; Sun, 18 Mar 2012 23:11:14 +0000
Received: from [192.168.1.145] ([24.9.202.143])
	by omta03.westchester.pa.mail.comcast.net with comcast
	id nBBD1i004368SEo3PBBDBv; Sun, 18 Mar 2012 23:11:14 +0000
From: Chris Murphy <lists@colorremedies.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Subject: MBR vs GPT, which takes priority by GRUB2?
Date: Sun, 18 Mar 2012 17:11:11 -0600
Message-Id: <BEF4E6B6-5EF1-4521-9260-93AF596B1F0B@colorremedies.com>
To: grub-devel <grub-devel@gnu.org>
Mime-Version: 1.0 (Apple Message framework v1084)
X-Mailer: Apple Mail (2.1084)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.62.80
X-Mailman-Approved-At: Sun, 18 Mar 2012 19:13:25 -0400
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
X-List-Received-Date: Sun, 18 Mar 2012 23:11:21 -0000


I have a case where a linux distribution defaults to creating GPT disks, =
on BIOS based hardware. Subsequent re-partitioning by Windows Vista or 7 =
causes the GPT structures to remain untouched and intact, with only LBA =
0 modified such that a valid legacy MBR is created. This condition is =
also reproducible by util-linux fdisk.

When a disk contains a valid legacy MBR *and* an otherwise valid GPT, =
which does GRUB2 honor?

=46rom UEFI 2.3.1 Errata A. 5.3.2 says:If a GPT formatted disk is =
reformatted to the legacy MBR format by legacy software, the last =
logical block might not be overwritten and might still contain a stale =
GPT. If GPT-cognizant software then accesses the disk and honors the =
stale GPT, it will misinterpret the contents of the disk. Software may =
detect this scenario if the legacy MBR contains valid partitions rather =
than a protective MBR (see Section 5.2.1).

So it seems clear that the valid legacy MBR should be honored, and the =
GPT ignored.

Chris Murphy=

