Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C4B36C41513
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 09:04:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWYv8-0006cf-Vq; Thu, 17 Aug 2023 05:03:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qWYv7-0006cS-Fc
 for grub-devel@gnu.org; Thu, 17 Aug 2023 05:03:57 -0400
Received: from mo4-p01-ob.smtp.rzone.de ([85.215.255.51])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qWYv5-0005Bl-17
 for grub-devel@gnu.org; Thu, 17 Aug 2023 05:03:57 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1692263031; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=jtkmQTsZ5iJcWvO23OqPsXTldRlF/+fvLu6dMQmjLFVlcVp3ghBCwc1ummN//3I845
 HjC2t+vbXwzX/83UD69t1FC2hg4ez+2+Cdki1zEzPl9735uBWbDalQE5dMr/n2d46cZT
 RLWZVTNoy14Ols6qy7Kch2So7806R7I1kJLgC2x3hRnOUUo/QyWHvbz43aKIOU++zqLO
 KGpTARjnC189Yvl0qCl1ZURgz6TqoN8UykXXqmnSRheSug9bBommfSEXYlv2nlSdh7r7
 VyLHbG0Ihe/5CgjJ9FDRCKCSnoabishp2oIlhzTz6v3vyupq4BAAVLAGpEZDt6bEMPdK
 zzdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1692263031;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=yH5p6+eczXwc6JCTP8Tp/sd/e4q4yifQMZtYnKrIbOQ=;
 b=Wt/xEDyJpwAptT1d0p3riib18BKHXmN9+0CmEeVSz4ECWXrb5rGM4URITcl/xxAvMM
 NixH/TaCJRSNE6Oab5K95iMLY0oyOp+dFnZslprpgfw+oB8ij+mK2QgmcxWnQ83U1XMU
 E61Ot5tjRUGgh9rgshMJjVit+QZKuTSmmfRdRB2wX9PSNyZlHB7cywahdBxdl+jeBYGQ
 qRyOI125Jrm1RvmEWkU+YDW7W0L1CAhXWc0HlLfN1uo1SOi26U/AOAsST2VuzofrqaER
 eWdSO+NTvWJ6V++TMVgWtDE23ZQeQbS/JC5TsyFHbPJOP0IVak810UMrFAWHfDfZQ/ZM
 E+1g==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1692263031;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=yH5p6+eczXwc6JCTP8Tp/sd/e4q4yifQMZtYnKrIbOQ=;
 b=XfiIlcxgAfI1W0Db/NGWwsp45JE6UaV/ZTkjYgwy4hSr492IogqNeLUCJ4SKAKXTWA
 BnqeJ+ClcBzowSDnIpD0MMO1+bCgIvCOZsO4C/58Qqmop280/rkuAQOvUy2NeIRN9xH3
 a+c5s9qYRxlo7rTOOvbAcGyvbprUggTzw0UsUSMDRvX2P6+XJJBPE61jAmXoQ7FqG4BP
 VTn/uAesTsiOBn2wEJGjbPNFBG9I/b3bLqTc7B7e7KMz1yvySjFFB4aR3Fmbita/pgPa
 29eavPVym3iPbO0emlT2ej5Y6qK+SCvt2+lHDhFtAbtF2aQth8DF93KeXz1eBXasbTGk
 9lAQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1692263031;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=yH5p6+eczXwc6JCTP8Tp/sd/e4q4yifQMZtYnKrIbOQ=;
 b=iIh97ctrCeOuGUy7LxiwTgsPD2SRV0ceKJnfChbN1KPxfNjvvvLqd+qzj6o+o36sKz
 OftI9NvrDcwZKYQDLOBA==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR5W0GIOBLsFlYBLP6a70ck8itmkUBIgogr7HPCVw=="
Received: from sender by smtp.strato.de (RZmta 49.6.6 AUTH)
 with ESMTPSA id tf602fz7H93p39M
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Thu, 17 Aug 2023 11:03:51 +0200 (CEST)
Date: Thu, 17 Aug 2023 11:03:49 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Glenn Washburn <development@efficientek.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, The development of GNU GRUB
 <grub-devel@gnu.org>, xxc3ncoredxx@gmail.com
