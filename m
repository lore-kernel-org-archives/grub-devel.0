Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Uan88-0005WG-MV
	for mharc-grub-devel@gnu.org; Fri, 10 May 2013 09:13:00 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56681)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Uan85-0005Tf-Su
	for grub-devel@gnu.org; Fri, 10 May 2013 09:12:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Uan83-0002Zf-PJ
	for grub-devel@gnu.org; Fri, 10 May 2013 09:12:57 -0400
Received: from mail-la0-x22c.google.com ([2a00:1450:4010:c03::22c]:47058)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Uan83-0002ZA-IP
	for grub-devel@gnu.org; Fri, 10 May 2013 09:12:55 -0400
Received: by mail-la0-f44.google.com with SMTP id ed20so3971612lab.17
	for <grub-devel@gnu.org>; Fri, 10 May 2013 06:12:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:in-reply-to:references
	:x-mailer:mime-version:content-type;
	bh=VO7TxQBxXMDT2JDR/cokhWiPqJJFyfhAAlhVEbK/fd4=;
	b=xgJzYjNXGeOTPmdeg6AMcSOHOGbcZ+sdCGxSDj/c61kU9q7MzTca9MYU/0zV0NBuYH
	8nk9Cny3ZBOXvG7t/hugApn30z/eX+44DpElMMZWyvOYroGBdb0KgMOIw52JpIuL4phr
	TqcdNgCd/f3fct488+TnluiiotfOPcYgpnr+SckJ7umvgZClBo8qwAZIVE8qE/OsBB6H
	pLb6b09N1PohoHmN2K24q+HsM38XG/USCZR229OEnjEwIYUbpR5XDco3f+zbJwbU64fO
	TFkrdXySE74YgaYJjKnaZCr81WMI3RoNI9P2/tE7LT2SilwGiIqzTGJdlmC/FpiKp4I9
	4Kiw==
X-Received: by 10.112.163.167 with SMTP id yj7mr3052579lbb.107.1368191574641; 
	Fri, 10 May 2013 06:12:54 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPSA id jr19sm919901lab.0.2013.05.10.06.12.54
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Fri, 10 May 2013 06:12:54 -0700 (PDT)
Date: Fri, 10 May 2013 17:12:50 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: Loading OS/X 10.7 by grub x86_64-efi fails
Message-ID: <20130510171250.1f7c17e6@opensuse.site>
In-Reply-To: <518CE5A2.3060500@gmail.com>
References: <20130509223205.2ce91646@opensuse.site>
	<518CE5A2.3060500@gmail.com>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/RNG+lUbDdEyV/wClSTfxScD";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22c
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
X-List-Received-Date: Fri, 10 May 2013 13:12:59 -0000

--Sig_/RNG+lUbDdEyV/wClSTfxScD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Fri, 10 May 2013 14:18:42 +0200
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 09.05.2013 20:32, Andrey Borzenkov wrote:
>=20
> > I have MacBook (Pro?) 3.1 with OS/X 10.7. I installed as second OS
> > openSUSE 12.3 using EFI CD boot (worked just fine) and x86_64-efi
> > grub2. I had to manually bless grub on EFI partition to actually boot
> > it. os-prober also found installed OS/X and added to boot menu.
> >=20
> > The problem is, both 32 and 64 menu options crash during boot. Is it
> > supposed to work in the first place? If yes, which diagnostic I can
> > collect to debug it further?
>=20
> I suppose that the bootargs structure may have changed. I'll look into
> it, thank you for reporting.
>=20

BTW I succeeded to boot OS X by
chainloading /usr/standalone/i386/boot.efi. This needed current trunk
with multiarch format support (on stock 2.00 I simply got unknown error
back).

--Sig_/RNG+lUbDdEyV/wClSTfxScD
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlGM8lUACgkQR6LMutpd94zjQQCfRo0/t5tXejWT5kAkD5h4c6qw
rH8AoLfyYi4aISUE8T/OGyzNOKTwFBUJ
=TYeq
-----END PGP SIGNATURE-----

--Sig_/RNG+lUbDdEyV/wClSTfxScD--

