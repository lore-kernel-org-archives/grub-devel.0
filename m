Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtIak-0003EK-Py
	for mharc-grub-devel@gnu.org; Wed, 18 Dec 2013 09:59:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52922)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtIaZ-00039q-RR
	for grub-devel@gnu.org; Wed, 18 Dec 2013 09:59:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtIaR-000447-25
	for grub-devel@gnu.org; Wed, 18 Dec 2013 09:59:07 -0500
Received: from mail-ea0-x235.google.com ([2a00:1450:4013:c01::235]:55916)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtIaQ-00043t-Rz
	for grub-devel@gnu.org; Wed, 18 Dec 2013 09:58:59 -0500
Received: by mail-ea0-f181.google.com with SMTP id m10so3581363eaj.26
	for <grub-devel@gnu.org>; Wed, 18 Dec 2013 06:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=68wVcRQglcZ/PJgwj8iCTlgDHR1N6p8gYedewGxdolQ=;
	b=AmMKQcwhAmNehVEcBBktfKAM/NLNbPU9oJYIF/AK0LQJqywae5C6FohkHRLTjXSpKq
	XY2Hgrr0bk+Ykp8Z+W2cE3h6/XRjWlzyWbEgN+UpstI/Wx7zcATEAi7DYvN7p3WIJLOu
	0FwXEgI+yq3V5jV2qfmlBBD1SQD5x8nTUwnGvunO94nRhhgF1qaQD+OhlqAje0CYSl7H
	pTLhcMp/wysopMS3bU8apvAHsIwDqxditcYEasYaZDi6gQXODt1OOYuXBLHF5tXNmOge
	VKWYq3jhXdGFBsekBRRZRuYsAsIusrUruUGMTrdP9+pjrgB9aYbRZKoVVI5sP6zONkYh
	so5g==
X-Received: by 10.14.207.194 with SMTP id n42mr29685108eeo.76.1387378737403;
	Wed, 18 Dec 2013 06:58:57 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id a51sm745283eeh.8.2013.12.18.06.58.54
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 18 Dec 2013 06:58:55 -0800 (PST)
Message-ID: <52B1B82D.9050501@gmail.com>
Date: Wed, 18 Dec 2013 15:58:53 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: Fabio Fantoni <fabio.fantoni@m2r.biz>
Subject: Re: [Xen-devel] pvgrub2 is merged
References: <527EA084.6000706@gmail.com>	<5295D867.9050306@m2r.biz>	<5295DCA0.2010805@gmail.com>	<529616EA.4000504@m2r.biz>	<529617B7.2020507@gmail.com>	<52961CD5.1040009@m2r.biz>
	<20131127213552.3120f5e5@opensuse.site>
	<52973FF8.7040502@m2r.biz> <52974D98.3090608@gmail.com>
	<5297508C.40607@m2r.biz> <52987A43.9070806@m2r.biz>
	<52987D7F.3050006@gmail.com> <52988F86.6050008@m2r.biz>
	<529DB2F1.4080509@m2r.biz> <529DB363.7080003@gmail.com>
	<529DBED9.80105@m2r.biz> <529DC07E.8000201@gmail.com>
	<529DE3FD.90002@m2r.biz> <529DF9D5.2060301@gmail.com>
	<529E03FB.90603@m2r.biz> <52A1B0CB.3000705@m2r.biz>
	<52A1B5E8.5090709@gmail.com> <52A1E2CD.9030002@m2r.biz>
	<52A1E56E.3070105@gmail.com> <52A1EBAB.5090006@m2r.biz>
	<52A2F341.9010606@gmail.com> <52A5961A.2010608@m2r.biz>
	<52B02B13.1000103@m2r.biz> <52B02F84.6070403@gmail.com>
	<52B04D6E.3070700@m2r.biz> <52B0527C.40104@gmail.com>
	<52B057BD.8070701@m2r.biz> <52B05AF1.1040508@gmail.com>
	<52B05B5C.1080901@m2r.biz> <52B06131.8040809@m2r.biz>
In-Reply-To: <52B06131.8040809@m2r.biz>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="Um9KouXUxl0Lmv7XOoGMjdxM0hwpKpq1m"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::235
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	xen-devel <xen-devel@lists.xensource.com>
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
X-List-Received-Date: Wed, 18 Dec 2013 14:59:16 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--Um9KouXUxl0Lmv7XOoGMjdxM0hwpKpq1m
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 17.12.2013 15:35, Fabio Fantoni wrote:
> Il 17/12/2013 15:10, Fabio Fantoni ha scritto:
>> Il 17/12/2013 15:08, Vladimir '=CF=86-coder/phcoder' Serbinenko ha scr=
itto:
>>>> Thanks.
>>>> Now there is another error, probably introduced by xenfb support:
>>>>
>>> doesn't look like related to xenfb. Is it 64-bit or PAE guest?
>>
>> 64 bit
>=20
> I did "git reset --hard" to commit "Remove grub_bios_interrupt on
> coreboot." and then I applied only
> "grub-core/lib/x86_64/xen/relocator.S: Fix hypercall ABI violation."
> commit.
> Now the Sid domU boot correctly, therefore the regression is caused by
> "xenfb" or "xen grants to v1" commit, should I find the exact commit
> that causes that problem or these informations are enough for you?

It's because of vfb. Apparently vfb framebuffer stays mapped as rw even
after vfb shutdown
phcoder@debian:15:52:40:~/grub2$ sudo xenstore-ls
/local/domain/54/device/vfb
0 =3D ""
 backend =3D "/local/domain/0/backend/vfb/54/0"
 backend-id =3D "0"
 state =3D "1"
phcoder@debian:15:52:51:~/grub2$ sudo xenstore-ls
/local/domain/0/backend/vfb/54/0
frontend =3D "/local/domain/54/device/vfb/0"
frontend-id =3D "54"
online =3D "1"
state =3D "2"
domain =3D "grub"
vnc =3D "1"
vnclisten =3D "127.0.0.1"
vncdisplay =3D "0"
vncunused =3D "1"
sdl =3D "0"
opengl =3D "0"
feature-resize =3D "1"
hotplug-status =3D "connected"

When I do "dry vfb": do everything except writing vfb state problem
disappears. So my question would be:
- how can I inspect how backend maps framebuffer pages?
- Why does it map as rw and not ro? It doesn't need to write to framebuff=
er?
- How do I force it to drop the mapping?



--Um9KouXUxl0Lmv7XOoGMjdxM0hwpKpq1m
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKxuC0ACgkQmBXlbbo5nOuOQQEArDMdrvDONfapk0UrYDyPpQuD
TQIyNFvKRED/qn75csAA/R1uobfyRhShHvJk1bJTR56kcF9Eq40pgvnXxlpEbV79
=EIBa
-----END PGP SIGNATURE-----

--Um9KouXUxl0Lmv7XOoGMjdxM0hwpKpq1m--

