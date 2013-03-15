Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UGKoj-00032e-6v
	for mharc-grub-devel@gnu.org; Thu, 14 Mar 2013 22:56:25 -0400
Received: from eggs.gnu.org ([208.118.235.92]:53840)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UGKoh-00032J-RA
	for grub-devel@gnu.org; Thu, 14 Mar 2013 22:56:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UGKog-0000y6-DK
	for grub-devel@gnu.org; Thu, 14 Mar 2013 22:56:23 -0400
Received: from qmta15.emeryville.ca.mail.comcast.net ([76.96.27.228]:36525)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UGKog-0000xz-5C
	for grub-devel@gnu.org; Thu, 14 Mar 2013 22:56:22 -0400
Received: from omta21.emeryville.ca.mail.comcast.net ([76.96.30.88])
	by qmta15.emeryville.ca.mail.comcast.net with comcast
	id Be111l0031u4NiLAFewLqr; Fri, 15 Mar 2013 02:56:20 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.205.42])
	by omta21.emeryville.ca.mail.comcast.net with comcast
	id BewJ1l00Y0vQSkg8hewKZ1; Fri, 15 Mar 2013 02:56:20 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: USB3 3TB HDD boot
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20130315063812.4b84a40f@opensuse.site>
Date: Thu, 14 Mar 2013 20:56:18 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <F2178D57-BC75-441E-A02C-7CF32A94C0FB@colorremedies.com>
References: <CAN+r_45iPQV6yKAopDX4L5i3-E3AOttVtsYSzWz9dRZ0nsYQoQ@mail.gmail.com>
	<1360696755.21718.53.camel@pracovna>
	<CAN+r_44uOX0WarOGAu8XhbyZUfEohxzSBScB+it_woKUR0sfoQ@mail.gmail.com>
	<20130304191935.GF20462@csclub.uwaterloo.ca>
	<5134F71F.1040300@gmail.com>
	<20130304194307.GJ20462@csclub.uwaterloo.ca>
	<DA9F8AC9-ACE8-4028-A3C6-A699F0402B7E@colorremedies.com>
	<51359D36.1040105@gmail.com>
	<4C3F5BBE-86BD-488F-A5FE-9D834B428189@colorremedies.com>
	<20130315063812.4b84a40f@opensuse.site>
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Andrey Borzenkov <arvidjaar@gmail.com>
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1363316180;
	bh=I9OsIik946kxP4mp5qSC8KahQ+uuo9clc+NUTZrbCBs=;
	h=Received:Received:Content-Type:Mime-Version:Subject:From:Date:
	Message-Id:To;
	b=P2jaEGWRoEDaQoR7UIR/0XdEPs28myUaZtHHGqzXfMtug5vIL4qME59WmH2CIDiPg
	evfm3PinVN2T8nQX0G/CFkQXhZscozKJB9tM91vhJ+4FqRxpKtcVvgiW9BYehAoDNd
	XX0ULossiXIKgyiP6FheKt5R0XL143bSFzo8x0hsmsiblVtI9/dzJqAi+T02JDcU4t
	OqJJ59Mkhfe03IVQIkB6nyybMhcTdqr/ij+WOqEfju0JWXSPoXzqhSDIexb3KU8NbN
	oKUkb2G4Yz0bJNyIFgn+vQAYLnYnNcidw0590cJA3H454ZJFM1sgIn6s7EccYtIZqh
	PT+EJk872DVtg==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 76.96.27.228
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
X-List-Received-Date: Fri, 15 Mar 2013 02:56:24 -0000


On Mar 14, 2013, at 8:38 PM, Andrey Borzenkov <arvidjaar@gmail.com> =
wrote:
>>=20
>> I have anecdotal evidence these drives are now in the wild. Mac user =
with a new 3TB Seagate USB 3 external drive:
>> Device / Media Name:      Seagate Backup+ Desk Media
>>=20
>> This is not very descriptive. But when I ask the user to display the =
GPT with gdisk, there's normal output, except for this line:
>> Logical sector size: 4096 bytes
>>=20
>> Next, when I have him report the result from:
>> sudo dd if=3D/dev/disk3 count=3D2 2>/dev/null | hexdump -C
>>=20
>> The 1st 512 bytes reported is the PMBR, but the 2nd 512 bytes is =
garbage, not the GPT header as expected.
>>=20
>=20
> It is possible that you need to read in physical sector size; what if
> you try bs=3D4k?

Right, for a 4Kn drive, to read LBA 1 and get the GPT header I'd need:

sudo dd if=3D/dev/disk3 skip=3D8 count=3D1 2>/dev/null | hexdump -C


Chris Murphy=

