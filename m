Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X9LLa-00086W-BN
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2014 17:42:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60547)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X9LLY-000869-7l
	for grub-devel@gnu.org; Mon, 21 Jul 2014 17:42:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X9LLX-00057O-Gg
	for grub-devel@gnu.org; Mon, 21 Jul 2014 17:42:12 -0400
Received: from mail-wi0-x22d.google.com ([2a00:1450:400c:c05::22d]:64765)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X9LLX-00055R-AW
	for grub-devel@gnu.org; Mon, 21 Jul 2014 17:42:11 -0400
Received: by mail-wi0-f173.google.com with SMTP id f8so4921611wiw.12
	for <grub-devel@gnu.org>; Mon, 21 Jul 2014 14:42:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=3XmBgevmy+FT+1qe8+almfJOQSsgRDUB4ubFPa31QEU=;
	b=zjDmvqv3btfYmiHKznBItXaKusl1FFefUcokghicZQ5lGpuJT4vbiRtJlpzG7Q4WGh
	VWWq3PFeXDeCPWfZ6RrerFN2nKad4cZ864TpAuUfYNMfgunBT6b/4GqKmKurRQtVix6h
	A3zwBJuc7lADGzKnBx+ZfVEkYBBgDkIk8C+VNmd5amSfhvDAUfGKJrEVIe+zezrdTB8v
	sAc5b/LzE6UiqJBj4XEaM3c/VfNqIURmNTXN2181aFLFCrNMtmUR5wXTWKU/6aiFUcXu
	mt3wFToTi5e8kg4mw6nrHcty6icm+/XH+wz9imUs3kk4O9Pp0wXsVYBAI4SXZqIbtICc
	EtTg==
X-Received: by 10.180.212.113 with SMTP id nj17mr8315731wic.46.1405978930284; 
	Mon, 21 Jul 2014 14:42:10 -0700 (PDT)
Received: from ?IPv6:2a02:1205:34e1:3c90:21d:9fff:fe65:281c?
	([2a02:1205:34e1:3c90:21d:9fff:fe65:281c])
	by mx.google.com with ESMTPSA id
	mv3sm46194211wic.21.2014.07.21.14.42.08 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 21 Jul 2014 14:42:09 -0700 (PDT)
Message-ID: <53CD892F.1080003@gmail.com>
Date: Mon, 21 Jul 2014 23:42:07 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 0/4] Support for XFS v5 superblock
References: <1405351291-24767-1-git-send-email-jack@suse.cz>
	<20140721173121.GA13396@quack.suse.cz>
In-Reply-To: <20140721173121.GA13396@quack.suse.cz>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="jUieWO6qFLPO5ewFJqIhKj1bEtoRK1k1E"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22d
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
X-List-Received-Date: Mon, 21 Jul 2014 21:42:13 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--jUieWO6qFLPO5ewFJqIhKj1bEtoRK1k1E
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 21.07.2014 19:31, Jan Kara wrote:
> On Mon 14-07-14 17:21:27, Jan Kara wrote:
>>
>>   Hello,
>>
>>   XFS has recently added some on disk format changes which break booti=
ng
>> from XFS partition using grub (grub is unable to read the filesystem).=

>> This patch set implements support for the new XFS on disk format.
>   Ping? Anyone cares about the patches?
>=20
I'll go over the patches this weekend.
> 								Honza
>=20



--jUieWO6qFLPO5ewFJqIhKj1bEtoRK1k1E
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlPNiS8ACgkQmBXlbbo5nOuFPAD9GoRDU0HR5OwL1ukTSYJ1xjEg
XTDWXkQw/pYotldYRS0BAIwPj42FSgvsu+wKIL0HXu/ZNmyEqQabH28I+UFzvgbl
=FvGm
-----END PGP SIGNATURE-----

--jUieWO6qFLPO5ewFJqIhKj1bEtoRK1k1E--