Subject: Re: [PATCH v3] docs: Add debugging chapter to development
 documentation
Message-ID: <20230817110349.779130b7.olaf@aepfle.de>
In-Reply-To: <20230816125348.7dd39630@crass-HP-ZBook-15-G2>
References: <20230606054839.212197-1-development@efficientek.com>
 <ZIquBbQsf53q6NYb@dj3ntoo>
 <20230615110609.63hpjjf3kzfp3nye@tomti.i.net-space.pl>
 <20230815101407.6123b042.olaf@aepfle.de>
 <20230815123129.57bc8207@crass-HP-ZBook-15-G2>
 <20230815223708.779e712d.olaf@aepfle.de>
 <20230816002928.2035689d@crass-HP-ZBook-15-G2>
 <20230816104140.293419ad.olaf@aepfle.de>
 <20230816125348.7dd39630@crass-HP-ZBook-15-G2>
X-Mailer: Claws Mail 20230724T063118.58ae3d58 hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Received-SPF: none client-ip=85.215.255.51; envelope-from=olaf@aepfle.de;
 helo=mo4-p01-ob.smtp.rzone.de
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
Content-Type: multipart/mixed; boundary="===============1019995568949496361=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1019995568949496361==
Content-Type: multipart/signed; boundary="Sig_/s_1naAVl7jC_FXVqF8JhvIK";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/s_1naAVl7jC_FXVqF8JhvIK
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Wed, 16 Aug 2023 12:53:48 -0500 Glenn Washburn <development@efficientek.com=
>:

> I specifically wanted these two sections to be subsections of
> x86_64-efi and not at the same level as i386-pc, hence why I have them
> as subsections. I suspect that the issue could be fixed by adding a
> @menu in the x86_64-efi section with these two lines. I didn't really
> want a menu there, but I'm fine with it if it fixes it for you.

Yeah, this is my understanding as well.

Now that I have found a way to avoid building the info files,
this change is not required from my perspective.


Olaf

--Sig_/s_1naAVl7jC_FXVqF8JhvIK
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmTd4nUACgkQ86SN7mm1
DoDWkhAAkBnJi4F6AHccsoSK+68SPM0sg3fHNENeoF5I9Y+NO8qHI9Tc2XjKvomo
jh06VSEzRhG9zBFCGkX0RvjwLimmFHCf6xc1uWqCoR44Obq98Mpy7l0aulDLwCYW
D+x3l8KM7r1h+MwcK+6CrTbRFza1Af9q6y/IkZs3ZtQn7yfZiWmS8cW8DnqYGRkv
A/B4rIDqYhiArU9bA9EmXpP+zYAx7uzFM6ii7uGhzeI3vLJyPAaHknsHBYN5ZLOp
GXElkZyddzAYmosVHsC5g8mlPKoQ/ymKNJ8fsyRenyAc8B++PeoMwxxlR7gjXmpQ
TH8Msx3Nq7Oazfg2k9Yihk9WkkWGI0wVWxJqjKxv50Z0N+j736eAy5GrzuELq1b2
kfPoiucsDdZtBauMZS9+2pnSkur5v9jV2GfcMaCNmkawGZaQ78uI3CElC3uCxtr9
A4+hlHJPau/KHMQxLv7M38X+QKwQbLgq3TKUGcT7hovcsFB57pW9IAomsEiyWz5O
deTr5C5zq32tKO/+pFxCF/zWhy8ydwql1fJX9JMiqnRslttDCO0CPCx7qUpNrMfm
w06MwyZ211OWgN9QxWnW1ZGMadS9MQW/lwKtkkT6Fye+KUHPe/AUcRlspErKaFdg
2I9jX4S2I4EKdz/5Ub8Ks1aYuoIWb9dsMvVSkzdrg4W6O+QC4hs=
=GwN8
-----END PGP SIGNATURE-----

--Sig_/s_1naAVl7jC_FXVqF8JhvIK--


--===============1019995568949496361==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1019995568949496361==--

