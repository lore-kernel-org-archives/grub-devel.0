Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qRlWN-0000IZ-W5
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2023 23:30:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qRlWM-0000II-JK
 for grub-devel@gnu.org; Thu, 03 Aug 2023 23:30:34 -0400
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qRlWL-0005vR-5F
 for grub-devel@gnu.org; Thu, 03 Aug 2023 23:30:34 -0400
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-3fbc63c2e84so16853185e9.3
 for <grub-devel@gnu.org>; Thu, 03 Aug 2023 20:30:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1691119831; x=1691724631;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=rSrtUZgzrNxeWUTScxp/PMcVGCQ7BSPBJF1l50b3ZI8=;
 b=K1F8SYDTJ2U9eqW6tsaB3UPZRxf5u754StsiRTtb+e64QyGtl1mVTEvtW4YXCs3Dfy
 GEX+OAdFbqy4bktXTjulthTrKwsnuT2ZFENgIq5ynK9jt9uR7rpU2u92rxI1Q8MUCrwz
 jDX3rsnbc6uj6qplNVMxJhrpmX/M02A5gBXI+aA+ZRfkwW6YK60cG/uQMyQHB1NSonwC
 Pi9OOVi5zmyZbMaIdNUz1aOvncJ+Kq8U+/YDwlz9QfxvsvTCQ5HpToRMlZgOGFdjthuk
 CpPl8I0UgjjjcHl/kUX11SzfRC4YyAZZgIrY0KuEqVnJPqSnrGU66aygiST/d6wZhX0d
 zVmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691119831; x=1691724631;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=rSrtUZgzrNxeWUTScxp/PMcVGCQ7BSPBJF1l50b3ZI8=;
 b=DnRCTU1rqv82KNSxOTiwZ2Xha/5hnO4jjMnnRPBZKXpY+zzDSdqusRX9ZhRJsAJNQ0
 0qJo34/GSgxn9tlnL4NEJNROoZWsArvWezKV4XUta+QmKaKsCf7IktU5tZ/TwcTP9Pau
 OiS8gApp41J4SZsoyzEjXLymaQP0s0KS14GWG+zUogmjFcYCfxrNTjuZlVNBPGhCHS3p
 MBRIsJDsmBkrQBGAm92796zxQeNiMIGycLbCJRjrwc04eODzlntrls0e4zR2RshvtCmn
 Yh/P8JYTXajDb3g8KX0K0gwzmSlPdjKucbdu8VEO3358xVOyjt+Cz4TvdFW2m3GcC/Kv
 z2aQ==
X-Gm-Message-State: AOJu0YwoHMnEM+2dVKMvlvFpi8TIInvbhSFJh6azPF0GVPHsueKc7bMD
 4S6lJ+pkQ7mS9apuckzEUzw=
X-Google-Smtp-Source: AGHT+IGXB+sDblknCT1JVvQPYQeu9CYNDi2iltkcW5LtL3bwxHqnQgBROIdVSwd/l67Xq/PrWjif7A==
X-Received: by 2002:a5d:46c9:0:b0:314:3fc0:ba82 with SMTP id
 g9-20020a5d46c9000000b003143fc0ba82mr311136wrs.37.1691119830735; 
 Thu, 03 Aug 2023 20:30:30 -0700 (PDT)
Received: from dj3ntoo (140.sub-75-226-201.myvzw.com. [75.226.201.140])
 by smtp.gmail.com with ESMTPSA id
 l8-20020a05600012c800b003112f836d4esm1311888wrx.85.2023.08.03.20.30.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Aug 2023 20:30:29 -0700 (PDT)
Date: Thu, 3 Aug 2023 22:30:23 -0500
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: Glenn Washburn <development@efficientek.com>
Cc: helpdesk@kernel.org, grub-devel@gnu.org
Subject: Re: Adding grub-devel@gnu.org to lore.kernel.org
Message-ID: <ZMxwz5EbwMtWnRXa@dj3ntoo>
Mail-Followup-To: Glenn Washburn <development@efficientek.com>,
 helpdesk@kernel.org, grub-devel@gnu.org
References: <20230802215929.5d911c10@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="NWOI/DKOWeOLQeKz"
Content-Disposition: inline
In-Reply-To: <20230802215929.5d911c10@crass-HP-ZBook-15-G2>
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-wm1-x32d.google.com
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
X-List-Received-Date: Fri, 04 Aug 2023 03:30:34 -0000


--NWOI/DKOWeOLQeKz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Aug 02, 2023 at 21:59:29 -0500, Glenn Washburn wrote:
> It would be great to have grub-devel@gnu.org added to lore.kernel.org.

Yes please!

Viewing threads on lore is a much better experience than the current
mailman web archive.

- Oskari

--NWOI/DKOWeOLQeKz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQQfOU+JeXjo4uxN6vCp8he9GGIfEQUCZMxwywAKCRCp8he9GGIf
ESOMAP9A4tj/3Rb36BvpRQp0xYyNOwpLoKv/0K4nz1jL69X1zAD/WiqDfBsp3dIQ
8eiOYvGs5mc3tndLtoOWz+rnvbrs/A4=
=EenZ
-----END PGP SIGNATURE-----

--NWOI/DKOWeOLQeKz--

