Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtiBF-0002T8-G4
	for mharc-grub-devel@gnu.org; Thu, 19 Dec 2013 13:18:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39083)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtiB6-0002St-Hm
	for grub-devel@gnu.org; Thu, 19 Dec 2013 13:18:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtiAx-0002OP-9G
	for grub-devel@gnu.org; Thu, 19 Dec 2013 13:18:32 -0500
Received: from mail-wi0-x22b.google.com ([2a00:1450:400c:c05::22b]:57566)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtiAx-0002OB-2z
	for grub-devel@gnu.org; Thu, 19 Dec 2013 13:18:23 -0500
Received: by mail-wi0-f171.google.com with SMTP id bz8so7301893wib.10
	for <grub-devel@gnu.org>; Thu, 19 Dec 2013 10:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type; bh=nL33x0zOm9+8/b8/omZ5mY8Db4sjMzU+fsoXXaVjitE=;
	b=tUFZhi+F+hu1DIpbr5+5JqJFxkwzWJQwLiDjXKNDC7UyB8UXD1GvJx1sSTvBhVJO7k
	FOEw1c/zZj5L09VK/fh36F58PTZmbpk+x95rFyZP6yYSlTrg+9YcQjWacvKj9ihD+Gvc
	IfQDaySpCA/1wSBrfpndfvfrlGwNfQX4a6hCcVPStHMBYds49ZZH0ygLSW+aVfshhycg
	q/L4BN7nooIgfD+9FJtBAgSAyKH3HQ9dTEwR0Qih3DFQ1W3CqJlgswId01MG4yk+2aZ4
	4oq3XtQdNVBoYzLEa66nbQw+KDxdTWccalqa1Fi3ONgT0Ol8N+Grp0GXvuH+mRsVcicR
	Ys3Q==
X-Received: by 10.180.206.11 with SMTP id lk11mr3809072wic.16.1387477102182;
	Thu, 19 Dec 2013 10:18:22 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id e3sm11504957eeg.11.2013.12.19.10.18.02
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 19 Dec 2013 10:18:21 -0800 (PST)
Message-ID: <52B33858.8030805@gmail.com>
Date: Thu, 19 Dec 2013 19:18:00 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: "next" branch
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="vubshSbU1xfLIxK9kcVhwo8tRlTTvta5v"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22b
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
X-List-Received-Date: Thu, 19 Dec 2013 18:18:41 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--vubshSbU1xfLIxK9kcVhwo8tRlTTvta5v
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I've just created "next" branch which would be used to
commit new features during the release freeze to be merged into master
after the release is done.


--vubshSbU1xfLIxK9kcVhwo8tRlTTvta5v
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKzOFkACgkQmBXlbbo5nOs50QEAi3lLs8s0O1sYLvf70NI7ri20
2KrBlwemyMYAD+M2HN8A/jLGzFJm0GKrRZM77k/uJ2mu5EFXZhHbl1RBQ+x6MMZS
=ish2
-----END PGP SIGNATURE-----

--vubshSbU1xfLIxK9kcVhwo8tRlTTvta5v--

