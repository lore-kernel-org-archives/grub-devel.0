Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 599AC10BA426
	for <grub-devel@archiver.kernel.org>; Fri, 27 Mar 2026 05:30:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w5zla-0008CI-QX; Fri, 27 Mar 2026 01:29:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1w5zlY-0008Bl-Lp
 for grub-devel@gnu.org; Fri, 27 Mar 2026 01:29:52 -0400
Received: from mail-oi1-x22b.google.com ([2607:f8b0:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1w5zlX-00046A-1m
 for grub-devel@gnu.org; Fri, 27 Mar 2026 01:29:52 -0400
Received: by mail-oi1-x22b.google.com with SMTP id
 5614622812f47-466db7418b6so57411b6e.2
 for <grub-devel@gnu.org>; Thu, 26 Mar 2026 22:29:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20251104; t=1774589389; x=1775194189; darn=gnu.org;
 h=mime-version:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=5vydosDW8N8LQqG4o5gP02+/VNrYP/xRvvC8LBheAd4=;
 b=eYldYm1n8FzDy1pzmGg68IVSVk+kAqGKpyrurog4wcsCEBaOh7ljVsVgNTZKZsNCJ6
 xuRRtN0zfJDdSR+odMYJHlnTs7G1WqC9M+nyePZSzNkUhywqUIh6AQd1/0XJfZBM0O3C
 9H+a19497kgRXLwVoV/V3UekDTnp3EDZaVfEcsBA+A3h5F51nLwBVqZiAlQ7c7Z6dwMv
 TDA1cT36/qBOjFBj4aSWT7kNCkPDOmKVANFj8vH1LeXLoWavLiShXEzkJzlqQhVqf4oz
 bAH3j0AwKhz5niYnXVesi5VTzHLPU+Js4SyQbxP+XNMEDHGpAr44gHsLEPQXYpruNP4e
 npcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1774589389; x=1775194189;
 h=mime-version:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=5vydosDW8N8LQqG4o5gP02+/VNrYP/xRvvC8LBheAd4=;
 b=P3rCdXLYibaIStbKscw7DnC1jR5jJ73PBXB1Q6BWgF8qm2/ykwSsebPfM94Gjo01Ny
 yzwvOaF72kBCvnj6vlD0IeQ2QnU2Yomx9Qp4qKuelvMVOqwYdWeJg8ZdbzC6CbUNv71T
 kQxeCvjVJvaj885QF12cM9XoVdR7xQnuZpbauyCFubspysEJMUV5kiy3Qcg4wnBoMo9u
 WTz8RyVIB11zOXpBeVOb07ti2ORA+DPi3dQ2oZS8Xz0eVxCP8yWs5jIXqfapM86E/7GI
 Nd05q9hqiKA7S7GyM8/Rn+t+KHLZ5/SYWBQwGupOEaiYfcYu/g7RdmeHy4k+YkhM3Vg/
 QA0g==
X-Gm-Message-State: AOJu0Ywv9vmCeqnGpUQijrVnU8FQAtfGjHZRMadKGb6be2jfBLycF3lF
 x7Qj9zXwzjsorZimC474CauZ59qD6MJsLvhY/jQ7bcb+eqFBegiVvL8N
X-Gm-Gg: ATEYQzzQzLGe5uAXYNl5MFf5hMRMxlWQmEFNrL1lCzRCFzV/Ym1eqHWFuhaolZXfuEk
 lLMhvLD9z+0XKZiPoCzqhHEBQR256BbG4NC+j+kTm9CjLSivgjbubcNj3L7Ye6xUFG5N8ePTAKH
 ByrcqS84HEF0srfwuC8AlitSn//+7/UFeIScZHUBQgQTere5QWkmnR5TT01fOLBTvLbRPYSZBrZ
 cdXCcgRHdBgtnU3WJUvL8rsIIwZj7gsf7c0ypT9Ywt2+l+W6oucrqf/8duYAYchE4ZzIRc7C7Du
 RL8OLI2L2DFa4mTX++O19OkfjztKnMKOxbmzs/wBYKHqwSEo+jyeC6jTKzKzJ6ukl/FSdc89cPm
 bW4Ln/2+vIMTw45dd8OgxoyviFGtx6m4ixpMFME8K20ME0kgjWXdbiLVnKL4w6UuzNQKTwJples
 jfowUU1Gicn+VVFffNS1mlSCfFNAiJ+a9awerAyheU2QG59aT3CD4=
X-Received: by 2002:a05:6808:220d:b0:467:2509:c1bd with SMTP id
 5614622812f47-46a8a4115d3mr377305b6e.2.1774589389358; 
 Thu, 26 Mar 2026 22:29:49 -0700 (PDT)
Received: from localhost ([172.58.57.168]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-46a7099df08sm3010803b6e.15.2026.03.26.22.29.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 26 Mar 2026 22:29:49 -0700 (PDT)
Date: Fri, 27 Mar 2026 01:29:44 -0400
From: Aaron Rainbolt <arraybolt3@gmail.com>
To: mlewando@redhat.com
Cc: grub-devel@gnu.org
Subject: Re: GRUB repository moved to freedesktop
Message-ID: <20260327012759.21b09e38@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.51; x86_64-redhat-linux-gnu)
In-Reply-To: CA+tGYp7ijT6xv_ufj1vcDfjATSnGu9Q9tM+B4SJg9+A1WQbqGg@mail.gmail.com
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::22b;
 envelope-from=arraybolt3@gmail.com; helo=mail-oi1-x22b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============4634158965927949137=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4634158965927949137==
Content-Type: multipart/signed; boundary="Sig_/NupH98QilCvnoi6yk1ifwV_";
 protocol="application/pgp-signature"; micalg=pgp-sha512

--Sig_/NupH98QilCvnoi6yk1ifwV_
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

> Effective immediately, you can open MRs on gitlab instead of sending
> patches here. We will continue to monitor this list for about a
> month, but encourage all GRUB contributors to use the new workflow
> instead.

Has the bug tracker moved to Freedesktop's GitLab as well, or should
mailing lists still be used for that? I assumed the bug tracker was the
right place now because "work items" weren't disabled, so I just used
the GitLab bugtracker a bit ago to file a bug/feature request that I
intend on implementing [1]. I'm not sure if that's where I should have
posted it though.

--
Aaron

[1] https://gitlab.freedesktop.org/gnu-grub/grub/-/work_items/4

--Sig_/NupH98QilCvnoi6yk1ifwV_
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iHUEARYKAB0WIQS8QsiCjFi4DcDBX+Q5rdye4jrrCAUCacYVyAAKCRA5rdye4jrr
CF0GAP9amxSdgzw0p62vWoJptY54PK2V19sQYRuKXmJSl82hIwEA/smTXJ2wjawk
4V6wbcI37PoA5l/kIy4+Zr8nQn+SrQc=
=E3M7
-----END PGP SIGNATURE-----

--Sig_/NupH98QilCvnoi6yk1ifwV_--


--===============4634158965927949137==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4634158965927949137==--

