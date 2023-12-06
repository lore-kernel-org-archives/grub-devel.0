Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1F778C4167B
	for <grub-devel@archiver.kernel.org>; Wed,  6 Dec 2023 08:20:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rAn8R-0003Hj-V1; Wed, 06 Dec 2023 03:19:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1rAn8Q-0003Ha-It
 for grub-devel@gnu.org; Wed, 06 Dec 2023 03:19:58 -0500
Received: from mo4-p01-ob.smtp.rzone.de ([85.215.255.53])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1rAn8L-0007tB-Ex
 for grub-devel@gnu.org; Wed, 06 Dec 2023 03:19:58 -0500
ARC-Seal: i=1; a=rsa-sha256; t=1701850754; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=YhxtdqikldyhW8GUl7gRwv4Eu2bK1HcZhrwZi0Sz5UsdCU0PTwz03zxv61FWKcj2T6
 xWnOrNm9cReKNL/z5dYSmY/fp5kAg4afi9Bt+FKCagdv3Vqsor8BQ414lRYLTupGZcpr
 zBOhzMMjpe4xbtQWcG4vaLvi+eTwYfGYNkcSH1q8Rw9DJ/bb4XimJ0X2NxeOmQEgqq+y
 HCK8CTtAbr81ub1cF5aR22v9rkjrMnODAG14Yh9Wf6uaGlkEL6YNedjp1ScXonBkwJFS
 zAL7dwlcZmUL2Fd5aSznAgG1DLz0nFiMX8zRkBS8wzjicxlZD338JhmuGffWlrsTEGzJ
 Begg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1701850754;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=BY6laBejumPqm/sIx64Kn3l8grhA2tVox5Jdo8WmOa0=;
 b=c74T/RvjzBC9J6eDsLod+XDjyKS2qPwaRnPUrdwh6s/DnKL62SVbyR+XJsb6GDLOBX
 71ejlvIF1KA1puHEJeOydWyksch0Z4Z1q3/gnzNY2BBgHZGPUEH3j9x7e4NEL80vqwHH
 iaLDUBChoM+Lk/pqmdjeKe7GamiBp6LIUGZMeQ9vtFVuxYg4Y5sCicWbpRs56FDG6Nwx
 BNkiUmt+2BVzc5e9wsqiMk2pLA4rDg08T2pSACuYIpnK/+QrsFZqizLv9Y8NJmw5hpDE
 barMjnhZac9pyP4UooisnzfmjyahhNwfuuLyWStnHSo+HLW/NS1lfOXkV+xrKgYsZWxM
 sSIA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1701850754;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=BY6laBejumPqm/sIx64Kn3l8grhA2tVox5Jdo8WmOa0=;
 b=B6Hh/IEhYS5OLsO72EJdq4Cxv6hfxih5YS1lzj58xJ5CUX9+Oy13u4KwCSCOXgV08s
 +Ne+xWe1POKManhpLY1oVA2hiSTIUnffXAMXMoi1cAeKGc8TAp1OOHAj+omgXyyuRqUc
 zgHpmx+f/5rHhud3vxNlwfG12LDEy/WsBIX/QcnretbXm8anYQAK1ZKQoHAv7/ZiWnyr
 KmlJP38WjyPmbgmXRVwnWUSisi800/SU7GD6O1TL5J7DDJFWKk5vdZ4bm//CXDJ46H5U
 XO42P0BNr5r9WcJlqK1OismV0UZE5+hsOq1/WhNNYrdCOPOcvXReorh7qCAY1vbdkhPv
 zwYQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1701850754;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=BY6laBejumPqm/sIx64Kn3l8grhA2tVox5Jdo8WmOa0=;
 b=oeiH+NhVTNJCQ/zzl+HrKhKRAIb/7LwI/ZnHDjHqDG5wF14eavtPxx31+ET33OBPuf
 2EgLf/siEkLsV8CYBkBg==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR4VxCIORvsMM2QpFFcXwZbWNE//PY5MtH6ETq47Q=="
