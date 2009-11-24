Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NCzv9-0007tZ-2i
	for mharc-grub-devel@gnu.org; Tue, 24 Nov 2009 13:15:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NCzv3-0007lY-2i
	for grub-devel@gnu.org; Tue, 24 Nov 2009 13:15:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NCzul-0007S8-7t
	for grub-devel@gnu.org; Tue, 24 Nov 2009 13:15:07 -0500
Received: from [199.232.76.173] (port=60876 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NCzul-0007Rw-26
	for grub-devel@gnu.org; Tue, 24 Nov 2009 13:14:59 -0500
Received: from mail-fx0-f213.google.com ([209.85.220.213]:62395)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NCzuj-0006Jg-CR
	for grub-devel@gnu.org; Tue, 24 Nov 2009 13:14:58 -0500
Received: by fxm5 with SMTP id 5so7596214fxm.8
	for <grub-devel@gnu.org>; Tue, 24 Nov 2009 10:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:x-enigmail-version
	:content-type; bh=wgOXNzza8t9zq5wPgI0QA+LH4qJNoPtglgYpJK6iWe0=;
	b=n+A+stVzJODt3qsmKXqLY67VkQbd9OTeacLF1nSvDL/TMdnVEO/rlkXrKd8YNzmJLG
	2VZBzbH/VZi0+yqCtp1+/Dwc+XtBNDiJ1wG4uingNzHpfipesxeuJ5tg0WtG/TsjZZLv
	Txel9DnzgF7WIlrpmum07vTctp5WQk+ae2EB0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:x-enigmail-version:content-type;
	b=Sf7FrIdPxlAPtdQ+hadL5dImcdYMh6L9GAgiFWjlS49RLGAfr1J+7fXjtt2dzqW4uu
	ZIddOXdsohVnOJGdHItQAcn0hXUB06M2cGkA88YUeonAGKmrHaMJeLeNCQta2/rJd8DK
	q1mJ6gAvYv/hW/tgD8o5P3oIaXYCIjZ+kW6EE=
Received: by 10.86.10.36 with SMTP id 36mr5678393fgj.61.1259086494230;
	Tue, 24 Nov 2009 10:14:54 -0800 (PST)
Received: from debian.bg45.phnet (ifw-public-dock-27-dhcp.ethz.ch
	[82.130.79.27])
	by mx.google.com with ESMTPS id 3sm10155849fge.20.2009.11.24.10.14.53
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 24 Nov 2009 10:14:53 -0800 (PST)
Message-ID: <4B0C229C.5070007@gmail.com>
Date: Tue, 24 Nov 2009 19:14:52 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: Colin D Bennett <colin@gibibit.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigBDD7346B614135F5D5AACA10"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Menu entry editor in gfxmenu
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
X-List-Received-Date: Tue, 24 Nov 2009 18:15:19 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigBDD7346B614135F5D5AACA10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, Colin. Your gfxmenu doesn't have any editor. Was it somehow lost?

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigBDD7346B614135F5D5AACA10
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksMIpwACgkQNak7dOguQgllnwD/W11QIl2YN7HSoBHJfBf7kWhl
WSLQKMQufNzi35ZZ7QkBALp3uaqjN9fNC+XDvczwogJXZaBgAIs880xhV1SsHUmH
=DFe3
-----END PGP SIGNATURE-----

--------------enigBDD7346B614135F5D5AACA10--


