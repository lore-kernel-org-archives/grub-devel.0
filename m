Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OoFzd-0005eP-KI
	for mharc-grub-devel@gnu.org; Wed, 25 Aug 2010 09:26:17 -0400
Received: from [140.186.70.92] (port=45827 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OoFza-0005dE-3B
	for grub-devel@gnu.org; Wed, 25 Aug 2010 09:26:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OoFzY-0005sD-Li
	for grub-devel@gnu.org; Wed, 25 Aug 2010 09:26:13 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:61474)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OoFzY-0005s4-Fv
	for grub-devel@gnu.org; Wed, 25 Aug 2010 09:26:12 -0400
Received: by bwz6 with SMTP id 6so693985bwz.0
	for <grub-devel@gnu.org>; Wed, 25 Aug 2010 06:26:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=vMohQXpV7q3eGhd9KGHPWZlWrmbYwddr8Xeruvg5HcY=;
	b=H3ib7AqV6hHxlytsKHUTEJCVPvVRcmao1jtH7Rdzou5ElzXbEel3Rg2RfXslQNkzaK
	dWdOI5PJFSkoB6KInivfr3VNZVTRgJtKHhW6T+kS3ZSufG4UsVpX7IstmssAICkO4ama
	QM0W0gIqSFWHjfiDOv+JUGolzovVMqSwj6VCA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=iAMQNeGJ3iWyUtJi6Pi9zJQtDHLSBApDzr3eH+uP7dfbxcFryw149iZCyypRlKEJ+5
	0rIrINVkLdue5YLO6MYnr/w3pvkVKt2TjoL56ECFF8tDHZtkMIZT2hHtTpNAspaq2nn7
	LHTNzP4IrFxveiA2NoZ3MltjLLgUlJlQhD208=
Received: by 10.204.69.200 with SMTP id a8mr5897772bkj.36.1282742771480;
	Wed, 25 Aug 2010 06:26:11 -0700 (PDT)
Received: from debian.bg45.phnet (gprs31.swisscom-mobile.ch [193.247.250.31])
	by mx.google.com with ESMTPS id
	f10sm1020626bkl.17.2010.08.25.06.26.08
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 25 Aug 2010 06:26:10 -0700 (PDT)
Message-ID: <4C7519E8.90907@gmail.com>
Date: Wed, 25 Aug 2010 15:26:00 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA33689F25B4DEF5D3197A37D"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Plans on 1.99 release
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
X-List-Received-Date: Wed, 25 Aug 2010 13:26:15 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA33689F25B4DEF5D3197A37D
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. 1.98 was released about half a year ago and it means time is
to release 1.99 soon. There are few patches around which would be pity
if they aren't included in 1.99. Like:
1) RAID-related developpement
2) Legacy menu.lst parser
3) Keyboard layouts and related USB improvements
4) Dynamic menu generation facilities.
5) XZ parts
6) Minix parts
7) NetBSD subpartuition parts
8) Probably few more that I forgot about right now.

My last exam is on 1st of September after which I'll be able to go
through the mail backlog and review the patches.
So the freeze will be on 20th September after which there will be
extensive testing period and 1.99 will be release once we're
sufficiently confident that it contains no major bugs.
The freeze date may be changed to an earlier point in the time if
patches are accepted faster than expected

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigA33689F25B4DEF5D3197A37D
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkx1GegACgkQNak7dOguQglscQD/WUhzXBTPV6bHv9a0pC4PgJxj
CUlmaWoJ75GZCn/2y+8A/iahaU+z9t1Z0PYoWZ2waClu7hVCpgnAG7WFjcn9E07M
=VrT/
-----END PGP SIGNATURE-----

--------------enigA33689F25B4DEF5D3197A37D--

