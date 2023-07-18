Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qLcBU-0002uK-SN
	for mharc-grub-devel@gnu.org; Tue, 18 Jul 2023 00:19:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qLcBS-0002tz-SR
 for grub-devel@gnu.org; Tue, 18 Jul 2023 00:19:34 -0400
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qLcBR-0007RL-7d
 for grub-devel@gnu.org; Tue, 18 Jul 2023 00:19:34 -0400
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-992b2249d82so738393766b.1
 for <grub-devel@gnu.org>; Mon, 17 Jul 2023 21:19:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1689653970; x=1692245970;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=4Gx+4mab+HZM6IYgwhhtg10QW7/5FlrSJ3DTS9/F2hc=;
 b=Cn8gNfwUakf5DbyYMdCYuyliU5Bjc2Sw/6qSEHA3fy3c1d2Gk5jBNg8X8P4SolfOMK
 /uIdGHhPScBH1idoMVv7pLRomPEdlzs6k5uHHIhNh0yVwmxi93FGepkCLGFYB5opp7WV
 Wgxzq3fLz8I3SfoHgu3UlkjmCCrNctt/rcwV/F0pK2fOhsj0BEt0wBvPCcwAm9BAoXav
 HPHludgGjnQVDKqQMLUhldKMpWbdjoF7V/+gxcP5e5LF6Jj9qJWas61f/d27hii4P7Kn
 4fqDvWjKiJ8j34Yu85icChjfLH/Trg0K5CEfd7k1NVG8SV4v6xMmgNMykVSF5L51kuKk
 BnyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689653970; x=1692245970;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=4Gx+4mab+HZM6IYgwhhtg10QW7/5FlrSJ3DTS9/F2hc=;
 b=LAYn64SYW8U+R7prlPyVQvtkXRpQyY8e5T8QkpSBR6kXQeA6G4PGGsgPmAZVqAE3xc
 7SPKBOaG2mCiBR1pAlKLFgv0KtyNk/WDk5raLC4o8mpiYyY8yWTGWq1qG77vH6f1ZLYr
 nroORbVoMnRBzb3osdkqt69oRC3qPiBmFPeZcSdC6uttIT+eTrqG9q0S2H9iz8TGWAmE
 /bY3uxqJl+burIyOGbwHG0lVf2fr0U6xwTrxjudaqpr9qGpmJ/4lndrt6+pJ0jXBup+N
 zRyFsjfyuRs8codQIUWLMOwVGYjc6xNvFP1Y8VCxQDoSCH6XHc/qKKRPBfirlCkHRcTu
 fIVg==
X-Gm-Message-State: ABy/qLYf0+YFmvyE61JHWMCTK57phW7I7G5hnAPaEGIXaCfPPQxqhzrP
 sI67stSB3prX9se9f/dH2upwnnX4sMpNvg==
X-Google-Smtp-Source: APBJJlEi9dycA+FFhpc0Ivmlt7A01Hf8ifSS6qOkVKFBYYt0RckePkhovExJ1yJ/K43vKgacQ7t8KQ==
X-Received: by 2002:a17:907:7709:b0:94f:3521:394 with SMTP id
 kw9-20020a170907770900b0094f35210394mr10662087ejc.51.1689653970000; 
 Mon, 17 Jul 2023 21:19:30 -0700 (PDT)
Received: from dj3ntoo (140.sub-75-226-201.myvzw.com. [75.226.201.140])
 by smtp.gmail.com with ESMTPSA id
 o20-20020a170906359400b009932337747esm470328ejb.86.2023.07.17.21.19.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Jul 2023 21:19:29 -0700 (PDT)
Date: Mon, 17 Jul 2023 23:19:23 -0500
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: Glenn Washburn <development@efficientek.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: backtrace command broken on x86_64-efi in QEMU
Message-ID: <ZLYSy-wm6qhKFgCy@dj3ntoo>
Mail-Followup-To: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
References: <20230717160709.768f2396@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="a1B8w2qAC1AIBDX4"
Content-Disposition: inline
In-Reply-To: <20230717160709.768f2396@crass-HP-ZBook-15-G2>
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-ej1-x62a.google.com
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
X-List-Received-Date: Tue, 18 Jul 2023 04:19:35 -0000


--a1B8w2qAC1AIBDX4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Jul 17, 2023 at 16:07:09 -0500, Glenn Washburn wrote:
> I haven't run this on real hardware, but I would guess it would exhibit
> the same behavior. Here's the output I get:
>=20
> grub> insmod backtrace
> grub> backtrace
> 0x41: 0x0 (0x0,0x0,0x0)
> Invalid stack frame at 0x41 (0xc00002)
>=20

I rebooted into the GRUB console on my machine and ran the same set of
commands. It seems to just hang. I left it for about 10 minutes before I
force rebooted.

Running 2.12~rc1 on x86_64-efi installed through Gentoo.

- Oskari

--a1B8w2qAC1AIBDX4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQQfOU+JeXjo4uxN6vCp8he9GGIfEQUCZLYSxwAKCRCp8he9GGIf
ETP8AP9KPPFoZUCUW9HDISSElp6XX0iTOhyrFlmjzzoVSgNUQAD/QGd1Tw6ysTIZ
20z+KsC4sxTDFnNIsXvrTmuO/VHzzAY=
=8KCf
-----END PGP SIGNATURE-----

--a1B8w2qAC1AIBDX4--

