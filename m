Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SS67k-0004kA-A0
	for mharc-grub-devel@gnu.org; Wed, 09 May 2012 08:36:08 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56567)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SS67c-0004jt-0D
	for grub-devel@gnu.org; Wed, 09 May 2012 08:36:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SS67T-0000dO-A6
	for grub-devel@gnu.org; Wed, 09 May 2012 08:35:59 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:55704)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SS67S-0000d1-TE
	for grub-devel@gnu.org; Wed, 09 May 2012 08:35:51 -0400
Received: by wgbds1 with SMTP id ds1so153357wgb.30
	for <grub-devel@gnu.org>; Wed, 09 May 2012 05:35:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=EN56CQM+i8bV2AFBOPBdc4rVDSsnpkpjSwSP5tHLqGk=;
	b=UnQARpBe7qNCXlPEe/Z1pvxfMK/M2Y5w+ytE1aaQUxBOG1w20NU2k4c1MCrOAIkrWy
	HIt7nlpUUkUjM1PWsKuUUecmI2eiFcYvpxfgwk3GTUYrl2cQY3kPuNFeOL8HX78aPAew
	3SWF91sAMcMrWJUYZSghIMae7GT6wWAxH5kPve/ZuQdjxW/Hcn+/CxiCJ1KiUmvop9lB
	CsoBwQd/BsbQ4WnZRjwdnV+sBrEx5WW0FauHLvHwsTBgZjTi3AS9uvRXqG0OjeBUR+tb
	E62GW+/RdOJJaFmLVeCMwFhWdGCZ9znFJr3TRXVtH1lcr0m+X1Y11N5Ohr5n9z9g1l3U
	/1kg==
Received: by 10.180.100.2 with SMTP id eu2mr18377wib.1.1336566947486;
	Wed, 09 May 2012 05:35:47 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-hg-r-164.ethz.ch.
	[195.176.113.164])
	by mx.google.com with ESMTPS id r2sm9232935wif.7.2012.05.09.05.35.46
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 09 May 2012 05:35:47 -0700 (PDT)
Message-ID: <4FAA64A1.8050005@gmail.com>
Date: Wed, 09 May 2012 14:35:45 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: uefi pxe boot with latest grub2
References: <SNT115-W399B9E9557938F5FCCB4BEE5110@phx.gbl>
	<SNT115-W338456B150A25D934ADA8DE5110@phx.gbl>
In-Reply-To: <SNT115-W338456B150A25D934ADA8DE5110@phx.gbl>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3A442296B5CF07D9B82BA873"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Wed, 09 May 2012 12:36:07 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3A442296B5CF07D9B82BA873
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.05.2012 14:20, lokesh c wrote:
>  kern/disk.c:230: Opening `tftp,172.23.25.142'...
>  disk/efi/efidisk.c:463: opening tftp
>  kern/disk.c:312: Opening `tftp,172.23.25.142' failed.
>  kern/disk.c:326: Closing `tftp'.
>
>
>  I didn't see efinet code getting invoked. Would u tell me whats missin=
g?
>
Up to here it's all correct. At first GRUB tries normal disks before
trying network. I recommend checking that no module is missing. net
opening and efinet have no dprintf so unless you're extrasensorial, I
don't know how you were going to "see" those calls.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig3A442296B5CF07D9B82BA873
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+qZKEACgkQNak7dOguQgls9wEAh4hTd+sHZyV39pJWoXqBW1E8
GkiMP1QMsQ/D1t71IqsBAIRhN9zn1H9RDKTBVqNTEPfVTO/MPtTDyXfCG2E/EEJx
=nprJ
-----END PGP SIGNATURE-----

--------------enig3A442296B5CF07D9B82BA873--

