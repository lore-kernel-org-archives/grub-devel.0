Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UYFBq-0006jJ-Qb
	for mharc-grub-devel@gnu.org; Fri, 03 May 2013 08:34:18 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51508)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UYFBo-0006ir-1E
	for grub-devel@gnu.org; Fri, 03 May 2013 08:34:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UYFBm-0006ib-LH
	for grub-devel@gnu.org; Fri, 03 May 2013 08:34:15 -0400
Received: from mail-ee0-f45.google.com ([74.125.83.45]:35888)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UYFBm-0006i8-ER
	for grub-devel@gnu.org; Fri, 03 May 2013 08:34:14 -0400
Received: by mail-ee0-f45.google.com with SMTP id l10so731742eei.18
	for <grub-devel@gnu.org>; Fri, 03 May 2013 05:34:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:cc
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=4dQ0KfUj7XJuyA3hfDks4XzfZapiaHrZKnY+RooMByw=;
	b=EpQOGdMWhIZEf/CGFR101UFrJcIyORtNwmNmtulsiOgTD4LdwMY2d0HbxWvPAMG1vN
	nYGDgMJUA5rKHgO4GJJ6uw3HoQ+X2rkKZnv8u3xImlipp56dAC55LfZgIPcglWWUin2g
	W8//R2TfCaOfVFyBkmRSr5oHLMDRufbHnhopdlc+TK2XA5g4gwCJ0Av+yFBZLxtSNZ6v
	0CQjCQgzr67XUoehlh34fHAH1mFEPasO7IH88sldYhuevDYKpNmSRIwGUqSY+ZF7A3Bh
	0NaDZYcWCjizTY/OlCzQ5j1u4eALg5EWI7Ij8Ihaf9L4jrz1Z89md+fA9dYBSgHeeE4V
	I3FA==
X-Received: by 10.15.36.2 with SMTP id h2mr31255803eev.2.1367584453508;
	Fri, 03 May 2013 05:34:13 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPSA id
	bk42sm15662534eeb.3.2013.05.03.05.34.12 for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 03 May 2013 05:34:12 -0700 (PDT)
Message-ID: <5183AEC3.50408@gmail.com>
Date: Fri, 03 May 2013 14:34:11 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: Leif Lindholm <leif.lindholm@linaro.org>
Subject: Re: ARM branch
References: <51684561.1040002@gmail.com>
	<20130501183258.GB28516@rocoto.smurfnet.nu>
In-Reply-To: <20130501183258.GB28516@rocoto.smurfnet.nu>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig19D33F3408770FA266E14C06"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.45
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 03 May 2013 12:34:17 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig19D33F3408770FA266E14C06
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01.05.2013 20:32, Leif Lindholm wrote:

> On Fri, Apr 12, 2013 at 07:33:21PM +0200, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
>> > Hello, all. I've uploaded Leif's and my ARM code to
>> > http://bzr.savannah.gnu.org/lh/grub/branches/arm/changes. Francesco'=
s
>> > code will be added as well once his papers are done. The only dirty =
part
>> > for Raspberry pi that I didn't upload is:
> I have attached a patch (against this branch) that contains build
> system fixes and changes to the assembly files in order to permit the=20
> same target-platform combination to build correctly on both ARMv6 and
> ARMv7, with no special options required.
>=20
> It does also revert the removal of uboot_get_real_bss_start, since
> this causes GRUB to fail even reaching "Welcome to GRUB!" on my
> Trimslice. It may not be the best solution, but it is in there for a
> reason.

Why was this revert necessary? The C code and asm code seem to mirror
each other


--------------enig19D33F3408770FA266E14C06
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlGDrsMACgkQNak7dOguQgn2egEApSmOedymvpyvoF1SJq54aK7b
mqKoG0klHEUS+l5RAP0BAJUoI2T9va+8AdfrL/i8fS2J3/bpe0Y97vVQVx9xeII8
=g5gV
-----END PGP SIGNATURE-----

--------------enig19D33F3408770FA266E14C06--

