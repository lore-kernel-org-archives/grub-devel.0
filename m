Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKz6a-0001ph-Mx
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2008 13:23:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKz6Y-0001mL-Dt
	for grub-devel@gnu.org; Mon, 21 Jul 2008 13:23:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKz6W-0001i3-Ib
	for grub-devel@gnu.org; Mon, 21 Jul 2008 13:23:21 -0400
Received: from [199.232.76.173] (port=48185 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKz6V-0001hp-Vs
	for grub-devel@gnu.org; Mon, 21 Jul 2008 13:23:20 -0400
Received: from ug-out-1314.google.com ([66.249.92.171]:2333)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KKz6V-0007Jg-Fv
	for grub-devel@gnu.org; Mon, 21 Jul 2008 13:23:19 -0400
Received: by ug-out-1314.google.com with SMTP id l31so306236ugc.48
	for <grub-devel@gnu.org>; Mon, 21 Jul 2008 10:23:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=fsCnLqPaCUXiFjyckrle/oGrBiyJhT2q5Frcgos9A5c=;
	b=FgNeqS+pEUnj4Wkz8Ey3y4ssU2WsHe8PjynGjbTh7D077MsyjhVCL+jmFYRq5yziN+
	PEOq9dRrN4Mjzy7o5XXCkDuF+4kUEsVsFEUST8k/Nu4BikVLt0LDNBVN/OeoB1A1wDzF
	CD1p4/P8E9EC8OrVEyCTJJGYgP58sU6OFmYHs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=cpYZ8Cn7QTP4Q5VW6LFaRzrh4DOPWwR9JsSy0BuK6by0QIc9lUGDRqZliPqQQ+ItW2
	0jAZiUS0Xp4FWd5miDsFzcb5fHNei84mc6uz0EaP0u9ckfPIt6O/FBWkALaZfK/TcFUh
	E9ajfDopHvwcL2cyGqJuVbIuI7a1InByyF4I4=
Received: by 10.67.118.2 with SMTP id v2mr1785258ugm.30.1216660998534;
	Mon, 21 Jul 2008 10:23:18 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id u6sm8143876uge.8.2008.07.21.10.23.16
	(version=SSLv3 cipher=RC4-MD5); Mon, 21 Jul 2008 10:23:17 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1216659806.3460.61.camel@dv>
References: <4883A568.10709@t-online.de>
	<ca0f59980807210002v479176bcm363e11aa52454f56@mail.gmail.com>
	<ca0f59980807210025y21fa51dbjcadddb6a1d48fc29@mail.gmail.com>
	<1KKshv-1kdy2C0@fwd33.aul.t-online.de>
	<1216638178.8334.153.camel@localhost>  <1216655461.3460.28.camel@dv>
	<1216659036.3033.10.camel@localhost>  <1216659806.3460.61.camel@dv>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-k4DCg7pFsuhYcjNNNpOr"
Date: Mon, 21 Jul 2008 19:23:30 +0200
Message-Id: <1216661010.3033.14.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Kernel fixes for Cygwin
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 21 Jul 2008 17:23:22 -0000


--=-k4DCg7pFsuhYcjNNNpOr
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El lun, 21-07-2008 a las 13:03 -0400, Pavel Roskin escribi=C3=B3:
> On Mon, 2008-07-21 at 18:50 +0200, Javier Mart=C3=ADn wrote:
>=20
> > Of course, another way to go could be to allow the bootloader part of
> > GRUB to be built in PE format: it would "just" be a matter of writing
> > the PE counterparts to kern/elf.c and abstracting kern/dl.c "a
> > bit" (i.e. a lot of work). The downside to this, apart from the
> > unspecified work required, is that Windows-built i386-pc-pe modules are
> > no longer compatible with Linux-built i386-pc-elf. Not a showstopper,
> > but might require a sober thinking. As I have a lot of free time right
> > now, I'll try to think whether it's possible or not.
>=20
> I think it's important to have a consistent format for modules.
I thought that two hours ago, but now I find no advantage other than the
sharing of modules between similar computers.

--=-k4DCg7pFsuhYcjNNNpOr
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASITGEqSl+Fbdeo72AQLG8Q//eJLmFDa3dknXFEqy7ZVyDdeDeLE+sKw+
EzKZuGwLXtuwA3JPe2cOssHH1QEca6JQle5vmegXLMdxVOuxk5TfyaPELr73sCEp
MNIN+n6e/e3svtZOqDuDIq61DLyb8nEf2dAoZYlhS+jCt2//nJYX8idgfCkSs9G1
0LuxBNPNOYwpT8ZS4239YOxfGoc1R5Q2xsJ++4IsZhgiB4ShqOX2YX1+dn8XO8nh
5i0LxjjYkIoP5fews35pfmzquN3xuUkmsKoRlLDYhaINcvGrlGCu7nNWMGzFN445
3G8EFCBWVGvKJkZ6mUqY/yZNIq79WOwjWHAxfV6sIy8Tq0xdiVRR4zt5WTayaSII
SSNfec2Agc0wB99sA7CJsgKc4sZiNwTHzfy9lj+phcM3QrV0evHF04g52iB12a9e
HEzg/UxFMUQIe3sbkj0BDffahOjLeGz3wmWn4HB/HJwh+h3qVrGnjcKnXOqiqHGt
zd/RdZ/swR/9bz4oeydJdTQbsAmCSOvJet/qCc2WTzL5u4btU/2c7MTVA79Gf76b
l/Vxm74UvzrR1AKAIZ2zpZd0jpYNaKcs2HoOfSE2CG6l7fKIYpyRukniD+mLkNCg
h6UTReiZFN5DzPYRBHz5TN27/zc3YoQomSiG5p6mj6/DgpHNKHOSspJYTmuUlmZ3
uPHP3ffZTo4=
=i+q4
-----END PGP SIGNATURE-----

--=-k4DCg7pFsuhYcjNNNpOr--



