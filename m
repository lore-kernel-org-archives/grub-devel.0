Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q9z3u-0000kI-9U
	for mharc-grub-devel@gnu.org; Thu, 15 Jun 2023 22:19:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1q9z3r-0000jy-Md
 for grub-devel@gnu.org; Thu, 15 Jun 2023 22:19:39 -0400
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1q9z3n-0006dg-Fu
 for grub-devel@gnu.org; Thu, 15 Jun 2023 22:19:39 -0400
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-310e6e6a8d4so64907f8f.2
 for <grub-devel@gnu.org>; Thu, 15 Jun 2023 19:19:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1686881969; x=1689473969;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=feepOQgvB4fnL8elaxVohMT4nnmc8TC8Bav+eBP3sro=;
 b=VB2qmn5tyRnhJ81kXiJ5g/3zmglQ33uvcIol35jREvzjvBBDWIFCAstgal9ARvSwl4
 Uw4o7cZeGRCjIUHucoIOONBlDFpxo0P24tk6P1+vMvFyz/mt91gmQ9xlOPk3ZftU0ll/
 DyEBNDXCmWNAw0y6vdtd2+d2hVHYbTHkFMzFt0JBpdjQCtU5BuufF6aqLJF8narZH5ug
 fwlSBbBc1K9OOGrFe2XXGaLB9qkBwko/59TXLJU0IuqO5qhXwhYzgG2LfF6cDHfPtql1
 8GDe2orYJ6ommMAmkjKPVZtttemJoJ9dZb7++qn28eQdk0zPM4qAQtzSoPxA4o0R8TQt
 jPOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1686881969; x=1689473969;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=feepOQgvB4fnL8elaxVohMT4nnmc8TC8Bav+eBP3sro=;
 b=kZY14VlLdTTtR4xUnLJCfvx0VPM+ZQWiF6iRcIIfSlZtObUdMOYymj4U2efx8fzlLf
 +RfCjV3etTpqB9/hHLTla5iOjAVkKWvFGF6pIxvNWqFT8tq/2BlarUbu7SJ2Ysnv2mQ+
 JBI2+R4+DqJRz9SAx8mo6NyJiVGArpM6MDeu7clEXzVToET9VhMvgm+3fOb/NPV9FcCW
 ENX2y8Bi1XChPSd6gH54LgNKIuE7npgg5fgQIG3txdLVAdUWeh2A1IbfuiC/ShnSfVdX
 2bADiP8vFS7S3+LF/I6robTueH7iPmerEevmRD0TCSdX2qKKvhZKUVekgyrjxRkb2auk
 IT0A==
X-Gm-Message-State: AC+VfDwYbdE1UP7rf1d8ghuCsu2Jhb+RMC6e247ZZqBzd/uB27f6lCyQ
 oJXZfYichzf4M5/8aPmNUIs=
X-Google-Smtp-Source: ACHHUZ7mof7ukFlE8jfbyJFG1vsbmF8vTxC4Mx7tXQtcRHAiXqutTdg6n+QdOQ4MPtgH4z6q6qC0YA==
X-Received: by 2002:adf:f5c8:0:b0:30f:c42d:da4f with SMTP id
 k8-20020adff5c8000000b0030fc42dda4fmr257043wrp.46.1686881969184; 
 Thu, 15 Jun 2023 19:19:29 -0700 (PDT)
Received: from dj3ntoo (220.sub-97-147-16.myvzw.com. [97.147.16.220])
 by smtp.gmail.com with ESMTPSA id
 m7-20020a056000008700b0030fa166d8a1sm19828025wrx.34.2023.06.15.19.19.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Jun 2023 19:19:28 -0700 (PDT)
Date: Thu, 15 Jun 2023 21:19:23 -0500
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org
Subject: Re: [PATCH v3] docs: Add debugging chapter to development
 documentation
Message-ID: <ZIvGq2R5mr_njOGa@dj3ntoo>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org
References: <20230606054839.212197-1-development@efficientek.com>
 <ZIquBbQsf53q6NYb@dj3ntoo>
 <20230615110609.63hpjjf3kzfp3nye@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="Yw61qZKqz62dd6fj"
Content-Disposition: inline
In-Reply-To: <20230615110609.63hpjjf3kzfp3nye@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-wr1-x42c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 16 Jun 2023 02:19:39 -0000


--Yw61qZKqz62dd6fj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Jun 15, 2023 at 13:06:09 +0200, Daniel Kiper wrote:
> On Thu, Jun 15, 2023 at 01:21:57AM -0500, Oskari Pirhonen wrote:
> > Oops, apologies for the late reply. Reading through it again, I found a
> > few more small nits:
>=20
> Right now patch is in the git repo. If you want to improve that part of
> doc please send a fix to grub-devel and CC interested folks.
>=20
> Daniel

Can do.

- Oskari

--Yw61qZKqz62dd6fj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQQfOU+JeXjo4uxN6vCp8he9GGIfEQUCZIvGpgAKCRCp8he9GGIf
EcfbAP9u4KLJtimVf0KMC5nIYnuNT089BoNAc/oifQsnkcE0vAD/WXmCdw534vcZ
KmXVx45H490kaQ9ILFEKAAJIQVY7aAU=
=kPxa
-----END PGP SIGNATURE-----

--Yw61qZKqz62dd6fj--

