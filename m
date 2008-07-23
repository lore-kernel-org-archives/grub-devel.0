Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KLUJW-0004zM-FW
	for mharc-grub-devel@gnu.org; Tue, 22 Jul 2008 22:42:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KLUJV-0004zH-BE
	for grub-devel@gnu.org; Tue, 22 Jul 2008 22:42:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KLUJT-0004yT-ED
	for grub-devel@gnu.org; Tue, 22 Jul 2008 22:42:48 -0400
Received: from [199.232.76.173] (port=49470 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KLUJT-0004yH-8h
	for grub-devel@gnu.org; Tue, 22 Jul 2008 22:42:47 -0400
Received: from nf-out-0910.google.com ([64.233.182.190]:28748)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KLUJS-0001fp-QE
	for grub-devel@gnu.org; Tue, 22 Jul 2008 22:42:47 -0400
Received: by nf-out-0910.google.com with SMTP id c7so6664192nfi.26
	for <grub-devel@gnu.org>; Tue, 22 Jul 2008 19:42:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=I9kbzq/UYEhw0mcKWkqvlc4kSplImpnfF1UCAPSrb6s=;
	b=OkdHIuWn+Cv9Oft+cpfJjteScmdKAPfbYcxb161nOGiCXTLDG+Hs1Mc+Knlb1pSn/U
	dBkweVC0H4WgCSYAz4AIma3hVNIWFkYwZyAl2sNpvbxUP8kxLNClL9fJIM9pZ8M11isp
	OLx86Yfv/92AtAYS0YQD1Et2dTD+Ueo+VUjWU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=nEp6RVfXjLH9y5RsI5IuUbhmJG2KAMohXVARA9Zj22MgBi/fRFhsxXg7RQeRKZyPpL
	UIPNYvgitd/Mqs6Bz4RATPCIBI7Jc7dGVPL3u6aTCwwvagg+M1+FKpBza6y0yYg6r/up
	wpY/bKXANW8OM6GmzTrN6Rjsnuz7o0J3tQ7KQ=
Received: by 10.210.114.15 with SMTP id m15mr5328786ebc.82.1216780965099;
	Tue, 22 Jul 2008 19:42:45 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id z40sm10467274ikz.7.2008.07.22.19.42.43
	(version=SSLv3 cipher=RC4-MD5); Tue, 22 Jul 2008 19:42:44 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807221905j5b7d9e2blec3b0bc473420667@mail.gmail.com>
References: <20080722084347.53863920@gibibit.com>
	<1216752511.5029.4.camel@dv> <20080722120632.7aa611ce@gibibit.com>
	<ca0f59980807221905j5b7d9e2blec3b0bc473420667@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-boQj/wT2pMFADSCkiXya"
Date: Wed, 23 Jul 2008 04:43:13 +0200
Message-Id: <1216780993.3033.20.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] File readahead buffering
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
X-List-Received-Date: Wed, 23 Jul 2008 02:42:49 -0000


--=-boQj/wT2pMFADSCkiXya
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El mi=C3=A9, 23-07-2008 a las 10:05 +0800, Bean escribi=C3=B3:
> On Wed, Jul 23, 2008 at 3:06 AM, Colin D Bennett <colin@gibibit.com> wrot=
e:
> > On Tue, 22 Jul 2008 14:48:31 -0400
> > Pavel Roskin <proski@gnu.org> wrote:
> > However, I have not been able to load any
> > PNG images that I have tried to use. Something about the chunk type not
> > being supported.
> >
>=20
> Hi,
>=20
> Please upload the png file that cause problem.
>=20
> Also note that png use DEFLATE compression. I write a decoder in png,
> which may be a little slow. Perhaps I can import the decoder from
> zlib, if copyright allows.
Does the GRUB decoder distinguish between critical and ancillary chunks?
A decoder finding a critical chunk that it does not understand should
abort, but finding an unknown ancillary chunk is not an error - maybe
his file has an ancillary chunk like zTXt and the GRUB png reader is
rejecting it as having unknown chunks. I didn't even take a look at the
decoder code so I could be dead wrong, but I think it's a possibility
worth investigating...


--=-boQj/wT2pMFADSCkiXya
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASIaawKSl+Fbdeo72AQLcgw//bshprQBwL0+UJ1RZ4pGgrb9IDhZsjLvE
HsPRtk+UW8pvdppDdDvzI6yUnZpxZGDItIEy0oRm4RQQmwf76dzfjuTi65Q3rIT+
1tgNtw6mMn+/KgP1bqNkzqMYQhkyC6gae1g+5es/ieJ2HpS0w62Zh98RspoFrWHc
bRp8il9vb9ic1ORpTO2o2Ry8an8eb5MFpPMvBEI9HNWQphkURNv1eXIE6GSR8/7Z
xulHF70LkSSE3Ji9ccbXCjvJfj+F561y2868UIY1Nr2hvvp6U/OdlDFs668QP2E1
3s3TnV86oqG7Clj6+X70SvCoCiN64F/kIJ4PuMtp2HXYTcGQahMLdLgxSkHEeXNA
ncXuCLTeDUxSJWaA9ldaVH4Y0dgnuA/Yr22keq0zo3jTd+7gWu/k6RfMEW7Dxkkw
rgJWqgHJbyx3mv8SGqQsrtF+znhtKTmGj3iTmP35z6o+fkfFff9y4uoSIgsi4+M0
BO/+jGBWd0XccssR7z1F/GUGwETp+EgPgKp2TOh9GfT1m2Pqk4nH504ZU9GRvjyv
8MZSL5zGl4+DSXLeh6Xm4gPhSAljWITQA8JCplUVrOsxYpte04Q6PES10yS4IAqR
JMpjaXbnYnTLFugQEfdje9M0yyiFfr5eo/KTVZM6Ku1wVgzBC7MYv2CIwGMCljlD
0zdDdEoP/Xs=
=Lrwt
-----END PGP SIGNATURE-----

--=-boQj/wT2pMFADSCkiXya--



