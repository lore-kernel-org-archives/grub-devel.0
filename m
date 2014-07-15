Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X75Ip-0006Pw-PP
	for mharc-grub-devel@gnu.org; Tue, 15 Jul 2014 12:10:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35245)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1X75Ii-0006Ox-Kl
	for grub-devel@gnu.org; Tue, 15 Jul 2014 12:10:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1X75Id-0001ld-Uz
	for grub-devel@gnu.org; Tue, 15 Jul 2014 12:09:56 -0400
Received: from mail-qg0-x22a.google.com ([2607:f8b0:400d:c04::22a]:59167)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1X75Id-0001lC-Qs
	for grub-devel@gnu.org; Tue, 15 Jul 2014 12:09:51 -0400
Received: by mail-qg0-f42.google.com with SMTP id j5so893679qga.15
	for <grub-devel@gnu.org>; Tue, 15 Jul 2014 09:09:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:content-type:message-id:mime-version:subject:date:references
	:to:in-reply-to;
	bh=0HCrsGjAdeB6+VkeZ3/w/qItmRr9Wii7NBX3KQpqZ+E=;
	b=0xz+W2FopbLVX1TzqP+5tDzp7gDxtt5IvCyr60NJjNjZCnxhT28BKiipG/+GcM9ZKX
	6B2O1cQSPWJkW2wFWlDjumx9P63gsmHZoyzoIqyeRGH0xXyJinN4JLufKfORFo6p3BpP
	H7yQyL5dPgJz1ke72zPl7qoi1lsUgqj56Q5LQXSq2gqURRPeScc1SeH38kmU6nmfQv3a
	+BweNlLU4k9Pwdy97+UKSk4hpM0o4vmDPrgz3nV/6o+9VjVwntO983cM8iC/hMFS2V8h
	/PjWN2rNFISZQKTCfSCGMa6HNApd3rY2kNOV1naVs0k8AU3UHm4jS+srQFx0KnGaXwEf
	SClg==
X-Received: by 10.140.80.19 with SMTP id b19mr34891077qgd.102.1405440591169;
	Tue, 15 Jul 2014 09:09:51 -0700 (PDT)
Received: from [10.0.1.198] (c-50-133-204-88.hsd1.ma.comcast.net.
	[50.133.204.88])
	by mx.google.com with ESMTPSA id a44sm14649182qgf.9.2014.07.15.09.09.50
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 15 Jul 2014 09:09:50 -0700 (PDT)
From: SevenBits <sevenbitstech@gmail.com>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_A77F0123-2FC6-455E-8956-7AFA0D1EBEF1";
	protocol="application/pgp-signature"; micalg=pgp-sha512
Message-Id: <0FBE6414-0A4E-499C-88C4-3D8F2A3DA78A@gmail.com>
Mime-Version: 1.0 (Mac OS X Mail 7.3 \(1878.6\))
Subject: Re: Most recent GRUB repository?
Date: Tue, 15 Jul 2014 12:09:48 -0400
References: <1405436246.3390.648.camel@brockhall.cs.dixie.edu>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <1405436246.3390.648.camel@brockhall.cs.dixie.edu>
X-Mailer: Apple Mail (2.1878.6)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::22a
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
X-List-Received-Date: Tue, 15 Jul 2014 16:10:01 -0000


--Apple-Mail=_A77F0123-2FC6-455E-8956-7AFA0D1EBEF1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252

On Jul 15, 2014, at 10:57 AM, Curtis Larsen <larsen@dixie.edu> wrote:

> Is there a more current set of source code (for development) than
> git://git.savannah.gnu.org/grub.git?  If so, is it possible to get
> read-only access to it?

AFAIK, that is the latest. Experimental features are stored in their own =
branches rather than master, and are merged when complete.

=97 SevenBits

>=20
> Thanks,
>=20
> Curtis
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_A77F0123-2FC6-455E-8956-7AFA0D1EBEF1
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename=signature.asc
Content-Type: application/pgp-signature;
	name=signature.asc
Content-Description: Message signed with OpenPGP using GPGMail

-----BEGIN PGP SIGNATURE-----
Version: GnuPG/MacGPG2 v2.0.20 (Darwin)
Comment: GPGTools - http://gpgtools.org

iQEcBAEBCgAGBQJTxVJNAAoJEFbRvtGxmFPESeQIAIINkTD8AmZCnWHq5yKnje6d
5gdPxW8AZmpGegsQ8SgIHfTl8MUsRf5wEBNV/2NIYkZFEskLxhQwAQS+FlmnltVK
edNnvBsz513Y+JSFEcCJXf+BXcZVov/h6eovFuWKua5A0cqUQMcMRYmGuTU2aEC/
+tBcbDGNiyH4T674vorIy/GmVEgIXqZ1uIGgWPlQRrpZGPk1hBsDcXl7WmuuytZd
2vG07F+Rs3cbAJ6KW6GRcFGSwfpwU0bUr0pkXz51xikhsbTPjwgk+DtGBH7PReog
qi2L5jkqWA2cFcF/7PB+J/7aweDl6MoXJ2FWx5OldToqedEViWTGj3GIeSzBcmE=
=oTXw
-----END PGP SIGNATURE-----

--Apple-Mail=_A77F0123-2FC6-455E-8956-7AFA0D1EBEF1--

