Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Tr1vo-0007Az-Ld
	for mharc-grub-devel@gnu.org; Fri, 04 Jan 2013 02:43:08 -0500
Received: from eggs.gnu.org ([208.118.235.92]:50267)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1Tr1vk-0007Ah-NH
	for grub-devel@gnu.org; Fri, 04 Jan 2013 02:43:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1Tr1vh-0003I2-Rp
	for grub-devel@gnu.org; Fri, 04 Jan 2013 02:43:04 -0500
Received: from qmta11.emeryville.ca.mail.comcast.net ([76.96.27.211]:42385)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1Tr1vh-0003Fx-J2
	for grub-devel@gnu.org; Fri, 04 Jan 2013 02:43:01 -0500
Received: from omta24.emeryville.ca.mail.comcast.net ([76.96.30.92])
	by qmta11.emeryville.ca.mail.comcast.net with comcast
	id jjiz1k0021zF43QABjizh2; Fri, 04 Jan 2013 07:42:59 +0000
Received: from [192.168.1.145] ([24.9.205.42])
	by omta24.emeryville.ca.mail.comcast.net with comcast
	id jjix1k0080vQSkg8kjiyFa; Fri, 04 Jan 2013 07:42:58 +0000
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: bootable RAID, number of member disks limitation
From: Chris Murphy <chris@colorremedies.com>
In-Reply-To: <50E5FF99.4040507@gmail.com>
Date: Fri, 4 Jan 2013 00:42:57 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <7A9B9A31-B448-4D4D-A60F-30AA858F56C6@colorremedies.com>
References: <23B0E78D-7EF4-46B4-85EA-5986CCD4E157@colorremedies.com>
	<50E5FF99.4040507@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1357285379;
	bh=okpcbrvLxtDWJ+MAJ8H6l7I8Rvs+0JXHN1utfDhmvKo=;
	h=Received:Received:Content-Type:Mime-Version:Subject:From:Date:
	Message-Id:To;
	b=WAmBsmkDpnFJ/a24xVoGMTVA0lY74JwH8pOIcZ9ASEl/9lppCHOjcP/IEKXuhooRI
	jHMBnQ81/q/x4R46YI7BzN6qV+GBJDaRSab5WtrNmDp79LTv5myShAFpYOI+g+E148
	1U6ROxe1PYO8CYZ11sZgqKBS9gXzod545ymcRMbMaAJMXo9nDg+Q+OHM825f89huJA
	qpW1dvxXtHXrJ3DtP2m8Rovd8HZamgITlqr0lpW87gKmugVwj/rM13qdgNhajw8EfP
	tlIiTgNWVgn+LVCFJjT1GRuXzmKRRHJ1qlqpUR17ILm7DQgJMbSOMX33zSeb9AuYBU
	UHjAl9a5r+exQ==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 76.96.27.211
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
X-List-Received-Date: Fri, 04 Jan 2013 07:43:07 -0000


On Jan 3, 2013, at 3:00 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> GRUB has no limitation on number on devices other than free memory to
> hold structures and 2^32 for IDs. If there is any other limit it's a =
bug
> and please file a bug report with the images in question (no need to
> install, just use grub-fstest) However BIOS limits the number of disks
> that can be accessed. Theoretically there could be up to 128 (or 256 =
if
> you use floppy numbers as well) accessible through BIOS. The =
convention
> is to use only 16 possible IDs for HDD (0x80-0x8f). In practice many
> BIOSes are limited to less (8 is usual limit).

I'm totally unclear on how to use grub-fstest.

Should ls at grub rescue report all attached devices?

With single disk btrfs only (no md RAID), at a grub command prompt, ls =
reports
(hd0) (hd0,msdos1) (hd1) (hd2) (hd3)

Yet there are 11 devices attached. This is VirtualBox, so this very well =
may be a vbox limitation. I haven't tried it with KVM's SEABIOS yet.

With md RAID only (no Btrfs), ls reports:
(md/root) (hd0) (hd0,msdos1) (hd1) (hd1,msdos1) (hd2) (hd1,msdos2)

Chris Murphy=

