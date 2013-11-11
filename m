Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vfq4s-0007od-FZ
	for mharc-grub-devel@gnu.org; Mon, 11 Nov 2013 06:54:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41291)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vfq4m-0007oT-Bl
	for grub-devel@gnu.org; Mon, 11 Nov 2013 06:54:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vfq4h-0006dU-Dm
	for grub-devel@gnu.org; Mon, 11 Nov 2013 06:54:40 -0500
Received: from mail-ea0-x232.google.com ([2a00:1450:4013:c01::232]:65013)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vfq4h-0006dD-65
	for grub-devel@gnu.org; Mon, 11 Nov 2013 06:54:35 -0500
Received: by mail-ea0-f178.google.com with SMTP id a10so2154875eae.37
	for <grub-devel@gnu.org>; Mon, 11 Nov 2013 03:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=guLys0KCcLjZqph+O1OJBa1SkV1OsSWOwiCACV4HSX4=;
	b=VR/XbQmFU1Ku3UnPD9VdGdiLCkkgqPlc2s6wvkDwyjki72zC79wQcBgo6/QrijWnap
	AdmZJCdGaRUugH3lvij83cLTd3RSo6GscSindomPgky1G2o9MnEz6ZqVC7uOlJNPnx+U
	g3EM1o86yItExDCNhLxzO7wyCKmJ7OC/6AwLNI0ohr/2kN/xxdxa3RsDtlkHD+cIzbKV
	906Ldx7OPw5qgRWXMT+Fl4vesbt13ISFyanx1ikNGHLze7JuSSHtdfDHqW8J+4KT/ZWY
	+1PvwbKlDl95EC3zVGd81H5gwVxBg9hX63cADKl240SmAO4+IkDoAXMvXMFIPSeXiSIa
	olpw==
X-Received: by 10.15.64.1 with SMTP id n1mr35115408eex.15.1384170874284;
	Mon, 11 Nov 2013 03:54:34 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id s3sm61888540eeo.3.2013.11.11.03.54.32
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 11 Nov 2013 03:54:33 -0800 (PST)
Message-ID: <5280C576.1010201@gmail.com>
Date: Mon, 11 Nov 2013 12:54:30 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: Ian Campbell <Ian.Campbell@citrix.com>
Subject: Re: [Xen-devel] pvgrub2 is merged
References: <527EA084.6000706@gmail.com>
	<1384164632.3189.177.camel@kazak.uk.xensource.com>
In-Reply-To: <1384164632.3189.177.camel@kazak.uk.xensource.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2RFOKPMUAVTXEAJQKFDVK"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::232
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Mon, 11 Nov 2013 11:54:45 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2RFOKPMUAVTXEAJQKFDVK
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11.11.2013 11:10, Ian Campbell wrote:
> On Sat, 2013-11-09 at 21:52 +0100, Vladimir '=CF=86-coder/phcoder' Serb=
inenko
> wrote:
>> Hello, all. pvgrub2 has just became part of upstream grub as ports i38=
6-xen and x86_64-xen.
>=20
> This is super cool, thanks!
>=20
You're welcome
>> http://git.savannah.gnu.org/cgit/grub.git
>>
>> Documentation on its usage is missing for now but in short:
>> ARCH=3Dx86_64
>> ./autogen.sh
>> ./configure --target=3D$ARCH --with-platform=3Dxen
>=20
> Does this enable Xen statically for the resulting binaries or is it a
> dynamic/boot time selection between Xen and native?
>=20
The result binaries are xen only. Dynamic selection makes very little
sense for bootloader.
> Also, does this require any code from Xen (libxc, minios etc) at build
> time or is it completely standalone?
>=20
It needs xen headers (/ur/include/xen). On debian those are in libxen-dev=
el
> (I'm asking because I'm thinking "how to enable this in distro
> packaging"...)
>=20
> Ian.
>=20
>=20



------enig2RFOKPMUAVTXEAJQKFDVK
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKAxXYACgkQmBXlbbo5nOsFtgD8D4048AuFxdWyAnHsseJ/bWIy
XnhVAFW1cXZn1WOt4WIBAI+6kLY9enhdK3FQ9u3w1Ya+qbwVoh5gitjog9inX1mb
=V3hc
-----END PGP SIGNATURE-----

------enig2RFOKPMUAVTXEAJQKFDVK--

