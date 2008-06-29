Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KD1ug-0003O3-OK
	for mharc-grub-devel@gnu.org; Sun, 29 Jun 2008 14:46:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KD1ue-0003Mv-I0
	for grub-devel@gnu.org; Sun, 29 Jun 2008 14:46:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KD1uc-0003M8-SA
	for grub-devel@gnu.org; Sun, 29 Jun 2008 14:46:12 -0400
Received: from [199.232.76.173] (port=46207 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KD1uc-0003M1-Kp
	for grub-devel@gnu.org; Sun, 29 Jun 2008 14:46:10 -0400
Received: from ug-out-1314.google.com ([66.249.92.170]:30341)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KD1uc-0004zQ-47
	for grub-devel@gnu.org; Sun, 29 Jun 2008 14:46:10 -0400
Received: by ug-out-1314.google.com with SMTP id l31so168818ugc.48
	for <grub-devel@gnu.org>; Sun, 29 Jun 2008 11:46:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=2SYVgA7Qo7hv3B9PwXcfwcIpEDCpaXsRip09gyRWEpI=;
	b=n/Om3vWLKGK9SFLWNQmE5ryQzuZdB2zWN8JYOUDfKvYNN06t5tbAjzV3o1aVyPSLkQ
	6gj4SJBltHFXr3WvNGBGnXr0MUHOe3Yv+UHSzvABqixSwPdEIP5vxd+CNePWO5S3x4yY
	jLeC0FNDHMZpPoNVBh67LlP5ueqEwQKosS2v8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=dqOg1XAudHKqx71Axw29XeR5sfnjLuX6Mv3917dqM9pidsluE05If3R/UUNzZFmaxJ
	0946CLTSXvmpw0ppr0UzqAOJmdQohkAWS0wAacOe8/vwt3ASVdaDFZuWp7BFX3xA+otX
	j/mdNU9KNuMXuW7KmA8dR8uMwo3QokzK4GoSI=
Received: by 10.67.115.18 with SMTP id s18mr3333883ugm.52.1214765168035;
	Sun, 29 Jun 2008 11:46:08 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id 30sm373821ugf.63.2008.06.29.11.46.06
	(version=SSLv3 cipher=RC4-MD5); Sun, 29 Jun 2008 11:46:07 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <889404A5CBB14C15B464EDBB1AE338A8@fz>
References: <889404A5CBB14C15B464EDBB1AE338A8@fz>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-g6OuHrULNGwkTGEi2NHq"
Date: Sun, 29 Jun 2008 20:46:18 +0200
Message-Id: <1214765178.6942.2.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Sun, 29 Jun 2008 18:46:12 -0000


--=-g6OuHrULNGwkTGEi2NHq
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El dom, 29-06-2008 a las 20:11 +0200, Felix Zielcke escribi=C3=B3:
> Hello,
>=20
> I reported this already on Debian as #488235
>=20
> grub-probe -t fs shows ext2 for a filesystem created with e2fsprogs 1.41W=
IP=20
> from Debian experimental
> with extent and flex_bg
> I didn't get grub-probe working with the loopback device even though I ad=
ded=20
> it to device.map it still complained.
> The attached image is a 10 mb ext4 made with mkfs.ext4 without any specia=
l=20
> options just the extent and flex_bg features enabled by mke2fs.conf
> If I make that on a 100 MB Disk in VMware grub-probe -t fs shows ext2 so =
I=20
> think it shouldn't be different on that 10 MB file=20

ext4 on-disk format is very similar to ext2, but backwards compatibility
is broken by the extents option (and iIrc, a modification in the inode
format?). Thus, we need to patch our ext2/3 drivers so that they reject
mounting a filesystem with the "extents" feature bit set, as a temporary
solution. Then, we can develop an ext4 driver that understands the new
format.

--=-g6OuHrULNGwkTGEi2NHq
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASGfYeqSl+Fbdeo72AQKtWQ/9Ful/arhvBXm1cE7gwdzGgMKtWEJfkLqQ
MtYMs/LFLTMTckQBZiu1jcbXzgQ4j9G621emXHYn5rvdqAFqJ9KZDEZIJsae3gaW
mQyyPBtFy03UOKN1gdujYVILjpQAvWg/OqtLxLD04KfWPGwcqbDvifmKxXhhWuT/
DZ1i6xqoB8RcQ+0qsmNFQkQnVcgGfpYeLYQ6vqBP/Yq6841JFKEFzOdCDEjMNyVH
PDTb4d8uYiRhfBs2OVz2QAjp2K5278Lk1Wy+JOQ7GkupOzDkWIy9js7SxMW2tAjT
26vvxXIJewMme8c/KEumliBK6JTzMywbzhYzfXx8bpmEw8ZLxq3EsvaLMRTKjap/
8x43BtFFwuC+oj0osSe5WWOrCia2tTSBV0zJFpiAo9MZXY1XQRpjmy/K4o1reM2z
HPWA8/SPtthwh6+sB6qamVfeEMq7P9/SrTQGARUU1Ikmw5KO3Pb9RJefrYihl1LG
b76GV7Ycpn1+do2pWoOw4XuLpIKJy/WiJt4G9OlxVTMfPJrFUjiRSy4N1dyqyU2m
PXOcV9TrgndNeM8E42PK1WEMWEOGcpuG16BkIkEhYZisp3bSwFRCM1/60TZ+S7dC
spKcDl+NQzEFGyBpdzDufl5n7x0DjVHdsa1MnZJ0S3bJMvd/VXVgrSm9b6croDlv
H4CTi7HtNwU=
=GBBC
-----END PGP SIGNATURE-----

--=-g6OuHrULNGwkTGEi2NHq--