Received: from sender by smtp.strato.de (RZmta 49.10.0 AUTH)
 with ESMTPSA id Lf46f5zB68JD4Ep
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Wed, 6 Dec 2023 09:19:13 +0100 (CET)
Date: Wed, 6 Dec 2023 09:19:06 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Oliver Steffen <osteffen@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Axtens
 <dja@axtens.net>, Daniel Kiper <dkiper@net-space.pl>, Vladimir Serbinenko
 <phcoder@gmail.com>, Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Frank Scheiner <frank.scheiner@web.de>, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>, Pedro Miguel Justo <pmsjt@texair.net>
Subject: Re: [PATCH v3 1/3] Allow explicit module dependencies
Message-ID: <20231206091906.3da4f6b5.olaf@aepfle.de>
In-Reply-To: <20231116153740.23512-2-osteffen@redhat.com>
References: <20231116153740.23512-1-osteffen@redhat.com>
 <20231116153740.23512-2-osteffen@redhat.com>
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
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============7629406347325571106=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7629406347325571106==
Content-Type: multipart/signed; boundary="Sig_/cNqRoBvw4KG4i_EpWmSEq23";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/cNqRoBvw4KG4i_EpWmSEq23
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Thu, 16 Nov 2023 16:37:38 +0100 Oliver Steffen <osteffen@redhat.com>:

> +syminfo.lst: gensyminfo.sh kernel_syms.lst extra_deps.lst $(MODULE_FILES)
> +	cat kernel_syms.lst extra_deps.lst > $@.new

There are rules to create gensyminfo.sh and kernel_syms.lst, but there is n=
o rule to create extra_deps.lst.
As a result out of tree builds fail with 154dcb1aea9f8fc42b2bce98bebed004d7=
783a7d.


Olaf

--Sig_/cNqRoBvw4KG4i_EpWmSEq23
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmVwLnoACgkQ86SN7mm1
DoAq2hAAjpzQJin6JS4bkyx9TdigWww5ybT4ZrleAQ/1o8dQ1/4Ts5+do8Us+vlr
jPcwiX38dsREjgVXql2b3o6CPg0oEg7PpBUzfy+mFXldXu4tqCqP/ejudUQldFfQ
CsB1DqyN//Ldm+dnjr5HtMINAhzKjgR3C8nWkJO/wmIiAZLpGmMCf8fR7FLb7dRU
s02BxQKiXUacr/T/p9HB/Hww0oPJ7v1n49z9JXyKWCF3bs5UFSgTGHy2/GhdpLrK
I5ZZl1MGsyVe2shd1PaUvU69argasLRRVcQ5998BvMGCkNJ2x2TERoilDbjFtdx8
srKfvhaHhGapa9QACWTPYkC9J0u97fI2NBU/bgfwBanQaRacZlHNyRMZuyd27qzk
pOhnKLjqdJ6uBmkRXMkbwH5zinX9VSzO5e/9sQ7DAMfipqeTQD4oz1Kp76LnTApx
kGOA4vBFoAU0adX+CTHV9tkZZNYvqVH99NW0oDnH9qc7LxGNIR7FNW0nQPQge/+F
dt/8TPuFGn+1Kw4GN8z5xoD0C4YcDkkV8vmZ3D2mC1H23LbIqk8EdgS+UJJbPPvx
q1HphVxPcgBBEIEoTE9r1PJrd3SqzK1JKp86MMnTTlCEew9xTfGEQFVCaUzFoWnc
MGqfBzlNbwT52DpvYpQdm8v6TPw/3HCXq8y/XuQ7IzBMepI2EQ4=
=w1ym
-----END PGP SIGNATURE-----

--Sig_/cNqRoBvw4KG4i_EpWmSEq23--


--===============7629406347325571106==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7629406347325571106==--

