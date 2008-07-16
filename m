Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJ8E5-0001EF-IP
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2008 10:43:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJ8E3-0001DY-SY
	for grub-devel@gnu.org; Wed, 16 Jul 2008 10:43:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJ8E1-0001CQ-Su
	for grub-devel@gnu.org; Wed, 16 Jul 2008 10:43:27 -0400
Received: from [199.232.76.173] (port=45303 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJ8E1-0001CI-M0
	for grub-devel@gnu.org; Wed, 16 Jul 2008 10:43:25 -0400
Received: from yx-out-1718.google.com ([74.125.44.157]:5651)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KJ8E1-0002Bw-81
	for grub-devel@gnu.org; Wed, 16 Jul 2008 10:43:25 -0400
Received: by yx-out-1718.google.com with SMTP id 34so1618761yxf.66
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 07:43:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=HtWFy4TDJkm/EuhCtXQqgISvZS6MagyEmP3KZ+AyCBo=;
	b=J7lflke0O0yzirEv8GwnykKcz89MrF42JyhKgzkHA+kNXD9DH9ymCByq2qTFHFw+TN
	fh9vpq8k9XtaHAwDqIUTl36b7z2FDaj6wQSP1PMlJ0Kv03qFxdlrrZyWzkl8c7Y81OA3
	fv6s5cl5WOm0UFfghhtXS1glQP1zIO+LFz+aQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=AmR7iHbI0nflxF/hiwiOzpcAdGRGgk7WIEmS8C0EgJz9i4zABSN0zA2GvgAq2FgZu7
	pUS/zziQhCWjuznW50JmirilPbPdHWVCnSAYHmUeZuwlMG/MXXVMALZqC/Gd4MiMzl8y
	9Y6Nw82+5fA9OPVk94/v4VzyiJaxBk7yAf32s=
Received: by 10.140.157.4 with SMTP id f4mr151543rve.118.1216219402412;
	Wed, 16 Jul 2008 07:43:22 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id h11sm8813879wxd.1.2008.07.16.07.43.20
	(version=SSLv3 cipher=RC4-MD5); Wed, 16 Jul 2008 07:43:21 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <94a0ccbc0807160707k36c5f908q147a474e25fe8d5b@mail.gmail.com>
References: <94a0ccbc0807160707k36c5f908q147a474e25fe8d5b@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-BsOEZ/5TmvMgMl5fyKx8"
Date: Wed, 16 Jul 2008 16:43:28 +0200
Message-Id: <1216219408.13612.7.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: GRUB2 cannot mount correct NTFS-partition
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
X-List-Received-Date: Wed, 16 Jul 2008 14:43:28 -0000


--=-BsOEZ/5TmvMgMl5fyKx8
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El mi=C3=A9, 16-07-2008 a las 14:07 +0000, Oleg Strikov escribi=C3=B3:
> MFT_SIZE =3D 1968 (too big!) =3D cluster_per_mft (246) * spc (8)
Was that written by GRUB? I could not find that string, nor parts of it,
in the source code. WRT your problem, the closest match I could find is
in fs/ntfs.c, around line 819:

if ((data->mft_size > MAX_MFT) || (data->idx_size > MAX_IDX))
    goto fail;

Where MAX_MFT is (1024 >> BLK_SHR) =3D (1024 >> 9) =3D 2 (???)

--=-BsOEZ/5TmvMgMl5fyKx8
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASH4JEKSl+Fbdeo72AQLp3w/9EqEaYdXswwC6M4ggrKt5y4VQLHtRMCw9
rwmKyXFioXWZaYKqIrh3AsQvRIZqe443NVm2BVVTezTpeEN5V4c38yj3Im+UmwLx
MPATndLm+tvlpNPp/7JXilpZvc4YrA0d0EoTTiSawXtOhbzbQHUyWpK1CNAFEc4P
w2LcnVOvpqnGaylbdVVsz6veRz7G8779z4ZwmgkrzHjeA3TtbdWjLb+Ia2z3/Zt1
VKWIZIrkRCXy9FMUzgmo7l+a+5cnwU2dMT4h0OLRJLmtw5/cmMoyv9y7NuVTlz9k
liY2DNv/Niatf0AFJIs2Yj6l/Gbx4+rR5uJh2QMzD5H0kIwihWxMEWcze95Bc0BU
fALeGhfWvbT03+RSjeQAkx1s2nut3XSOoTmbIqI/i9/vkJtwpAizkVGa72lTxTEK
WgF2rVwKQX4Ehor1agacpzg/XSb1NO7vAxY1po/Pe2lZkUxISMlk9kYgBrPWYiqz
wgjDCoCl6R2Xu9pH77RFxz5lMw1xiMzxNmgQ66zPKl5+5+EZDG6LnhlPQAMDwr2P
fLVxsfMySVjK6ByKaTboAq8IuUkCPHLrZEpIpTz+rhdwdoNeQGVGzZsOGoE7xssZ
lOHPKbsg70m7GDBKUf82l+JhleqcKhk0CFbsjk+NG7g4yLpC6LGzlV56uUVEZ2xc
LJzyHMTF7rw=
=iG/8
-----END PGP SIGNATURE-----

--=-BsOEZ/5TmvMgMl5fyKx8--



