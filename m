Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O1ljQ-0000zA-Gq
	for mharc-grub-devel@gnu.org; Tue, 13 Apr 2010 15:25:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O1ljO-0000yw-W2
	for grub-devel@gnu.org; Tue, 13 Apr 2010 15:25:07 -0400
Received: from [140.186.70.92] (port=58190 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O1ljM-0000yj-JH
	for grub-devel@gnu.org; Tue, 13 Apr 2010 15:25:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O1ljK-0006rc-NY
	for grub-devel@gnu.org; Tue, 13 Apr 2010 15:25:04 -0400
Received: from mail-bw0-f223.google.com ([209.85.218.223]:64303)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O1ljK-0006rF-F3
	for grub-devel@gnu.org; Tue, 13 Apr 2010 15:25:02 -0400
Received: by bwz23 with SMTP id 23so4032947bwz.26
	for <grub-devel@gnu.org>; Tue, 13 Apr 2010 12:25:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=3JOeO+v/v30ob+lGzpmKJpLMHm+1581d/lR0wX0KRJM=;
	b=jYoWJpZSyQldywOw0AJlubCVaA/DvVNhlmt864inY9WCOg833BiON1aiELZqyYAX4d
	vw6oVaC8q3xDDspPjQ+EdbnQYUq5KOYwk8dNpxTQskn4bTqMPdpkXGuAe5d0bN+ExmkK
	y43S04Rf87BCNtpYE9nZnQUm1aX/y2644hpMk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=ip89EhSQkRlomsRmMaBsXYUHz1YB4ZFPS5YItr9CduxvysrfImfoetTmPd8qdGQ29V
	4sCi3YRuxUCuoO2PFMueTW8qG6L4NXffZiHNxZBwMfe/bfTl2+THsxmSF1HKQ11DZFfB
	AhFqeCzLfqDDW9y8LZUlJ/ZXhaHZeQmk/kyRY=
Received: by 10.204.33.131 with SMTP id h3mr1721690bkd.53.1271186700798;
	Tue, 13 Apr 2010 12:25:00 -0700 (PDT)
Received: from debian.bg45.phnet (gprs59.swisscom-mobile.ch [193.247.250.59])
	by mx.google.com with ESMTPS id 13sm2580493bwz.15.2010.04.13.12.24.58
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 13 Apr 2010 12:24:59 -0700 (PDT)
Message-ID: <4BC4C4FA.2050005@gmail.com>
Date: Tue, 13 Apr 2010 21:24:42 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BC4C189.6020409@t-online.de>
In-Reply-To: <4BC4C189.6020409@t-online.de>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig0A49AA781F9355F515758BE4"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: NEED_REGISTER_FRAME_INFO can be replaced by -static-libgcc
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
X-List-Received-Date: Tue, 13 Apr 2010 19:25:07 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig0A49AA781F9355F515758BE4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Christian Franke wrote:
> Hi,
>
> a note regarding this fix:
>

>
> The *_frame_info symbols are set undefined to force linkage of the
> libgcc_s shared library or dll.
>
> This can be prevented by TARGET_LDFLAGS=3D-static-libgcc. To build from=

> grub-1.98 tarball on Cygwin, run configure with this argument.
>
> May also be necessary on other build platforms when -shared-libgcc is
> the default. It may be possible simply set -static-libgcc
> unconditionally.
>
We already supply -lgcc --static-libgcc. Do you know why it still had
issues?
And I also doubt usefullness of pulling these functions since reference
to them is purely dummy: no relocation uses it so it will only increase
code size. Another concern is the behviour of these functions in grub
environment if they ever get called.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig0A49AA781F9355F515758BE4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvExQYACgkQNak7dOguQglDzQEAggJelYsuaoAhVGLXtYi1TH3I
ZWb3sAcbZfbwILRKpSoA/2Mcjuf+3xGeFTFAga9dkG1rgBe7SiT19GXquMMAFO/Y
=nQ7Y
-----END PGP SIGNATURE-----

--------------enig0A49AA781F9355F515758BE4--


