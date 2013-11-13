Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vgf80-0002qb-CG
	for mharc-grub-devel@gnu.org; Wed, 13 Nov 2013 13:25:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53454)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vgf7u-0002h6-Kb
	for grub-devel@gnu.org; Wed, 13 Nov 2013 13:25:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vgf7q-0003BR-CX
	for grub-devel@gnu.org; Wed, 13 Nov 2013 13:25:18 -0500
Received: from mail-wi0-x229.google.com ([2a00:1450:400c:c05::229]:39874)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vgf7p-0003An-Rr
	for grub-devel@gnu.org; Wed, 13 Nov 2013 13:25:14 -0500
Received: by mail-wi0-f169.google.com with SMTP id hi5so396717wib.2
	for <grub-devel@gnu.org>; Wed, 13 Nov 2013 10:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=rQ8/qEoSI5QZCgW+7qmybfJdqQqYcmNlzkYYvlaiovA=;
	b=LBuKaRp+4pukwMujep9uqmaxtGUKjq+oNplLl2b3Z8l1cJeUytjVvRCb7oGIJovrVr
	ZOsQaT8SC7Km8N58f5kVsLspGprRMmn8XWYjc12ff0+IdXhJS3ZLudcs/ePKNqsM301G
	ZVnz4o8K+ARyboW0BJGwEakZp7vxbLFP7lxTpjI10fcLXFLwjwP2H+p57wCxgYxJAXoc
	/Isv1xp8J658I2cr4YFRa4lS7GLlx4v5VFQaABi74emWVZ4Hxp1DwOTz/bFkKIfmn5pm
	bds3+GJYL98s7KsTSBmEmyfkCwoJyCzLHIZlG0nNJU8okzvwr8VBOznag0UFeF+0kq/q
	kkfg==
X-Received: by 10.180.104.129 with SMTP id ge1mr21594749wib.6.1384367113038;
	Wed, 13 Nov 2013 10:25:13 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	ll10sm58071868wic.9.2013.11.13.10.25.11 for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 13 Nov 2013 10:25:12 -0800 (PST)
Message-ID: <5283C406.7010708@gmail.com>
Date: Wed, 13 Nov 2013 19:25:10 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: Ian Campbell <Ian.Campbell@citrix.com>
Subject: Re: [Xen-devel] pvgrub2 is merged
References: <527EA084.6000706@gmail.com>
	<1384360619.29080.0.camel@kazak.uk.xensource.com>
In-Reply-To: <1384360619.29080.0.camel@kazak.uk.xensource.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2DLENPRBGQVLQXGGASTGV"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::229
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
X-List-Received-Date: Wed, 13 Nov 2013 18:25:23 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2DLENPRBGQVLQXGGASTGV
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 13.11.2013 17:36, Ian Campbell wrote:
> On Sat, 2013-11-09 at 21:52 +0100, Vladimir '=CF=86-coder/phcoder' Serb=
inenko
> wrote:
>> Hello, all. pvgrub2 has just became part of upstream grub as ports i38=
6-xen and x86_64-xen.
>> http://git.savannah.gnu.org/cgit/grub.git
>=20
> I was just talking to some folks here and we thought this might make an=

> interesting topic for a talk at fosdem e.g. in the virt and iaas room.
> http://lists.xen.org/archives/html/xen-devel/2013-10/msg01824.html
> http://www.xenproject.org/about/events/viewevent/74-fosdem-2014-virtual=
ization-and-iaas-devroom.html
>=20
> I guess you have some interesting war stories from doing a pv port and
> all the kexec/launching stuff?
>=20
Yes, I can give a talk. Even though it's not clear to me what yet what
the contents will be. Does giving a talk gives right to stay at student
campus there? (it's the case for some conferences but not all)
> Ian.
>=20
>=20
>=20
>=20



------enig2DLENPRBGQVLQXGGASTGV
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKDxAYACgkQmBXlbbo5nOvmQgD/chgOF0I430cpIAYpXRWAE9E+
AJRR6JFpglYrLUVlNMkBAKcjZ9QsRVt/8qOXCXr8fuDUDKcnyongOB3TH1uPs6vN
=vUCZ
-----END PGP SIGNATURE-----

------enig2DLENPRBGQVLQXGGASTGV--

