Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VqeSF-0003e8-3g
	for mharc-grub-devel@gnu.org; Wed, 11 Dec 2013 02:43:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41964)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VqeS6-0003cy-IG
	for grub-devel@gnu.org; Wed, 11 Dec 2013 02:43:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VqeRz-0002uw-TY
	for grub-devel@gnu.org; Wed, 11 Dec 2013 02:43:26 -0500
Received: from weald.air.saab.se ([136.163.212.3]:57486)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VqeRz-0002uF-JG
	for grub-devel@gnu.org; Wed, 11 Dec 2013 02:43:19 -0500
Received: from mailhub1.air.saab.se ([136.163.213.4])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id rBB7h8nm016628
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 11 Dec 2013 08:43:08 +0100
Received: from corpappl741.corp.saab.se ([136.163.101.16])
	by mailhub1.air.saab.se (8.13.8/8.13.8) with ESMTP id rBB7h1Hr030754
	for <grub-devel@gnu.org>; Wed, 11 Dec 2013 08:43:01 +0100
Received: from CORPAPPL747.corp.saab.se ([169.254.4.13]) by
	corpappl741.corp.saab.se ([136.163.101.16]) with mapi id 14.03.0158.001;
	Wed, 11 Dec 2013 08:43:01 +0100
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: flash drive timing out, can't boot vmlinuz/initrd (coreboot
	payload)
Thread-Topic: flash drive timing out, can't boot vmlinuz/initrd (coreboot
	payload)
Thread-Index: AQHO9d9TeNMvCXm5r0St21X99B9yKZpOmb2Q
Date: Wed, 11 Dec 2013 07:43:00 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F95CEF3@corpappl747.corp.saab.se>
References: <52A76D6C.6070608@gluglug.org.uk>
In-Reply-To: <52A76D6C.6070608@gluglug.org.uk>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: rBB7h1Hr030754
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=2.593, required 5, BAYES_50 0.80,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1387352582.35787@mI4MMHJ+MWhm/D4LdHvaDw
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Wed, 11 Dec 2013 08:43:08 +0100 (CET)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 136.163.212.3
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
X-List-Received-Date: Wed, 11 Dec 2013 07:43:32 -0000

I think you should plug a USB snooper and look at the flow.
This is initial stuff, so it shouldn't be that much data to look at.

Also, dump the device descriptors using linux (lsusb) for example.
It should help with quirk-searching.

> I am trying to boot a USB flash drive in GRUB2, when used as a payload
> for coreboot.
> This is on a Lenovo Thinkpad X60.
>=20
> I am using this config to boot from a Trisquel live USB (the config in
> correct; it has worked on occasion):
> menuentry 'Boot Trisquel USB' {
>      linux (usb0)/casper/vmlinuz boot=3Dcasper noprompt noeject idle=3Dha=
lt
>      initrd (usb0)/casper/initrd
> }
>=20
> Sometimes, the linux line fails, and I am taken back to grub menu.
> Other times, the linux line works, but the initrd line fails (in this
> case, it boots the kernel but it panics)
> Sometimes both lines work, and I am able to boot into a Trisquel live
> usb sucessfully - very rarely.
> Regardless, when one of the 2 above is true (either vmlinuz and/or
> initrd fails to load), I get this message:
> error: USB Mass Storage request failed
>=20
> Premise: me and phcoder think its a bad/slow USB drive.
>=20
> Here are the attempted fixes (reposted so that they never expire):
> http://paste.debian.net/70166/
> After this, I got the message:
> error: USB Mass Storage request failed (USB Error 7).
>=20
> Then I tried this (reposted to never expire):
> http://paste.debian.net/70171/
> (increase timeout from 1 second to 10 seconds)
>=20
> This changed nothing, so then this fix was attempted (after reverting
> the patches above):
> http://paste.debian.net/70174/
>=20
> After this change, USB booting worked successfully 3 times, but then
> started failing again with these errors:
> error: USB Mass Storage stalled
>=20
> Then this fix was attempted (after reverting the above):
> http://paste.debian.net/70186/
>=20
> This also changed nothing.
>=20
>=20
> What other approaches could be taken to resolve this issue?
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

