Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VyyX9-00045i-57
	for mharc-grub-devel@gnu.org; Fri, 03 Jan 2014 01:47:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48584)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VyyWz-00045R-St
	for grub-devel@gnu.org; Fri, 03 Jan 2014 01:47:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VyyWr-0006na-Fm
	for grub-devel@gnu.org; Fri, 03 Jan 2014 01:46:53 -0500
Received: from mail-ee0-x229.google.com ([2a00:1450:4013:c00::229]:59300)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VyyWr-0006kj-8x
	for grub-devel@gnu.org; Fri, 03 Jan 2014 01:46:45 -0500
Received: by mail-ee0-f41.google.com with SMTP id t10so6633350eei.0
	for <grub-devel@gnu.org>; Thu, 02 Jan 2014 22:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=4u/yyuvmuV9o/H0dWOpE7338ND+mvnW6nUqw00JN7tM=;
	b=YdWGrlLAa/clOTXIpgW4uoK9Xs4BpPqNmICi3fM/JRA+8jZUd8okxNCKp8lT5T2UV+
	xBfu7bNwoY9UUJUxkaaIraaYs5j5vvGWSDpkhA+0e44ACStVMxsM58bJ9KvvPLyQdjAn
	DWnYgp9OeYo9eTLhXxpfoJ7GPcpAXqczHcMlbafJ4kmX3gIArrFGUBIA6Ph2WtmQagIC
	Y/uDmlYSRdftMUl2P35gOa9RMLrAlSDLCWgx440SJ0ePTzS0I73H4Tzc+mEwkS+Wxje7
	J8UHvCke3v7zzAjFSI/ibuSuDGIBJ6YtEsQ6EI1Rv7QRgA03LR1qBpOetmjAgLTq8WcA
	g5yA==
X-Received: by 10.15.26.200 with SMTP id n48mr19663725eeu.46.1388731601905;
	Thu, 02 Jan 2014 22:46:41 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id 1sm142325470eeg.4.2014.01.02.22.46.40
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 02 Jan 2014 22:46:40 -0800 (PST)
Message-ID: <52C65CCF.7070801@gmail.com>
Date: Fri, 03 Jan 2014 07:46:39 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add apple_set_os command
References: <1388419466-2023-1-git-send-email-andreas@heider.io>
	<CAKCeAn8755nOWScuBhhz4TdT0XPpDwBORnnOZjCnn7YyVoFJyQ@mail.gmail.com>
In-Reply-To: <CAKCeAn8755nOWScuBhhz4TdT0XPpDwBORnnOZjCnn7YyVoFJyQ@mail.gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="4rWFOkIUiOQNK0PnMrb3HTgt1fHDK3U8F"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::229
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
X-List-Received-Date: Fri, 03 Jan 2014 06:47:02 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--4rWFOkIUiOQNK0PnMrb3HTgt1fHDK3U8F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 31.12.2013 00:11, SevenBits wrote:
> On Monday, December 30, 2013, Andreas Heider wrote:
>=20
>     The EFI on current macbooks configures hardware differently dependi=
ng
>     on wether it is booting Mac OS X or a different os, for example
>     disabling the internal GPU completely on some models.
>=20
>     Mac OS X identifies itself using a custom EFI protocol.
>=20
>     This adds a command that fakes the os identification, making all
>     hardware accessible.
>=20
>=20
> Just a question: I do a lot of booting Linux on MacBooks, and I
> frequently suffer from this issue. How do we know that this code
> actually works?
Run on a mac with this code and without and compare results. The ship of
"works by sane design" has long since sailed away. For most
manufacturers it's somewhere in Moon orbit but for apple it has long
since left solar system.


--4rWFOkIUiOQNK0PnMrb3HTgt1fHDK3U8F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLGXM8ACgkQmBXlbbo5nOu51gEAqloUgO2uu+ImbsYTZJ27HYmy
pEEnF9f8ConPZP3QfAEA/2YZuUjxhSt12o9OpcfwifKL2/FiGgZ1mgUqiVEPJdlJ
=Mgz6
-----END PGP SIGNATURE-----

--4rWFOkIUiOQNK0PnMrb3HTgt1fHDK3U8F--

