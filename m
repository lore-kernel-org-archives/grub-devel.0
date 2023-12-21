Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1A8D5C35274
	for <grub-devel@archiver.kernel.org>; Thu, 21 Dec 2023 10:53:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rGGdx-0002j3-A4; Thu, 21 Dec 2023 05:51:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1rGGdv-0002WU-Cw
 for grub-devel@gnu.org; Thu, 21 Dec 2023 05:51:07 -0500
Received: from mo4-p00-ob.smtp.rzone.de ([85.215.255.24])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1rGGdr-0001Q7-N1
 for grub-devel@gnu.org; Thu, 21 Dec 2023 05:51:07 -0500
ARC-Seal: i=1; a=rsa-sha256; t=1703155856; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=b2nXaDbeJUKZ0gjyX2kHXDBgI9/REAcFIbStc4lEa6k2grAuj6Zn93GCESKyj/2wqP
 O+4OJ1anKC9pG6sIXmKvdbRIiZQ/9ilzhS70im6oYTeZ9gvH5foJzy6ety/aw6xVNT5a
 r/NSB5zU7AqPzm1r39gMU5YsVangirD06e3JByUk2AIphckKXGLx9LIC9S44UITLaJg/
 fJmlpzbPyy6snHyNgABwCDBBGGme8JzPfwpsXC1wDdvLPVlY8YVoDObzpB7Zb6KOgCTm
 81xtP7wjoLFGHGixbw+r0NAnOsuHr5Jnj6bRH26zV3OqfsVPnBM9DQchPW8VVxFfG5u4
 7k8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1703155856;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=WL1enieg7AsgyN8+YQvb2q7otbndDNFBJexgi1si7w4=;
 b=CTbpEiUKRy3azznEygC972jF/Ghu+wtqbwrhwjpVJQ2yIyGZNoYGeXyFUNF1a0R+I9
 hQreX4ez+EX9mX8SF999ivlaHtC7VlY1pAEEQVYrapZJCe1XVxwd9bLa0SvAoXkB5NrL
 Tzv9KZ/6zJwnUNXMxOAkZS6k3o6wHs2oz9ANHbkUZrngknlGD9OtyrskugrNO4ou5zDc
 tjs/xjtnVkhw8x8MCTnTld91UpuIbIth9/GxTijt8QrwdD/IKhtpNGH/LQfNQ8xMIdKy
 eqt3TKKQI4P+Og/QCnDFDm7uUJo2MxUYHUnJBuIr3IXp74Vab4klW1ipPwIRkYZwfFx5
 kJLg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1703155856;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=WL1enieg7AsgyN8+YQvb2q7otbndDNFBJexgi1si7w4=;
 b=EDP8jZkyfHaG7ojt3H/klFc2gGIPTK5Uc47wJaMrxKvKcZ2Mcsi6ZKbPHBlHd4285e
 KZdeJiTNhiGyJqO6g9hQ8a40XAME2Yms4+bM1PCzPGKWCrzKg5SHDkJ6PZX1ViGlwTdN
 BypyUhH9YJwQ3bZPtb1qi4w7awfoYKBz/xLzyJPZyHeSPxkLBrCik4IsEw1NTOxfYmn+
 ZdYkvQROr/dfxK1AEkCJREwLSdLCIqN+P1/4iqNhkqJ78cdSW/3iTBeYU1cxuEMv254U
 sIC+P+Fhqqu7NO8jrv5tyK78jlEizHjhim3dCB3UdftPqmDSXwEDMM1HzqMnrddrIU9P
 kVDw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1703155856;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=WL1enieg7AsgyN8+YQvb2q7otbndDNFBJexgi1si7w4=;
 b=HDA54IxVgdxUupBJMsm3SKm1rIEYKQNTeRT5rHLXIRSny+zT6QfHPEXllCd4DYrY+f
 X7vktpOvMtVvY3vVHkDQ==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR5UkGIOx/sS2MhkgrKDOImVlgA3HR5640gVpzHNQ=="
