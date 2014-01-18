Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W4bDj-0001zc-H1
	for mharc-grub-devel@gnu.org; Sat, 18 Jan 2014 14:06:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49387)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4bDb-0001yR-AT
	for grub-devel@gnu.org; Sat, 18 Jan 2014 14:06:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4bDT-00014i-9C
	for grub-devel@gnu.org; Sat, 18 Jan 2014 14:06:07 -0500
Received: from mail-ea0-f169.google.com ([209.85.215.169]:54774)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4bDT-00013E-2W
	for grub-devel@gnu.org; Sat, 18 Jan 2014 14:05:59 -0500
Received: by mail-ea0-f169.google.com with SMTP id l9so2029758eaj.0
	for <grub-devel@gnu.org>; Sat, 18 Jan 2014 11:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=h4vmDOh0NQdZWrcdZjGuM9F79NYiLWJgeNynZRGll8w=;
	b=pG7bU+4a2qFWdAcQMxZYVF9XNDbSlczPK3mWWXfKZXevYt6V9P+c+mzb7eNdiiATQ/
	FtvdNZPe0rJN2ULksF/a2Cr5a2aP43NFbtF0sXJpLa+bFKfPOnksmBAdIgVJGs9J8ocN
	k4SYOmMOGiq7EoO8wbV2DjEbe6yV1VJkAWSyXhrNptxHKkzyEKjlmh1N5dyxUnZdNGEO
	X1CiLlh19qDxhPhJ4Ow804OWosj2+GmEM6/XReHzBpQ8uN/HBQMlJvZAmnzr1ErI2pgc
	py9fklcsNc3XmhIumsgCCdsiQWyNuHhmotp+bO1kdFzzDNSLIl+jJDz+UvBTNEHtSgAh
	G7vA==
X-Received: by 10.14.202.8 with SMTP id c8mr791189eeo.88.1390071923194;
	Sat, 18 Jan 2014 11:05:23 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id 46sm21146985ees.4.2014.01.18.11.05.22
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 18 Jan 2014 11:05:22 -0800 (PST)
Message-ID: <52DAD071.9090509@gmail.com>
Date: Sat, 18 Jan 2014 20:05:21 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] use MODULE_FILES for genemuinit* instead of MOD_FILES
References: <1390062422-18563-1-git-send-email-arvidjaar@gmail.com>	<52DAB20A.106@gmail.com>
	<20140118211202.20f09930@opensuse.site>	<52DAC323.60709@gmail.com>
	<20140118223619.32177b84@opensuse.site>
In-Reply-To: <20140118223619.32177b84@opensuse.site>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="OjEjq8XCNIGmB0MkITXa95aTGCFPn2u9v"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.169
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
X-List-Received-Date: Sat, 18 Jan 2014 19:06:14 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--OjEjq8XCNIGmB0MkITXa95aTGCFPn2u9v
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.01.2014 19:36, Andrey Borzenkov wrote:
>  grub_emu_init.c: grub_emu_init.h genemuinit.sh $(MOD_FILES)
Forgot to update this one?
Otherwise go ahead.


--OjEjq8XCNIGmB0MkITXa95aTGCFPn2u9v
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLa0HEACgkQmBXlbbo5nOtJ7wD+M0t5E3UdSrEinSB9ZJwCIBBE
MPXTqvxgdGYzYQomtncA+wY5gjig51iAC4WF9kcJnriDb2ywk10KpfHhPqQgiS2b
=Fx9+
-----END PGP SIGNATURE-----

--OjEjq8XCNIGmB0MkITXa95aTGCFPn2u9v--

