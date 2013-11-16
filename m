Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VhfLj-0007On-Oz
	for mharc-grub-devel@gnu.org; Sat, 16 Nov 2013 07:51:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59039)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhfLZ-0007MU-HN
	for grub-devel@gnu.org; Sat, 16 Nov 2013 07:51:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhfLQ-000490-Pk
	for grub-devel@gnu.org; Sat, 16 Nov 2013 07:51:33 -0500
Received: from mail-ee0-x233.google.com ([2a00:1450:4013:c00::233]:36113)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhfLQ-00048w-Iv
	for grub-devel@gnu.org; Sat, 16 Nov 2013 07:51:24 -0500
Received: by mail-ee0-f51.google.com with SMTP id d41so868386eek.38
	for <grub-devel@gnu.org>; Sat, 16 Nov 2013 04:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=pnTc1agyXMSDVyuzID3+1UIdxtCvmcSlx36FS6H3CP8=;
	b=H1XRuyWsSJkT2IluF0Rfc1sVt9WRiIweZE9RPGYnNKn4qAKZqlbid1tCUoMPn55Z/+
	FMcAZfLXu3HQeinK0rn5mzwj4gwJO1m5UIZPHDQGYQrhvVR7p6N2z+ot7F1ILvCP80qe
	utp1ypzbvKqcbkowCwAhZpF7hRw6lkoweIoUF2I012BRz0S0VpfHApguJE1MgUTeDffe
	H/x/TL5eOVP+fhcr3izGlEy5wAMqdYqwiFh6UFdNMa0cr5HaW6l9U1+TJGI8ZlxufnuT
	m8BUiectnBVx6hDZSl0KTXU4mydPYiklehgnGybHmu+XyScgxYowIPVptJto4CyGQloS
	w8tQ==
X-Received: by 10.14.203.70 with SMTP id e46mr7649665eeo.33.1384606283709;
	Sat, 16 Nov 2013 04:51:23 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id 44sm16523502eek.5.2013.11.16.04.51.22
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 16 Nov 2013 04:51:22 -0800 (PST)
Message-ID: <52876A4A.3020003@gmail.com>
Date: Sat, 16 Nov 2013 13:51:22 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] document cmdpath environment variable
References: <1384579135-30778-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1384579135-30778-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2QIMLFHMHNTBJVRGRXMQJ"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::233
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
X-List-Received-Date: Sat, 16 Nov 2013 12:51:42 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2QIMLFHMHNTBJVRGRXMQJ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead.
On 16.11.2013 06:18, Andrey Borzenkov wrote:
> ---
>  docs/grub.texi | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>=20
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 0a9670f..de72d0c 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -2989,6 +2989,7 @@ These variables have special meaning to GRUB.
>  * biosnum::
>  * check_signatures::
>  * chosen::
> +* cmdpath::
>  * color_highlight::
>  * color_normal::
>  * debug::
> @@ -3058,6 +3059,16 @@ the titles of each of the submenus starting from=
 the top level followed by
>  the title of the menu entry itself, separated by @samp{>}.
> =20
> =20
> +@node cmdpath
> +@subsection cmdpath
> +
> +The location from which @file{core.img} was loaded as an absolute
> +directory name (@pxref{File name syntax}).  This is set by GRUB at
> +startup based on information returned by platform firmware.  Not every=

> +platform provides this information and some may return only device
> +without path name.
> +
> +
>  @node color_highlight
>  @subsection color_highlight
> =20
>=20



------enig2QIMLFHMHNTBJVRGRXMQJ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKHakoACgkQmBXlbbo5nOuxUQD/QVA7vitYOA81IXwZeMsKgMhi
YCBLsuYtgBuzSJI1pOcA/A9QSDKEuRj2v0b7Z6S4Xn44PjraYJUsgaroKl0ZIjg0
=D5oQ
-----END PGP SIGNATURE-----

------enig2QIMLFHMHNTBJVRGRXMQJ--

