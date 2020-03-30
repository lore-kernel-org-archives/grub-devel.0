Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jIt0Y-0006xL-KP
	for mharc-grub-devel@gnu.org; Mon, 30 Mar 2020 07:55:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34347)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jIt0W-0006x4-17
 for grub-devel@gnu.org; Mon, 30 Mar 2020 07:55:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jIt0U-0003Ns-UT
 for grub-devel@gnu.org; Mon, 30 Mar 2020 07:55:07 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::3]:21790)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jIt0U-0003IM-8k
 for grub-devel@gnu.org; Mon, 30 Mar 2020 07:55:06 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1585569301;
 s=strato-dkim-0002; d=aepfle.de;
 h=Message-ID:Subject:To:From:Date:X-RZG-CLASS-ID:X-RZG-AUTH:From:
 Subject:Sender;
 bh=9YLseYTbExIrfLLE9J3NprULPuZuwhpWvgqFpF/ZMxQ=;
 b=N8MoGf3142Ihq9Jsq8mBTDVN3WG5lRlvXM0Q/Wrxk2rxuizf1fbm4KNTnvx0kFubtV
 qSM0VdscDD0dAYVN0+Ow1o5uF3le+/UD0T5vgmVDOGxjuLWAfOrbvmDKgRXsWRfPVOQC
 qaPqgopxqd/hCj8dx1Sf/v3V6eTPBM/hAGoyjodRuwtq/jQKS3QbypQLH3dKLTUdTcz1
 ZJupF/ddOTkGZB3YuF3w3bfUZnDKSlWeeq9JqtIwsjyW8ivhkwYpNzMkMty30nsNwR3m
 NmUjwhh/A5YzJSV6DxsfeyhkhBnZJmB08VOrhTy6UA0CRQz2ZVI2v+iLVChyx186ZoZh
 G2rw==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4AUztn93FPS2dyuacoK"
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.1 DYNA|AUTH)
 with ESMTPSA id 204e5fw2UBt1CBV
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate) for <grub-devel@gnu.org>;
 Mon, 30 Mar 2020 13:55:01 +0200 (CEST)
Date: Mon, 30 Mar 2020 13:54:35 +0200
From: Olaf Hering <olaf@aepfle.de>
To: grub-devel@gnu.org
Subject: does grub2 support proxy dhcp?
Message-ID: <20200330135435.4ef9490d.olaf@aepfle.de>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_//hl/3fIKwi=3l3rLnXC9omT"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::3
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
X-List-Received-Date: Mon, 30 Mar 2020 11:55:09 -0000

--Sig_//hl/3fIKwi=3l3rLnXC9omT
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

According to dnsmasq(8) one host can act as a plain DHCP server, while anot=
her one supplies TFTP. Apparently this is called "proxy-DHCP", and happens =
to work just fine with the ordinary 'pxelinux.0' bootfile from syslinux.

With grub2 it fails because all the relevant variables for TFTP point to th=
e IP address of the DHCP server.

Is this just a regression in grub.git#master, or does/did this work for any=
one?


Olaf

--Sig_//hl/3fIKwi=3l3rLnXC9omT
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl6B3fsACgkQ86SN7mm1
DoCX6g/+IygbY6AD0x04ocDhF90po8+T6dTelEhKRnmElR0CAkGLPc0HoUCdYhM3
DfRr2mCejw6DJArd3zfr39VOjvRnsQS+9O2tvzslx7cH2KJCQ2wgm2U94/QJSN3F
reJIm7CslLAV2wwnaKNq1NRJiiKPPwBLp5a1BAxMBGyzZCgnAa7rRqwBFc8rlqYc
glpbHjyw83PtbKrSmUV/qOYe20tqVLiZPrsnHWodGzAMVcfyKsiWywqFTBWl/2OB
HR7bIXFSXLFiKlKWOuJkpo/RhFjagZkI0MoepqrbL30nuh9Klf7AhSWhrdLPLLwN
JFznhZHVhoTX7pszeMtVlshK8nul91YIxIxJGlrXkj4XgbwJmBKnU4WIIWn0k0Xi
Q3OV5/y+5/A3TyecbMo60u+wG45Wl2HyjxOrlpk985peFa6OXwOg66AdoScTSKxB
dMQB4eAk43tjHPfljKBURNfATIMGd6oaBv4oAKl/Q3sD//VExGsae1EjYvk03P+A
613Uml3MvlgNhuNSfHTymHMAU2GGsWD9RcqwT6PNk7IPOcE+cyXsxJ/ayVqIomvw
JyHXuPa6/9aJdoGK6IeViae+5aqiyRQNWPX+klXfOQVAZm6w0hGe06B0c0batAW6
9sbBfpDHTNDflCZyZoe1SgTtE7HJu+HT3rMwkBWUsB6v2w2Fha8=
=/khA
-----END PGP SIGNATURE-----

--Sig_//hl/3fIKwi=3l3rLnXC9omT--

