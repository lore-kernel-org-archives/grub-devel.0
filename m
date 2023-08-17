Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6FA8FEB64DD
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 09:01:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWYsc-0005D5-LT; Thu, 17 Aug 2023 05:01:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qWYs9-0004uH-Cq
 for grub-devel@gnu.org; Thu, 17 Aug 2023 05:01:15 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([85.215.255.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qWYs6-0003SO-Nt
 for grub-devel@gnu.org; Thu, 17 Aug 2023 05:00:53 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1692262846; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=sGqc86WkP03ULM9eLcq4sSmFoj4qbXEKcbcuJ88A907614NrZoVRs6TpGAwC+Y39gs
 XZdjehUbPl0yOCzrp0XpdTec/GDzx8QjZkGH9SxtcvdA8jFQNlzT7H1FbQCx2TQV0dGW
 i7rP4y3fCWPT0UCRE2Ww/0WBPZUm95C9fz16+qc7PXlpm2ZX34+Td1fVAaiZP6EVgKsE
 GUq4HMqel2lbdFUuMWsc10IHuoIoXpM4yKdIDJkHNErxX3940gwDcYx/wxTDBkxBli2g
 ZSZEMC/eXMR4an8UsufnKKYn7VbBku2jneMIgr8kxaiEhxCubqCPdFYhNo46Bf5HQmCs
 7Kog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1692262846;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=EO73Yp5bSAqXoTbZBPX9LB6yS9c6mcAY+nS2PwTpKRY=;
 b=GYRFWAy7dVMfM/FzvS8q2/ZEVgHMbbfB6yVdlNd419hCjTcXDiCbYALTYsu3eQyYvI
 HM1lHZswyKdo1gm4E7w0yKojmg4zzyYsXB5Ui5WSx0TDwiLTwGFDhObCgfDDmknSv6mt
 VV7pA3mpIm6jILaRsxCyvI6qqCrMWV5VDddHrQlh8j4w2be93y6IB/nEZXr0AJJZZjZA
 6YzBG3f9B1sbwKA1TqsdFjnorupNR+SSd+k3KYAV21+qEK7/k3nHsW6exsNoiBeSOPzP
 sOU78dx5OgTKq/Ihx5DAd8/oD4/St+H3750aBrfOSvdEzf0eIk7QxCU5riXD6GqGNWAS
 pB5Q==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1692262846;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=EO73Yp5bSAqXoTbZBPX9LB6yS9c6mcAY+nS2PwTpKRY=;
 b=P8XkHDXxn/8OlkcJ0wTWZ2KrLVRJbraYPNVM5UbMWspbkn1wEjT05tgGeOGoBfr6Av
 b+ELKUksgkxlMiRpbDcGWe+uZchNgRizPHizFwPYOjRdHh4x8WJyYb83BxM31b02FxAw
 kL9v6hHUJu4MseRX9zIFliJlWVxOVnjg/Q57tAaasiT6TJ2xjFTqEjko3KvCTw4DjSLB
 Bj4y486L5OBlsRzpbd3qD5QADWsVpIu3Ez5gFB+X38KAwfdWXy4mXUGEgWbVPVDAOsMg
 fUzmx7kNeQ9MBlrwxQCK9OUZbBbJSM8BjRSp+wsPI7lfxxLTcOUo2p3Atl5OGyJGmFmx
 4gqQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1692262846;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=EO73Yp5bSAqXoTbZBPX9LB6yS9c6mcAY+nS2PwTpKRY=;
 b=RZhvx5WNJXtxix9p6qAekuCfz/xixFu1Yvr5KuEPNghGi/PnUCWaveZKyYGOeF6b79
 UMWqED/86BZe+njsJKCQ==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR5W0GIOBLsFlYBLP6a70ck8itmkUBIgogr7HPCVw=="
Received: from sender by smtp.strato.de (RZmta 49.6.6 AUTH)
 with ESMTPSA id tf602fz7H90k38G
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Thu, 17 Aug 2023 11:00:46 +0200 (CEST)
Date: Thu, 17 Aug 2023 11:00:44 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v1] readd build dependency for startup_raw.S
Message-ID: <20230817110044.238d7c1a.olaf@aepfle.de>
In-Reply-To: <20230816143343.324debe3@crass-HP-ZBook-15-G2>
References: <20230816095501.18368-1-olaf@aepfle.de>
 <20230816143343.324debe3@crass-HP-ZBook-15-G2>
X-Mailer: Claws Mail 20230724T063118.58ae3d58 hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Received-SPF: none client-ip=85.215.255.20; envelope-from=olaf@aepfle.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
Content-Type: multipart/mixed; boundary="===============7790144517703168724=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7790144517703168724==
Content-Type: multipart/signed; boundary="Sig_/fixa6bKnxzrY7oJUORm5oNN";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/fixa6bKnxzrY7oJUORm5oNN
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Wed, 16 Aug 2023 14:33:43 -0500 Glenn Washburn <development@efficientek.com=
>:

> There's an extra 'd' in read in the subject line.

Perhaps there is a better phrase to describe the act of adding something ba=
ck?

> I don't see this error when building any of the targets that I test.

It is the result of my attempt to build just the required binaries, without=
 docs.
I came up with this:
  git clean -dffx
  bash bootstrap
  mkdir .b
  cd .b
  ../configure [options]
  make check
  make -C grub-core install-platformDATA install-platformPROGRAMS

But thinking further about it, and as others have noted, the real fix would
be to wade through all targets and express their dependencies properly.

So, please disregard this change.


Olaf

--Sig_/fixa6bKnxzrY7oJUORm5oNN
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmTd4bwACgkQ86SN7mm1
DoA+XxAAiLnLQLaiUQ3n5AkunNHIEMFmac8DvpliRTRVYIREmZRP5ho9GW0mhhrb
ND+MuL5tMv2hW/v4MWpZphCYeEgWaqtZi5NaKC25x554kM7XgVBtMoQvrvbF10iu
lWiNNwoNQmru1tRzFYc26SY2mL98yhoRjswbEA/265aFIQla0j1pNTRR3uR4jrfz
jxpH2ZNrcpEDeRe6gMxZ0v4KscacRf2p8qUTBYmIrHFQzeBRm/EVZfFSBQ1BtIBc
uSfckjyGdOyHT/QnNDLRfK71EwVhsGINmoaRuSW6kYLQ7mHgcuqyRa443Vip0lAD
udZ5fISPH4+TpszoWQiMvdSrVdHU333wGQeI9hQq6as5Kv3WYAthnyK+zYA4mGM8
HhuXiJtndZvDL4K5pA7+9ZUd6zoy2z8duGHttcQwHrqZcKoNW64Vtcdni+SURkQ1
HkFLmGqsZQ5LFSLpKW2XgLy++ffYrYlBLTC44lIUS242WNED9iEGcAj33wtD7/TG
bOUczNZ/KUE66T3rCZKTS3cDeUc4cg8UMHfAe+9ZdQZAP1c6GzuRAdy3zHe45A2P
DxssC8jTqQLCF+H+zNvL8784wtQ1g6UR6QUSRjc+JRTfE7dKv3e3+oYfoB/cJuOA
3jWuhuSQZvY0x6/oJALP5E/4m65yOwrKQ0Gk9tOffrbz+bLkOA0=
=UdhT
-----END PGP SIGNATURE-----

--Sig_/fixa6bKnxzrY7oJUORm5oNN--


--===============7790144517703168724==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7790144517703168724==--