Received: from sender by smtp.strato.de (RZmta 49.10.0 AUTH)
 with ESMTPSA id Lf46f5zBLAouwDt
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Thu, 21 Dec 2023 11:50:56 +0100 (CET)
Date: Thu, 21 Dec 2023 11:50:49 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Oliver Steffen <osteffen@redhat.com>
Cc: Oskari Pirhonen <xxc3ncoredxx@gmail.com>, The development of GNU GRUB
 <grub-devel@gnu.org>, dkiper@net-space.pl, mate.kukri@canonical.com
Subject: Re: [PATCH] build: Include grub-core/extra_deps.lst in dist
Message-ID: <20231221115049.62388c0b.olaf@aepfle.de>
In-Reply-To: <CA+bRGFrTfMU9mi6oo4rob5AEsPszY8zta01R=ZqeQRN=t=waNw@mail.gmail.com>
References: <ZYPmj-z84DpRk7OQ@dj3ntoo> <20231221101224.61f9121f.olaf@aepfle.de>
 <CA+bRGFrTfMU9mi6oo4rob5AEsPszY8zta01R=ZqeQRN=t=waNw@mail.gmail.com>
X-Mailer: Claws Mail 20230817T113819.a897c59c hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Received-SPF: none client-ip=85.215.255.24; envelope-from=olaf@aepfle.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_NONE=0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============5195087351720647902=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5195087351720647902==
Content-Type: multipart/signed; boundary="Sig_/aUdwbQ4zj.oWwFfpS/lEiQL";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/aUdwbQ4zj.oWwFfpS/lEiQL
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Thu, 21 Dec 2023 02:42:46 -0800 Oliver Steffen <osteffen@redhat.com>:

> Although its name suggests that it is a generated file (.lst ending!),
> extra_deps.lst is actually tracked in git and is not generated by the
> build system.

I think a simple "echo 'content' > extra_deps.lst" in a Makefile would do.


Olaf

--Sig_/aUdwbQ4zj.oWwFfpS/lEiQL
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmWEGIkACgkQ86SN7mm1
DoC5Vw/+M2TJ2UwTwbGpgQDHi/S06O9Pbss3Viv+IYwrxOj1OUU2r2gpGJ2TOg47
3zdUxf9QRFK0eEERftwxlg0kORpdw83BoRy1hAUWeAXI5WwiedsFRJHXLJkrwqAf
i2WP00xXNlrjc/o17RTorh3FbpjgUHJUNyoJv4x1rBaOdkd8dpNiM4uFAKxFc7fh
/KylxhwxaeAVXezRLBzTClfkT/H4TRxpRvl+MoklrZ3ykvhL5nriSNV7EOMJ+YcA
jVTvDV7PSiJCYg4o+LBinXlzVO/hcBM0nMMOSZi+SYxB949+gIY2Jc+GUofk3nB9
mqfIRFXj5M6+vGkqT16xCb83qlM6NBASBUqkBrApCHobi5wpW38rr++3dJ+OZAU7
N8yvS3LkmIQnmQ7v4tJmZp8fCtPIdYZZ9LVCmJ8QB4DhaZWxpOR6GeW0Cw/EnKSs
7Tque2t1AaHPIip8WyCU+zF29mTtoTMTUScyjEDLu9UbmOAW3XFmwJ5KF78Fie7u
I0+ZVipz9LZ+t95/7BUM+Z1A0gUQp5bmMCQmEB13CxUOwIemV/17nVOeN4HQ1PM5
fU45aeJhdkZjAwmSVZaP9uKgl5Dow2y1bFqotHJvy4VUXIpnfQ7w3X6OwRZfMR9p
75tXf354wTLjHKrtS+y8BniGuvGyVWA1W1KqW+PWLMI1sFIJVNw=
=Alk1
-----END PGP SIGNATURE-----

--Sig_/aUdwbQ4zj.oWwFfpS/lEiQL--


--===============5195087351720647902==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5195087351720647902==--

