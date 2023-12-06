Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1AC4FC4167B
	for <grub-devel@archiver.kernel.org>; Wed,  6 Dec 2023 15:40:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rAu0V-0006a9-OZ; Wed, 06 Dec 2023 10:40:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1rAu0Q-0006Zp-WC
 for grub-devel@gnu.org; Wed, 06 Dec 2023 10:40:11 -0500
Received: from mo4-p01-ob.smtp.rzone.de ([85.215.255.53])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1rAu0M-0001UT-Ra
 for grub-devel@gnu.org; Wed, 06 Dec 2023 10:40:08 -0500
ARC-Seal: i=1; a=rsa-sha256; t=1701877178; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=Mpytam1CaSw3J3BY2aNBED7MGpeDkgBeb968BKSP3+dPOqOQs4ixNL4APpJlnHDsAx
 UlL79WA6FhJ8YLM6ETXPvtS45Xssb6OT6quPj4kVylp5KJ+/Dy2YEltTg37e6mSa8roS
 8l70OKiitLAbpN0yGtOIV9958E2q+oyZ2p478ou+qNY7nZX1piYYqf2SojnZlSlZAK0z
 BPcOU3NMnj8i11ZeD4lVjiwL3W/OBPvHXnfpAPjFlKuUH4Ui1Nt3kn15d23DrK/kSshx
 14B/Zyn9hhPi5dQxeOayBP5CpTwIzbvmh8UM+/Lo2bLoR02PLARS4oByqz73zjcOG76d
 Or/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1701877178;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=mvwBjWWrzyPCO4S38sigkOs+AuMVRTLsg/lNq5sVTdg=;
 b=eXuTETJDC9GDYqHidxTbXslTewj+16LvMBZvlJSaJ3X45bVKtXsHWTyA0w4JMkvE6b
 w/HSEMKmwYZQbexgy9zBgoM8F3aRKXgYUenX6NstTm3FpsqhTWR3y/jndOHFwBS2a2C6
 P+jDy3p4BB/+nuchyTyAu8zJSfJmrqFcCs40A1lH+88MrRv3LhlBfXs4BbOwZk08teaC
 Q/HCBvRYO/PB9fTfezQp8eMdErnmwb5sBseR0o9gDW2Ep6KI85loH/F5bL6YPmkKARG/
 nneicIDbSUhoDcDLLxQ0iJICvJ/RZN7taxzl4Xb14zC4A6TaE90t/MOdJgTqQeArIqsV
 cXpg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1701877178;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=mvwBjWWrzyPCO4S38sigkOs+AuMVRTLsg/lNq5sVTdg=;
 b=bd3NiIlunQ7sHoFjpH90UzlQPSm5Xr/1mDIhaZ0JlKp5pA66906SLkQOEfT6Yg1Of7
 RjM6xEtVlD47aLn/e5ltD5Gu+S9at8+PfspjqeTBQE6qxSkMPbW43YXBN+NqJgAPcCqp
 sMFMu/DmswV3gqKZAOSYpK5PfLkt/LSgnKoK00UQLTd158yb5dJkP1DyWQUXPbBHRmG8
 JW+BJkyTTCeP00RsHfGDEgI1TnNHyVqF5oUvNxEGdMdlBpRFpWZfpjJU0wqPkQ+STges
 urSLEKphgU7Rk6DITiJEUOInjORMcNbX+q755dwzY/BPMPCZZy9i+ofpIm89QML+d/c9
 sn+Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1701877178;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=mvwBjWWrzyPCO4S38sigkOs+AuMVRTLsg/lNq5sVTdg=;
 b=EKPhQpOkFC/fJVk79YcKllWkBX5osgXCBLScQRnBDE8fcNzjzPAI/Vli1Nlvrn1Y8x
 OkqrmotKVnT7/FdtGICA==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR4VxCIORvsMM2QpFFcXwZbWNE//PY5MtH6ETq47Q=="
