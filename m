Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D022AEB64DD
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 20:32:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVeE7-0005tD-93; Mon, 14 Aug 2023 16:31:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qVeDb-0005r2-1g
 for grub-devel@gnu.org; Mon, 14 Aug 2023 16:31:16 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([85.215.255.23])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qVeDW-0003gG-Ox
 for grub-devel@gnu.org; Mon, 14 Aug 2023 16:31:13 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1692045066; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=YVOClTS93T4qXMdqXi89kNatIlnGP4S5130I6ekVuiTVW2DB4DbwQM0X7t3lFGldjh
 QFy2XZxBmiVZAPrcahLYC8DZj7ZPVfvf6KllEU+fkTEZqA62FKbx4w05WpUZYjnYG215
 xcb4CTOb8vukNhfFaVx+9pUVo5+mrg7Bl2CP7YszwNcS6g2JPa/JZFNgOIWjP6430b6G
 SBxFe1xWmRJrpIEi9ISsccCqtMUoSoGSiXdhIZI+5LWJV+H6RtNuJp5Sbew+vo5qW/TD
 dFsGGPBrXTpLwvHtPjvRxa9oZrbewqH5rvywQX0k7RMQi880f1m/F6d4Q7rFEkHrdSov
 jU6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1692045066;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:To:From:Date:Cc:Date:From:
 Subject:Sender;
 bh=krQAPobkb2Fb5gmAQv86lbp9wM8vWQv89UE4DZuCphA=;
 b=P2PxK9EFo3Zze/PzYFM7rrctbI4G77kiE0wCLnOpYu+9y2V9WHWoAu5ROZkUq3xj6e
 zf40Uzj8Aj6uNwP+yUIuUBdF3x9DfVM6dhgSl2pNTS4jh1m/26C1NyoYPQ7FiVRqpLAJ
 fAtzF2WnhbhPi4/YYa3YkhQsVQ02Inlp+XCtiSiKOmgbQYHCGM4jmRrJdOrcIQEjWeZY
 AbK8UOJWaODdi/wJxVgfyK5bVYtWceGRIQ2nrxaezgJvl+pq/wzBEtlkjperIvgzjrAy
 YTaFY6cVN/8nOQhRTBGuJD/S+SdCX1Cqp2RHKPqmCKR/hXN7e5HRtwnYYZqw95DKj9Sj
 /ckw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1692045066;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:To:From:Date:Cc:Date:From:
 Subject:Sender;
 bh=krQAPobkb2Fb5gmAQv86lbp9wM8vWQv89UE4DZuCphA=;
 b=snUWmCS+yX6pz6FYyVwrxO2qprK/eY5UqQEfNqlqHibrLHcoW0joE2RviQUQDdhBCN
 0SqZQdtZSeK4bcT+G6d92mAZGtX5DWg5VlW0izfSYw+JWAjxkHRMIr0NcYWEWEG+Lrqx
 b7rm/FlmJ53CCX4q7uJ6dadaIV429XThB6D1/mbULMSDLrQJJ93xzLP1jVXa0U3EFfx7
 K0LZisSyceuY5b9sdLhdF14gN9o5V8h6nFjCseDtI2q3/OBLT7Pyy+D1ArcXLDQuMMBE
 YN29DuUGx0WZY1wToebgjpf/+YMouF4iHvkXcphiUKchqj3HLfdr81SHeRXaiSeK2LZR
 dpsQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1692045066;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:To:From:Date:Cc:Date:From:
 Subject:Sender;
 bh=krQAPobkb2Fb5gmAQv86lbp9wM8vWQv89UE4DZuCphA=;
 b=ZjNMFXaBE1EElNsU9mJfON+bodlS2J1iE7UTCPjTF9LG4h3Q2Ux0tiUmpxupKu98aE
 6KgjY28XSTvSW1KiLxAA==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR5W0GIOBLsFlYBLP6a70ck8itmkUBIgogr7HPCVw=="
Received: from sender by smtp.strato.de (RZmta 49.6.6 AUTH)
 with ESMTPSA id jd2f5az7EKV6BOP
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate) for <grub-devel@gnu.org>;
 Mon, 14 Aug 2023 22:31:06 +0200 (CEST)
Date: Mon, 14 Aug 2023 22:30:55 +0200
From: Olaf Hering <olaf@aepfle.de>
To: grub-devel@gnu.org
Subject: Re: GRUB 2.12~rc1 released
Message-ID: <20230814223055.286a832e.olaf@aepfle.de>
In-Reply-To: <ZKwzVDESj5DM63Ba@tomti.i.net-space.pl>
References: <ZKwzVDESj5DM63Ba@tomti.i.net-space.pl>
X-Mailer: Claws Mail 20230724T063118.58ae3d58 hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Received-SPF: none client-ip=85.215.255.23; envelope-from=olaf@aepfle.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============1036755303568310370=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1036755303568310370==
Content-Type: multipart/signed; boundary="Sig_/DhJKPXcN1omQn6ccPK5Xq3R";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/DhJKPXcN1omQn6ccPK5Xq3R
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Mon, 10 Jul 2023 18:35:50 +0200 Daniel Kiper <daniel.kiper@oracle.com>:

> Please test this release candidate. If we do not spot major issues we are=
 going
> to release 2.12 in a month or so.

A regression in building the documentation was introduced between=20
e67a551a4..857af0e17:

https://lists.gnu.org/archive/html/bug-grub/2023-06/msg00006.html


Olaf

--Sig_/DhJKPXcN1omQn6ccPK5Xq3R
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIyBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmTajv8ACgkQ86SN7mm1
DoDqFg/4mooBb7RO8wrVr2csuDlQkD2vbNQOTdq8sME2/EDtamK4NGIQnw3+caIw
r8kMChTrXVWGpWMnDZIviVq0+/d/w7eo2iLZkAlv0X0DT4geNvGLMD+bxDaazG5h
ak7S+UN0g2q1MfSQw+DAKGz4gRziEM0WBDRLTXqEQdnE2sSNnoabJruxmniNcqbU
aWXKft4ES45KpgbWX9STteWbvlyNpjBBHQ9OhAkCzkGyZ/89plgIaZWHveN6o/Ml
TnmjAw80GAAj2pYyknNiYSV17TsLdFnVcqQk2jdGo/QcYQMbUzFtHZs5HIxYAYTz
JygRv+vEHtteuEVfcVErZo7FAcZYS6k49MjAke/YBZoqSI/LbtldWrk9uD5noDfL
uniXGIXnbTRU8NS1J+4AvgIKQw5V9rRo5ZZ2gF6hcknDc9AncOi+daYqWmKI3Q0A
3ciAC2AGPxuFfIQ7OAgNOsfBxNMlXIqpsDMmlyBLrqpSuiHRFzDAiLCqvRfT94YE
FOZhjEnj1QKQ8LW00G9lKmRyhMvJ1tCoWcnPL9J5bW7Ym/fMibnuS9vQxLqOOp8R
09hwJGFZMKtKi/w+6j/8S88LPCKhzu8tbmSbgIu+3ggBwNwfDILwWSE1A58ewxh+
Q5j3RABPahKDfrhOqUl5AGR89BuSU8tB/ztN1frsiHHrEmno1A==
=pepM
-----END PGP SIGNATURE-----

--Sig_/DhJKPXcN1omQn6ccPK5Xq3R--


--===============1036755303568310370==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1036755303568310370==--

