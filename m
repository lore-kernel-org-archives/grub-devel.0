Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TyrfS-0007Sx-UI
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2013 17:22:38 -0500
Received: from eggs.gnu.org ([208.118.235.92]:50959)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TyrfP-0007Qf-38
	for grub-devel@gnu.org; Fri, 25 Jan 2013 17:22:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TyrfM-00072a-BP
	for grub-devel@gnu.org; Fri, 25 Jan 2013 17:22:35 -0500
Received: from qmta02.emeryville.ca.mail.comcast.net ([76.96.30.24]:46102)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TyrfM-00072L-0X
	for grub-devel@gnu.org; Fri, 25 Jan 2013 17:22:32 -0500
Received: from omta13.emeryville.ca.mail.comcast.net ([76.96.30.52])
	by qmta02.emeryville.ca.mail.comcast.net with comcast
	id sLVH1k00317UAYkA2NNUWk; Fri, 25 Jan 2013 22:22:28 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.205.42])
	by omta13.emeryville.ca.mail.comcast.net with comcast
	id sNNT1k0010vQSkg8ZNNTcf; Fri, 25 Jan 2013 22:22:28 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: SCO Unix
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20130125220853.GL1767@csclub.uwaterloo.ca>
Date: Fri, 25 Jan 2013 15:22:26 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <523066A4-21A3-48ED-A68A-CA49A54E652D@colorremedies.com>
References: <op.wrg22kxixh0hze@dell>
	<20130125215414.GK1767@csclub.uwaterloo.ca>
	<CB60CB1A-B47D-4710-9C7A-BBCC5B3833EE@colorremedies.com>
	<20130125220853.GL1767@csclub.uwaterloo.ca>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1359152548;
	bh=nD5G2+hVCSaOclbXDRbhoulYkgQxlZJUA9eiFf6y7w0=;
	h=Received:Received:Content-Type:Mime-Version:Subject:From:Date:
	Message-Id:To;
	b=ltL+wqcPbpN/xFBKXt6Apt+PBz3FcpQnix2x6Dr3kl+mjSNuQGVcHf8ru6cOKkPdN
	MwIgO11u2kIFZqk7Yrx3udOvpUzBPB+ZQaR9ryCD+BB+p0UlW0xI+CV/Bp1C+iSIYg
	I/mFT5ZNgpDQ17O3VdY8Fd5F8jtCq0lQ+ioyO/zWZGPXZfNLbGnv2fILBN5k14zSae
	XVVvcjcaqy2+tAs4kExgIIoEry+6Dt1g+VMf7KTVNoxH0tfty0upbnVzhj10ZT7sva
	soiBHEeCzCmtUfGhj39COuImzy1SjMboTBSyqAtCIckJHMpmVY+ZLw5ALoMq8p9P29
	DcCrCkh4MSIMw==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 76.96.30.24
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
X-List-Received-Date: Fri, 25 Jan 2013 22:22:37 -0000


On Jan 25, 2013, at 3:08 PM, Lennart Sorensen =
<lsorense@csclub.uwaterloo.ca> wrote:

> On Fri, Jan 25, 2013 at 03:06:32PM -0700, Chris Murphy wrote:
>> Fedora 15 and older, is GRUB 0.9x, and the grub.conf was manually =
produced except for the Fedora entries (initially anaconda, and then =
after that for kernel updates, grubby).
>>=20
>> Fedora 16 and newer, it's GRUB 2, and anaconda calls grub-mkconfig to =
produce the initial grub.cfg, and uses grubby to add entries for kernel =
updates.
>>=20
>> So actually I don't understand the question because Fedora itself =
would not ever have detected another OS. Either it's manually added to =
grub.conf in the old days, or it's autodetected (or not autodetected) by =
os-prober via grub-mkconfig on more recent Fedoras.
>=20
> I suspect your theory is even better than mine was.

I vaguely recall that Fedora 16 DVD upgrades and preupgrade did step on =
the old GRUB and replaced it with a new one, and called grub-mkconfig to =
make a grub.cfg. So I'm going to guess that's what's happened. And the =
OP thinks GRUB detects installed systems dynamically rather than =
depending on a premade configuration file.

Chris Murphy=

