Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PbE90-0002pA-2n
	for mharc-grub-devel@gnu.org; Fri, 07 Jan 2011 10:22:22 -0500
Received: from [140.186.70.92] (port=51012 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PbE8w-0002mn-35
	for grub-devel@gnu.org; Fri, 07 Jan 2011 10:22:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PbE8v-00074M-5G
	for grub-devel@gnu.org; Fri, 07 Jan 2011 10:22:17 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:57725)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PbE8u-00073x-EX
	for grub-devel@gnu.org; Fri, 07 Jan 2011 10:22:17 -0500
Received: by wwb17 with SMTP id 17so18060770wwb.30
	for <grub-devel@gnu.org>; Fri, 07 Jan 2011 07:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=4RovvvzVvfWdU0MBxuEGgbRuv+5PDhACG91OVHzcJKs=;
	b=xTTl55PsMAp2nfcrory5/6XSdOEugEtR8exrQcZXlK92tnbzfSHYU94Uoys+yStxc6
	DXBmi0K8eM0zLEzoS/+mfIJrx8+dlTl9mmJuaAhmVprq67xGjq9ACHzGhyJRXtM7m6dv
	xPTSJAQ/Y0ZvUfK8XEk+T2U6sqpJNj1oGns34=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=VSjv7KNzCwHC09K3b85ruqS/rSOsQTLuF8KoUfheQcf3/QBV1xGwjf1qtFYSz4v1Ko
	/BRnY0FvM+JhX/zVAS3c8mQism65GIFxjmEzV06wKvHGFI7pCS5xdrMd0k8pylPB4fRS
	o0i6S8PZlf2BnP6+V14pUPRQawRmh2sS7pUvQ=
Received: by 10.227.156.196 with SMTP id y4mr15595518wbw.71.1294413715027;
	Fri, 07 Jan 2011 07:21:55 -0800 (PST)
Received: from debian.bg45.phnet (114-230.203-62.cust.bluewin.ch
	[62.203.230.114])
	by mx.google.com with ESMTPS id q18sm17744334wbe.17.2011.01.07.07.21.52
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 07 Jan 2011 07:21:54 -0800 (PST)
Message-ID: <4D272F8F.7000706@gmail.com>
Date: Fri, 07 Jan 2011 16:21:51 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: Doug Nazar <nazard.michi@gmail.com>, 
	The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA7AA5C6FAF801234C29AD5DE"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: RAID patches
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
X-List-Received-Date: Fri, 07 Jan 2011 15:22:19 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA7AA5C6FAF801234C29AD5DE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I've applied the raid?_recover fixes by Doug Nazar.
Endianness fixes were trivial and scattered so I've just redone it myself=
=2E
@Doug: your patches contain some more stuff. Could you rebase them on
trunk and submit separate patches per feature? (patches containing many
things in one are annoying to review.)

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigA7AA5C6FAF801234C29AD5DE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0nL48ACgkQNak7dOguQglcXgD/eQwikVTIfuutjm4oNXDrum81
q1+KzlYTtrMOUTsRCkQA/2AfKQ7hk5W1gGs3/1XA/qNLJdT1xZrpGMD5lEjevlBy
=4IBK
-----END PGP SIGNATURE-----

--------------enigA7AA5C6FAF801234C29AD5DE--

