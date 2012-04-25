Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMz2V-0002iN-Jr
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2012 06:01:35 -0400
Received: from eggs.gnu.org ([208.118.235.92]:47302)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMz2N-0002fy-AA
	for grub-devel@gnu.org; Wed, 25 Apr 2012 06:01:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMz2K-00030n-LE
	for grub-devel@gnu.org; Wed, 25 Apr 2012 06:01:26 -0400
Received: from mail-wg0-f41.google.com ([74.125.82.41]:33350)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMz2K-000303-A6
	for grub-devel@gnu.org; Wed, 25 Apr 2012 06:01:24 -0400
Received: by wgbds1 with SMTP id ds1so4156645wgb.0
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 03:01:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	bh=xQxOaStaYG28qap7UN7pRNRbBdPeoFx8enCGjiQnR9I=;
	b=AUnScb8D6pPfIUeBXwhMHBGtZUAsWen43Mo1G2DTw3GKPujSzwQRd2UFx4LmSXmraD
	tPBJk9FHaKfKBVoHYmj3gBBgr7rdS0puWdyv5f6TL+8ahU5YJntdqKYq6chWXLEEnPxF
	QQ/ZC9P+9BSolS2lw6v2Ri1nX8bmaiyNe9YV0FJhM0RtoOuS8GxImJ60QcYjakEme/0L
	hKVBlnNUyZAb2Sn8jbQbCaDggMMaxHFd2j0lUm8b9q6UiAFAYa8v27kYEiyCzcIWXtgV
	0R2h6ZADDH3XF2gVNuqj/nAchdpk94p6eQb9HXnkF2iX/1VxjG6vybEgZWQRUV+J4zhP
	Xq1Q==
Received: by 10.180.107.101 with SMTP id hb5mr5104950wib.7.1335348082174;
	Wed, 25 Apr 2012 03:01:22 -0700 (PDT)
Received: from debian.x201.phnet (57-233.197-178.cust.bluewin.ch.
	[178.197.233.57])
	by mx.google.com with ESMTPS id gg2sm57026479wib.7.2012.04.25.03.01.20
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 25 Apr 2012 03:01:21 -0700 (PDT)
Message-ID: <4F97CB69.8050402@gmail.com>
Date: Wed, 25 Apr 2012 12:01:13 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: NTFS and non-standard sector and cluster size
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig5E8572FDD2AA48CA60C09A14"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.41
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
X-List-Received-Date: Wed, 25 Apr 2012 10:01:33 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5E8572FDD2AA48CA60C09A14
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

After a small fix for 256B sectors I've run the tests. Results are at
the end of this mail. First number is sector size, the second one is
cluster size. Failure with UUID for 256byte sectors is due to blkid bug.
The case 256/256 was excluded from tests as neither ntfs-3g nor windows
recognise such filesystem, so it's pointless to support it.


FILESYS            NDEV DIR  NDIR IDIR LDIR TIME LTIM SDIR LABL UUID
FSTM SYM  LSYM SSYM FILE NFIL LFIL SFIL IFIL CFIL
ntfs_512_512          1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_1024_1024        1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_2048_2048        1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_4096_4096        1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_512_512     1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_1024_1024   1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_2048_2048   1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_4096_4096   1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_256_512          1 OK   OK   OK   OK   OK   OK   OK   OK   FAIL
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_512_1024         1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_1024_2048        1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_2048_4096        1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_4096_8192        1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_256_512     1 OK   OK   OK   OK   OK   OK   OK   OK   FAIL
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_512_1024    1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_1024_2048   1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_2048_4096   1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_4096_8192   1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_256_1024         1 OK   OK   OK   OK   OK   OK   OK   OK   FAIL
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_512_2048         1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_1024_4096        1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_2048_8192        1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_4096_16384       1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_256_1024    1 OK   OK   OK   OK   OK   OK   OK   OK   FAIL
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_512_2048    1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_1024_4096   1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_2048_8192   1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_4096_16384  1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_256_2048         1 OK   OK   OK   OK   OK   OK   OK   OK   FAIL
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_512_4096         1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_1024_8192        1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_2048_16384       1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_4096_32768       1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_256_2048    1 OK   OK   OK   OK   OK   OK   OK   OK   FAIL
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_512_4096    1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_1024_8192   1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_2048_16384  1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_4096_32768  1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_256_4096         1 OK   OK   OK   OK   OK   OK   OK   OK   FAIL
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_512_8192         1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_1024_16384       1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_2048_32768       1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_4096_65536       1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_256_4096    1 OK   OK   OK   OK   OK   OK   OK   OK   FAIL
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_512_8192    1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_1024_16384  1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_2048_32768  1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_4096_65536  1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_256_8192         1 OK   OK   OK   OK   OK   OK   OK   OK   FAIL
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_512_16384        1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_1024_32768       1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_2048_65536       1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_256_8192    1 OK   OK   OK   OK   OK   OK   OK   OK   FAIL
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_512_16384   1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_1024_32768  1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_2048_65536  1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_256_16384        1 OK   OK   OK   OK   OK   OK   OK   OK   FAIL
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_512_32768        1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_1024_65536       1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_256_16384   1 OK   OK   OK   OK   OK   OK   OK   OK   FAIL
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_512_32768   1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_1024_65536  1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_256_32768        1 OK   OK   OK   OK   OK   OK   OK   OK   FAIL
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_512_65536        1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_256_32768   1 OK   OK   OK   OK   OK   OK   OK   OK   FAIL
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20
ntfs_comp_512_65536   1 OK   OK   OK   OK   OK   OK   OK   OK   OK =20
N/A  N/A  N/A  N/A  OK   OK   OK   OK   OK   OK =20

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig5E8572FDD2AA48CA60C09A14
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+Xy2kACgkQNak7dOguQgnxswEAlSQsx8qC6jxCjsjPKe2o8KZ7
bB0YQgp4lR792IOosdEA/jYwEVOzfTxjW/VoNT7W3PZAWU+7YDT6mueHT+VGVyOd
=nHze
-----END PGP SIGNATURE-----

--------------enig5E8572FDD2AA48CA60C09A14--

