Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NVppX-0006C0-Ao
	for mharc-grub-devel@gnu.org; Fri, 15 Jan 2010 12:19:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NVppU-00068u-70
	for grub-devel@gnu.org; Fri, 15 Jan 2010 12:19:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NVppQ-00063i-FI
	for grub-devel@gnu.org; Fri, 15 Jan 2010 12:19:23 -0500
Received: from [199.232.76.173] (port=36363 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NVppP-000639-FO
	for grub-devel@gnu.org; Fri, 15 Jan 2010 12:19:19 -0500
Received: from mx20.gnu.org ([199.232.41.8]:31223)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1NVppO-00025V-Ju
	for grub-devel@gnu.org; Fri, 15 Jan 2010 12:19:18 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NVppK-0007I6-9G
	for grub-devel@gnu.org; Fri, 15 Jan 2010 12:19:14 -0500
Received: by bwz7 with SMTP id 7so823816bwz.26
	for <grub-devel@gnu.org>; Fri, 15 Jan 2010 09:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=eUlRo1NrmDjnPMCfC+Sr2lIltfMtnr3ijOga4GSbQaw=;
	b=LlRQG9FTaA+ByrJwI6Y9DEInnUwu8PLb6aedtY2D5+xMI6yHTC02FiqSzQbmSHjR9X
	s/qcRNWlSTn2ExAfyByfITO9wJUUKbeAJq3wFaXVkAT4jHievNlaUV8hN/ALB54DS6A0
	TlYQyNgxWCwkTENjmHt2KpfBOTd7o6u6p8TF8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=Dm5G+rer4Kej72Bdf6iZnMy9lklV7U3ZJ6GnlIQj2aF+uSUSHxsa2NxjYU6hZ0/vzX
	2wRdMtKeK4c0S0cooPNvqS6GbDiaytyhM/fXgMGY+D4W8OgyNOcbr5MLgGg1/JA6pixc
	DBQZ5V+E0lNzw3X8Hva2lolicmqpeQW25hTMo=
Received: by 10.204.33.206 with SMTP id i14mr1454314bkd.52.1263575931229;
	Fri, 15 Jan 2010 09:18:51 -0800 (PST)
Received: from debian.bg45.phnet (113-93.203-62.cust.bluewin.ch
	[62.203.93.113])
	by mx.google.com with ESMTPS id 16sm1002632bwz.15.2010.01.15.09.18.49
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 15 Jan 2010 09:18:50 -0800 (PST)
Message-ID: <4B50A373.3060203@gmail.com>
Date: Fri, 15 Jan 2010 18:18:43 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA9CF7130ADD9164A476F5748"
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: [PATCH] Add 2 more E820 to ACPI specification
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Jan 2010 17:19:25 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA9CF7130ADD9164A476F5748
Content-Type: multipart/mixed;
 boundary="------------010409010900050208090209"

This is a multi-part message in MIME format.
--------------010409010900050208090209
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello. This defines 2 more types for mmap_type in a way to match E820
values. As grub legacy and grub2 both just pass E820 values through it
shouldn't be any problem.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------010409010900050208090209
Content-Type: text/x-diff;
 name="e820.diff"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline;
 filename="e820.diff"

=3D=3D=3D modified file 'doc/multiboot.texi'
--- doc/multiboot.texi	2010-01-12 16:49:46 +0000
+++ doc/multiboot.texi	2010-01-15 16:52:03 +0000
@@ -817,7 +817,9 @@
 can be greater than the minimum of 20 bytes. @samp{base_addr} is the
 starting address. @samp{length} is the size of the memory region in byte=
s.
 @samp{type} is the variety of address range represented, where a
-value of 1 indicates available @sc{ram}, and all other values currently
+value of 1 indicates available @sc{ram}, value of 3 indicates usable mem=
ory
+holding ACPI information, value of 4 indicates reserved memory which nee=
ds to
+be preserved on hibernation and all other values currently
 indicated a reserved area.
=20
 The map provided is guaranteed to list all standard @sc{ram} that should=



--------------010409010900050208090209--

--------------enigA9CF7130ADD9164A476F5748
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAktQo3gACgkQNak7dOguQgncPwD+OyAiHu3LPpXU28vHL0ln9g2Z
ArGd22WmTVUpLDHpAKwBAIw8tnM3anlpXo57Hp9CL3MlNa2dHNDV571jXT7NMKc0
=Cq37
-----END PGP SIGNATURE-----

--------------enigA9CF7130ADD9164A476F5748--


