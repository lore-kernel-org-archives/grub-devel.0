Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jBw2v-0004bo-UM
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2020 03:44:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51925)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jBw2s-0004b8-UN
 for grub-devel@gnu.org; Wed, 11 Mar 2020 03:44:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jBw2r-0006fI-UV
 for grub-devel@gnu.org; Wed, 11 Mar 2020 03:44:50 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::4]:19989)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jBw2r-0006OI-7y
 for grub-devel@gnu.org; Wed, 11 Mar 2020 03:44:49 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1583912686;
 s=strato-dkim-0002; d=aepfle.de;
 h=Message-ID:Subject:To:From:Date:X-RZG-CLASS-ID:X-RZG-AUTH:From:
 Subject:Sender;
 bh=12zlRDcHRPO7jGZa8GYaugsfH+H7Owxq7QIV7g24D50=;
 b=g1nblxIuJzXGUJi2uod0xr8ND918Hnrj9+xF3UaM8TWQsJBSslqtUw5xegStxybUYS
 c4fb+9ktyu0sGjFTZfP8R8Ak6temLd1T8hyI8XJpagm/JgBA/vl1OrpypPIg8wK7hyDs
 RDkjD4k/rrBFKxPohLz2x2jLt0Clf8PZBdAQJPCNmCYPrFXrNihVgSjx0+N58899OsF9
 fyXseMeAzkMx3H/4K5l6d2M2QEu3MPoi5WUggWz+vlky/7C8CrIE+cuNJ9jgLdtg9Y0a
 XzOD/0HGQQZV5vGHMdUDiypWv3u2uf6mo5LaKh9WIwADYa30pV3K9NQqSZ7VraDogBO8
 0gYQ==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4kV1cX92EW4mFvNjTRB"
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.0 AUTH)
 with ESMTPSA id u021a0w2B7ijlzR
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate) for <grub-devel@gnu.org>;
 Wed, 11 Mar 2020 08:44:45 +0100 (CET)
Date: Wed, 11 Mar 2020 08:44:33 +0100
From: Olaf Hering <olaf@aepfle.de>
To: grub-devel@gnu.org
Subject: compile error in master, restrict is missing
Message-ID: <20200311084433.65e9d369.olaf@aepfle.de>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/x.UKjrqrqS_=L=NPY9hNINS"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::4
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 11 Mar 2020 07:44:52 -0000

--Sig_/x.UKjrqrqS_=L=NPY9hNINS
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

I understand that grub.git#master does (most likely) compile for everyone e=
lse:

[  135s] + env CFLAGS=3D-Wall CXXFLAGS=3D-Wall FFLAGS=3D-Wall ../grub2-src/=
configure --target=3Di386-suse-linux --with-platform=3Dpc --prefix=3D/usr/l=
ib64/grub2-chainloader --disable-boot-time --disable-cache-stats --disable-=
device-mapper --disable-efiemu --disable-grub-emu-pci --disable-grub-emu-sd=
l --disable-grub-mkfont --disable-grub-mount --disable-grub-themes --disabl=
e-liblzma --disable-libzfs --enable-mm-debug --disable-nls --disable-werror=
 --enable-rpath --with-bootdir=3D/chainloader/grub2-chainloader --enable-gr=
ub-mkfont --enable-grub-themes --with-grubdir=3Dgrub2
...
[  207s] In file included from ../grub2-src/util/grub-mkfont.c:21:0:
[  207s] ../grub2-src/include/grub/misc.h:264:64: error: expected ';', ',' =
or ')' before 'str'
[  207s]  unsigned long EXPORT_FUNC(grub_strtoul) (const char * restrict st=
r, const char ** const restrict end, int base);
[  207s]                                                                 ^

Where is 'restrict' supposed to come from?

Olaf

--Sig_/x.UKjrqrqS_=L=NPY9hNINS
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl5oluIACgkQ86SN7mm1
DoBWsBAAjOFgGKEcxVRTJDkPUi6JOXZxHu5Ljkr2tQpP2J098TTc0i8h0vsiDFUY
Hz0RU+R8xVQTs0l6cmiUr8KzTEkICu08AmaSklc7RGJGQPmw6iRYeOONWa4i67Lu
uXzF+bdICg5ISDPB9BcTUAs4wIXRwViDuRnZB8ubVV8ZKC7plUDfnyghaTrRR2No
a+9EqhE7/KhGG/BHEZ3YJ5OfkUpzk7kPf42QdZz0jaVPfmYjuqjVdqcuWNJ0ENke
qACof5ECbNOm/bhQqunwcCjkPzn9dnEuQuhfe2dv06elvpKsCOi8CzbDifEMPbym
hYVWMX6gjyJYfRILxXGRz+lS56ckivWylyzi3bHlf7Xmr0zeUnEM9xDPKzgKtXT1
K1SdAXzXxZrCZV2XFH4/69A98v70Gv94bjkFqI1jSBh2lAATnKIwPZljiAHPE3iO
AtpbZISVK4bGFf770NhzTDELTbGw/wii82tKD6ZwqI8rtQGF8Pz/fy7zwrsr/PrS
2SE35+7Y3uu2y1kuQdGPFanPsTz+pebq2FoPVCpLCbkb3Pi1O+N1b3diOV2Th1nz
ihnehQKvO7jd5bJg1qtqShJAoVfOhKujKiCaeWYXtMR93GW/MAzupS44dsQU/IGs
T5kcMgyVraFXqx8iVwAvgth+TfWotC6Fqq2164otbXb3hFm0Y3g=
=NPNe
-----END PGP SIGNATURE-----

--Sig_/x.UKjrqrqS_=L=NPY9hNINS--

