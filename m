Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vfq2J-0006oh-Eb
	for mharc-grub-devel@gnu.org; Mon, 11 Nov 2013 06:52:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40898)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vfq2C-0006nL-1x
	for grub-devel@gnu.org; Mon, 11 Nov 2013 06:52:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vfq27-0005xR-3O
	for grub-devel@gnu.org; Mon, 11 Nov 2013 06:51:59 -0500
Received: from mail-ee0-x22a.google.com ([2a00:1450:4013:c00::22a]:52499)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vfq26-0005w8-SA
	for grub-devel@gnu.org; Mon, 11 Nov 2013 06:51:55 -0500
Received: by mail-ee0-f42.google.com with SMTP id e52so1053956eek.15
	for <grub-devel@gnu.org>; Mon, 11 Nov 2013 03:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=Puksd0lNjxyl4KB+bIoAW0EqXrrgp92H3y+6VdngE+I=;
	b=JOF2y8Yoq7RF3L9m5A9yW4aRaU9/Zc0vLXYxMRJ/hx0E2X18schubzkSZeRx13+Trj
	Ir39FiRuGDLnhwC9xgaqIN70Lgvu+0rvIefOqqd27JjDJVYedqpzQ/JyxOMwIstpaFHf
	YVqodYs1Q62Ein1tVAR1Wj+ggmEmAa7w4U5FJXGqsrPznCZuGC5R8CCqCSoPe9AHZ+bC
	be1NcDzTPJfne1Qu74GEd2uuYinJOufIoc1BhsicNVayneMQ5LqpoZHIjHvE1SpGhG4f
	d++C3Sw66bpJKLcanvaIOLtXivaCmxfJ2xOOAnGbgQ0Jr61Q5c/HLE5zLWtxR+JHjmHs
	+Row==
X-Received: by 10.14.115.133 with SMTP id e5mr34881226eeh.27.1384170713764;
	Mon, 11 Nov 2013 03:51:53 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	v45sm61819500eef.11.2013.11.11.03.51.52 for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 11 Nov 2013 03:51:52 -0800 (PST)
Message-ID: <5280C4D5.6000306@gmail.com>
Date: Mon, 11 Nov 2013 12:51:49 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: Andrey Borzenkov <arvidjaar@gmail.com>
Subject: Re: pvgrub2 is merged
References: <527EA084.6000706@gmail.com>
	<20131110084753.540b0107@opensuse.site>
In-Reply-To: <20131110084753.540b0107@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2RGCLXEOMVKWWJOKCLDGJ"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22a
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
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
X-List-Received-Date: Mon, 11 Nov 2013 11:52:05 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2RGCLXEOMVKWWJOKCLDGJ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10.11.2013 05:47, Andrey Borzenkov wrote:
> =D0=92 Sat, 09 Nov 2013 21:52:20 +0100
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> Hello, all. pvgrub2 has just became part of upstream grub as ports i38=
6-xen and x86_64-xen.
>> http://git.savannah.gnu.org/cgit/grub.git
>>
>> Documentation on its usage is missing for now but in short:
>> ARCH=3Dx86_64
>> ./autogen.sh
>> ./configure --target=3D$ARCH --with-platform=3Dxen
>> make
>> mkdir -p boot/grub/
>> cat > boot/grub/grub.cfg <<EOF
>> search -s root -f /boot/grub/grub.cfg
>> configfile /boot/grub/grub.cfg
>> EOF
>> ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -o grub.xen -O $AR=
CH-xen -d grub-core/ boot/grub/grub.cfg
>>
>=20
> Do I understand it correctly that to use grub.xen it is enough to add
>=20
> kernel =3D "/path/to/grub.xen"
>=20
> to guest configuration?
>=20
Yes


------enig2RGCLXEOMVKWWJOKCLDGJ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKAxNYACgkQmBXlbbo5nOtM4wEAp6hlQXf7ZRj+ycuklsi3LMBc
5IkVEVQqlW7QW8PyWR4A/ihyHsAlGtLnp+hb04h7DTADAEN+HnCIZB7jvi53qLVp
=QXrx
-----END PGP SIGNATURE-----

------enig2RGCLXEOMVKWWJOKCLDGJ--