Received: from sender by smtp.strato.de (RZmta 49.10.0 AUTH)
 with ESMTPSA id Lf46f5zB6Fdc6Zb
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Wed, 6 Dec 2023 16:39:38 +0100 (CET)
Date: Wed, 6 Dec 2023 16:39:29 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Oliver Steffen <osteffen@redhat.com>, The development of GNU GRUB
 <grub-devel@gnu.org>, Daniel Axtens <dja@axtens.net>, Vladimir Serbinenko
 <phcoder@gmail.com>, Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Frank Scheiner <frank.scheiner@web.de>, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>, Pedro Miguel Justo <pmsjt@texair.net>
Subject: Re: [PATCH v3 1/3] Allow explicit module dependencies
Message-ID: <20231206163929.64c90fca.olaf@aepfle.de>
In-Reply-To: <20231206152453.ybgu63aituntxmyb@tomti.i.net-space.pl>
References: <20231116153740.23512-1-osteffen@redhat.com>
 <20231116153740.23512-2-osteffen@redhat.com>
 <20231206091906.3da4f6b5.olaf@aepfle.de>
 <20231206152453.ybgu63aituntxmyb@tomti.i.net-space.pl>
X-Mailer: Claws Mail 20230817T113819.a897c59c hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Received-SPF: none client-ip=85.215.255.53; envelope-from=olaf@aepfle.de;
 helo=mo4-p01-ob.smtp.rzone.de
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
Content-Type: multipart/mixed; boundary="===============7746637906263733881=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7746637906263733881==
Content-Type: multipart/signed; boundary="Sig_/jKNMgRFAAXTY1ipj/1OD/Ey";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/jKNMgRFAAXTY1ipj/1OD/Ey
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Wed, 6 Dec 2023 16:24:53 +0100 Daniel Kiper <dkiper@net-space.pl>:

> Could you provide us exact steps to reproduce the problem?

Something like this?

mkdir .b
cd $_
../grub-src-dir/configure [options]

A brief look at the sources indicates the new file could be generated durin=
g build, with "echo content > $@".


Olaf

--Sig_/jKNMgRFAAXTY1ipj/1OD/Ey
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmVwlbEACgkQ86SN7mm1
DoBdYw/+MpBNbRN3OCjun+RtJclqkzvlHDVCwTF9L5UvuoCtHxCm+UALCM4Ft3LZ
jjZGHQilz51RfppvNWOB0nYpJC55ey178egz11aejKcm5eoHJ54GugtQsZ48Il3c
RRHRH6T1cbGV0Wk24cBfMqyz6p4EjJXCCFjBJepY45fRNwmVZMAiSySR9BkWqYap
uha8wq5GqHxo5kuiu/xE1vWyj0mEvfjFBkw3VgFFGeaMZIm8JN6KVNaw3fbTC3Tv
DniAef4x4IqsiV2Nx3DEq4rVYx6FVkDiHXJCZwvL22P4eF+27IL+RTtx2QPlj9sm
/qO4nYP4EFZiH+tnsPVQyqyczVYZRfEm3VXVHLdgqnCOC2f8f4HfMOiNE30qQm+d
OUSJ/rq1nUFdTFTNNcDTfRasuOLe5aEaEqXLEJJDfs8T+1eCLGI6ghHfxHu2Pk4v
htmmNCsKX8KxqBon2XBrmDGXa2Jj74hiOBI3Em3fdUXbs3WFEoA4M60UvCnSULVg
AdWQrRTG2hSBVbsoplquh80vsj0rh01diXnVFRrd0dy8+VA8a2E1TMzXJP/iWxsk
SAuQ+HZ+Zn90U0nlV/OW5cca2dsBrXLRlSWsTuSGAEDxQEBMW5RpZmQHebtqwQOE
px49DEiy29SgNXA3vte+Msq8ddflVaC/JFHAxjKAcqFtqqsfoBc=
=Z7ls
-----END PGP SIGNATURE-----

--Sig_/jKNMgRFAAXTY1ipj/1OD/Ey--


--===============7746637906263733881==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7746637906263733881==--

