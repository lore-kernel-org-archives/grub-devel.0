Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E233EC46CD2
	for <grub-devel@archiver.kernel.org>; Wed, 24 Jan 2024 07:29:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSXhJ-0007ye-6W; Wed, 24 Jan 2024 02:29:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1rSXhG-0007yP-Tm
 for grub-devel@gnu.org; Wed, 24 Jan 2024 02:29:19 -0500
Received: from mo4-p00-ob.smtp.rzone.de ([85.215.255.23])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1rSXhF-0000j3-0n
 for grub-devel@gnu.org; Wed, 24 Jan 2024 02:29:18 -0500
ARC-Seal: i=1; a=rsa-sha256; t=1706081352; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=IZgWBNhSwey4WaKo/1NQkAMA5Yv5yvMC4Zl5t7JyWvx/qc2TuviEZiL4hKxco37+oF
 rUV4BT5r8pRGW3IjUXaFHIMlbwfQyeNmx4xW0YEM1u1rZHPO9Pt2FBJuvxk0UbXCcjxd
 HoO9ZilIdqzxhpl44SM6HmkxAQrMeu/5WdYBX2AmyBYRVez2TV79p331emwF+vz1sPwl
 yef8UWooDTe3bDrD/ACQjtDGkFTygcQiXWXy6KaFlPqxmCI2X5mDGajoUIQlQDcYensg
 6NrO8T3/HyX2aDLuQFGBE5rEdSmpKiTNr8mLubxqhcWc+gg7e0q8z5xcynrc/9V4XXs8
 0k6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1706081352;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=iCcFrODpsWxNfAs0eG731XCgB6ddOFFCBNkhr3XpWmU=;
 b=eBXKgyUi1y6UmDTxUmXPr3xBBk3WvX1QM+evvhgXVqKiQ8S5I5jUQ2Uh2VIo3nLpQh
 cZvDoSw9DsI4xCVRahfL1KyXyhu6qAn3FsFFC9fiI9qNEz2a8Yq/4JDix2Mb3kMP2vIn
 hmLQxViqBte7KJudG6JmEWwUeRQ+1hzSwms2QB1gZZE1R7gopybr0pGRrpuzROE2WLrU
 tVyeC/T3Xx2BdWMAEk/qU9lS1VSpCXwhp97+VqM5o01v5Nd5kBmxLLXcKs0cWmxVlunE
 d3YtEB77gsA/4KZTF4N6nHzlsK/rQjdRONr751sZr+4MVuajHNFv1omfMMPfC5Thc4ox
 /9Lw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1706081352;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=iCcFrODpsWxNfAs0eG731XCgB6ddOFFCBNkhr3XpWmU=;
 b=Vt184LUPZ6NQ16yNRfQk1YH9O32l4xW4g6gm8b/g+s+Kro3VkxPv9gMxTYR3ysh54a
 tzkJvIhY+ftdwG9r7JPQXH9kET3/e2GiixvsirDmsVnODIXqv5HIEqoZKiicJGuk7eQ1
 CyKNSnMvqzFu/Fg9t9EmWP5eiym9icxkU5SvsmDhfdtRn3v2D6qDN+7FaFRWu5lzpLbl
 F9uTlihygE08fADx+aZlghgzRxhGNo7HlNzGSRotM1FTz+tZvJEZlReaiE1ihGAbcDi/
 9X6Vl8cy7xP8i+7wgb6uaC2zAld7eq8Pd3PQ0hy6sZIL2SZg9DPVIaUcnhpzusr1bWjC
 7tUg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1706081352;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=iCcFrODpsWxNfAs0eG731XCgB6ddOFFCBNkhr3XpWmU=;
 b=hgTSQtLi+5kyRo3wgpLHPmfKG/Zro+etHEh9ve8pL6j5nhtaUogHjc7QCV5nw5Zji3
 uc4sKHhJv1/chfxlbdCQ==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR5VkGIaE7s32wewRxSMSjDc/EKgX76QGa3Vd+8Gw=="
Received: from sender by smtp.strato.de (RZmta 49.11.2 AUTH)
 with ESMTPSA id 6b60f400O7TC1sL
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Wed, 24 Jan 2024 08:29:12 +0100 (CET)
Date: Wed, 24 Jan 2024 08:28:39 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Alec Brown <alec.r.brown@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, daniel.kiper@oracle.com
Subject: Re: [PATCH] cli_lock: Added build option to block command line
 interface
Message-ID: <20240124082839.4c207290.olaf@aepfle.de>
In-Reply-To: <20240124062637.2271127-1-alec.r.brown@oracle.com>
References: <20240124062637.2271127-1-alec.r.brown@oracle.com>
X-Mailer: Claws Mail (olh) 20240120T231645.f8ff0454 hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Received-SPF: none client-ip=85.215.255.23; envelope-from=olaf@aepfle.de;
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
Content-Type: multipart/mixed; boundary="===============3748514857455872221=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3748514857455872221==
Content-Type: multipart/signed; boundary="Sig_/Pm1xBwlMp9hfxqqTt4N24LX";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/Pm1xBwlMp9hfxqqTt4N24LX
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Wed, 24 Jan 2024 06:26:37 +0000 Alec Brown <alec.r.brown@oracle.com>:

> +static bool cli_disabled =3D false;

Are there any other values than zero for "false"?
If not, the initialization can be removed.


Olaf

--Sig_/Pm1xBwlMp9hfxqqTt4N24LX
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmWwvCcACgkQ86SN7mm1
DoD3Ew//Ymj7f5aOKDkrBJ4PuKBJY/xaqcTZ0KYJ5sC4vBylcq5ujlfT8OL1w23k
b0N+YY+iA76tVO8ypuRZ0rIBWuaFZgy4fO2scJERL3NDHP13uqW9Fc5Zq9qG6NnW
ChzqeeCSr071t0YPIpS+ZVv2sYehc76F/EsYaErQupLMSfbShxZ8tLjh+C8nT8oF
sRwTwuxzh9KxAztr4yBsqmQZ3MMOVHlrxPUzeghtIayeVB1gOp8M+QhtPCaJs7RU
qWUmG3/pMtoUEXGlljbGu3U7TXXDZ8R1aBS4RifYk6gLDelm0x4i/g/sOJ+rmMuZ
E+dbcHFdn/LC+lNMdU6tn9mELJtqMYMKquw716A/08pSkbY5bZTiHh2amYWslIs1
6RoBhH5Ad5yr5VJ/EKc5Rbe5f5pxzjFn9QDAYJseaqVSBdYAvF5OI4M2gbruGIMP
8tFL5rOUjRt/KTI2ot3aP0rGJpOIUMqMEgTGD2ByagTP7p3DRSL9Yi4AXGvdt50k
g7xQ2HFyzSe9pOChmO4jGGh5aTIaruVkQYr+vlWnvrb2BiStdg/xCnjapdnRQu+u
+VpwF297PbVy7xic/XMv/236pzaUbMMPACHkBu/HJwGL1DKtgOB2v53VRK8NX8ba
PKrR4MRqYjxmNqCRh5ya79q66I0TdDDyASubdiGb/xo8FM/A53o=
=unVF
-----END PGP SIGNATURE-----

--Sig_/Pm1xBwlMp9hfxqqTt4N24LX--


--===============3748514857455872221==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3748514857455872221==--

