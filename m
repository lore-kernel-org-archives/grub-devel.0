Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8xnB-0007Nd-FS
	for mharc-grub-devel@gnu.org; Wed, 18 Jun 2008 09:33:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8xn8-0007NG-TN
	for grub-devel@gnu.org; Wed, 18 Jun 2008 09:33:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8xn7-0007MM-5s
	for grub-devel@gnu.org; Wed, 18 Jun 2008 09:33:38 -0400
Received: from [199.232.76.173] (port=48952 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8xn7-0007MJ-01
	for grub-devel@gnu.org; Wed, 18 Jun 2008 09:33:37 -0400
Received: from an-out-0708.google.com ([209.85.132.242]:60629)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1K8xn6-0006gw-U3
	for grub-devel@gnu.org; Wed, 18 Jun 2008 09:33:37 -0400
Received: by an-out-0708.google.com with SMTP id c38so50062ana.84
	for <grub-devel@gnu.org>; Wed, 18 Jun 2008 06:33:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=gMWjtOYHw4R1VT1wi/uurXcCql8Oq0SMWhDvMZzJ/t0=;
	b=xl/ZTxVTboweJ3Hb9CzmM6SsLOmXtmMfK0d6El2kG8/ilSq80N7/oOUhVtcwtUbhRu
	OlQsBu7AoqpFItWUyxRxqCHqEkju8LOmaWbJCkl8iHmBVaBzLAF7XDx0hQblqd4dh3h2
	Z57dh8RInZAESycLKjz7oPlEjJnW3sB3i/6IM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=xukGDBz8WsofOcmyXS1yioM87DSHqYcZOyZHL/nukGxPwGpmc6K7Ll8PKxBBN2eixC
	/R1eLQCIMpMzVs4PQ++loIRD58yN4sUIyL2V2ZXvKaScznZOktj8MEKAVj8IwjrAizsP
	tGmwJC/u2VlJYuyGiZchbo2ZAz7Ya9O1C+w9Y=
Received: by 10.100.213.4 with SMTP id l4mr1041140ang.53.1213796015461;
	Wed, 18 Jun 2008 06:33:35 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id c39sm5527187anc.29.2008.06.18.06.33.33
	(version=SSLv3 cipher=RC4-MD5); Wed, 18 Jun 2008 06:33:34 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806180612j672d2d63oc90fccb84da4b9c1@mail.gmail.com>
References: <20080615174819.GA3506@thorin> <1213670869.6330.12.camel@localhost>
	<ca0f59980806162006ocace82cw47f264945d56bc22@mail.gmail.com>
	<1213713543.6330.24.camel@localhost>
	<ca0f59980806170752i1a809977qf0053f112ec4e780@mail.gmail.com>
	<1213723385.6330.35.camel@localhost>
	<ca0f59980806171035j60abc0cesd5be7f44a765542f@mail.gmail.com>
	<1213758847.6330.59.camel@localhost> <1213760967.2940.8.camel@rd>
	<1213789226.7112.29.camel@localhost>
	<ca0f59980806180612j672d2d63oc90fccb84da4b9c1@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-krVP8RIKTEjVv9dhTLDp"
Date: Wed, 18 Jun 2008 15:33:33 +0200
Message-Id: <1213796013.7112.34.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Wed, 18 Jun 2008 13:33:39 -0000


--=-krVP8RIKTEjVv9dhTLDp
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El mi=C3=A9, 18-06-2008 a las 21:12 +0800, Bean escribi=C3=B3:
> If you rerun the test using the above modules, you will notice that
> besides lzma, others are close to the upper limit.
Test rerun:
Modules cat'ed together: kernel.img biosdisk pc ext2 fshelp lvm raid
Uncompressed file size: 49644 bytes
grub-mkimage file size: 32032 bytes

CL     LZO-%sav    GZIP-%sav   BZIP2-%sav    LZMA-%sav
 1   34710-14.2   28556-29.4   26685-34.0   25208-37.7
 2   34642-14.3   28214-30.2   26685-34.0   25207-37.7
 3   34642-14.3   27998-30.8   26685-34.0   24314-39.9
 4   34642-14.3   27538-31.9   26685-34.0   24314-39.9
 5   34642-14.3   27230-32.7   26685-34.0   24322-39.9
 6   34642-14.3   27102-33.0   26685-34.0   24322-39.9
 7   29572-26.9   27099-33.0   26685-34.0   24322-39.9
 8   29407-27.3   27016-33.2   26685-34.0   24333-39.8
 9   29400-27.3   26998-33.2   26685-34.0   24333-39.8

Sorry, I'm running late and I have an exam today so I can't elaborate,
but you can see that gzip still saves 2.5Kib from LZO

--=-krVP8RIKTEjVv9dhTLDp
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASFkOraSl+Fbdeo72AQISIxAAuHG/OdgtEpnYra6Ty2/pnFAiA2BIMGZY
K1zBWZ6ZWqxGNFgcz1yQ0gJ75XUKsZp5FwkA68O2qyjRd6ZwK5+h6wVHZRSYkVKj
g1yQ0BGGiglJEKlOruj4SN5QOs8lh7zvC82olY1FaDx4fUN4U7LBxiYCWBWquM+k
y2mXl6B+2PzNoTByDqWh5n4N1akdyH6/im9Cw7IflZwpNn36N3Dq2AXSdqrr8UUQ
dk+i19WZEuxuzJAqhSn3RhykooumbfOdaaIQB8gd/WEGvkV1M/xG7+Z3IFbugj6y
fJLDIatS+lR1lnE2MnauUsu6pmntR2ppKPKKWKEPveQxmQY1s67Sd6nk8aFYi8sH
M9CoQBk/ZyYQeeNWE2cr0GlOFppuiIOaUpCAoESRz+iL5+E1nRMbA5kOqaMybqTy
0gACxU8bDCH3guOSRdwUPL1+Nx3lTo0wyYtlvnSVVMPOGYhgaq8dGPZGtn7AFSX5
4hwLhcE2e77r5vw+xJuUScKy6xcUrqItDienQGM6Hpz2eDM+WKEglnMJ2CMbzgvW
0VRHXnn+fu1i5HS7PG1PX8I5y595TbzqRzjdCuW5xFaW3j4x1uHOdxcTYnRxYT4X
u7bFewbUs2lYGrUBjqdG8Ra+etCawfZmXdacSHWrwyj9QI6T484Z7jX6P4Vvhva1
Duc/clyilQ4=
=2sBq
-----END PGP SIGNATURE-----

--=-krVP8RIKTEjVv9dhTLDp--



