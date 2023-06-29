Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEiD3-0007M3-1R
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 23:20:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qEiD1-0007Ls-MO
 for grub-devel@gnu.org; Wed, 28 Jun 2023 23:20:39 -0400
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qEiCz-0000vS-VH
 for grub-devel@gnu.org; Wed, 28 Jun 2023 23:20:39 -0400
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-3fa96fd7a04so2305515e9.2
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 20:20:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1688008836; x=1690600836;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=bYJr8MfCCuK2ehqzdt+uhtmVJ1pUHnZQWZjmjIIZevM=;
 b=b1vA+Qq++JLBtfbsyGNNkMSvWKJqistWMDSAsvzwNdr8jGAgK5N/YfQe5G5WpVeseL
 O42qNRa2oMRfnRFRqI6XuLHj4SxkINO52WOIweKQ9LlP3u/LPoVaC5K5PVYO8ZDA4U/w
 rLlI9VEeK5tDice8hLyjj9GPwcN7qfOGK+5gCfVXGBwammp+qikqYPDLm2dA4jEECRkI
 T2t8LHynKB6tt0K8ZXX9s5aStZm1aslkT38/vPn93Ieog88lN4MOA+8x6dmP59EURgqA
 z5P77rt9tg36+jSaHUv2EkOzQfa3IuSUnk5pBVTExO3V+DJUoIbQCgNmn2C13vn7RZRC
 2/ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688008836; x=1690600836;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=bYJr8MfCCuK2ehqzdt+uhtmVJ1pUHnZQWZjmjIIZevM=;
 b=Bg06xqDTtwWT9jOt+jh/vaXxGPx5xAWb3wP1yA2jXxx2Mic7pYHZ69u2IKzqQ6jSo5
 Cu0PTKuotn+B6nRGw5XQ+f7XCaxhNmpAo5x8aNGyKHuq7K9UHLaJcrq/8d7iwR1PEmnD
 gsb65j1PwP0nbSYnlQEAOPnCD66FoKChaxtoDSMRUSoKeNUt9HiUCLRV4tvoREkixsKC
 mzrO6ce/9Mm83DdNniSLb5zyrgBogiO7ctHa2g6dr2WOKuxL3F6WjFqU9HDywAciOp1L
 HCeDgyovGhpHA4lKUVJYqPxreGo+xp5dmOwtennq4b1lxBc+KGUJB+RxpB92RQ0+rnSJ
 NARw==
X-Gm-Message-State: AC+VfDycUjQy4S58S3PzGSvUV1zAStSXUlZYCWMmieW8IeoIuJ4ms3l4
 xzWnPy7a2STkI4Fe5V+p230=
X-Google-Smtp-Source: ACHHUZ6wZYZeYskWBv0H/V43xjq66Tj3mZIJC9KM3kv9dioARhdj+epavNlMBrrc3nkoop4IQUD1XA==
X-Received: by 2002:a05:600c:298:b0:3fb:ab4e:9b6f with SMTP id
 24-20020a05600c029800b003fbab4e9b6fmr4321279wmk.16.1688008835761; 
 Wed, 28 Jun 2023 20:20:35 -0700 (PDT)
Received: from dj3ntoo (140.sub-75-226-201.myvzw.com. [75.226.201.140])
 by smtp.gmail.com with ESMTPSA id
 a10-20020a1cf00a000000b003f8fb02c413sm15416266wmb.8.2023.06.28.20.20.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 28 Jun 2023 20:20:35 -0700 (PDT)
Date: Wed, 28 Jun 2023 22:20:29 -0500
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH 4/4] docs: Add missing assumption
Message-ID: <ZJz4fbLtJHtjIgOu@dj3ntoo>
Mail-Followup-To: Glenn Washburn <development@efficientek.com>,
 grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
References: <cover.1687946750.git.development@efficientek.com>
 <55ae30ed48857e8a969ef468a184f901f47a972e.1687946750.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="TPVpUG5YeXYreX9W"
Content-Disposition: inline
In-Reply-To: <55ae30ed48857e8a969ef468a184f901f47a972e.1687946750.git.development@efficientek.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-wm1-x32c.google.com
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
X-List-Received-Date: Thu, 29 Jun 2023 03:20:39 -0000


--TPVpUG5YeXYreX9W
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Jun 28, 2023 at 05:10:10 -0500, Glenn Washburn wrote:
> Also reword a prior sentence to be more clear.
>=20
> Fixes: 5a3d2b4742df (docs: Add debugging chapter to development documenta=
tion)
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  docs/grub-dev.texi | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>=20
> diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
> index 72470b42c61a..a26171237d6a 100644
> --- a/docs/grub-dev.texi
> +++ b/docs/grub-dev.texi
> @@ -660,10 +660,11 @@ GDB is started from the @file{grub-core} directory =
in the GRUB2 build
>  directory. GRUB2 developers have made this more simple by including a GDB
>  script which does much of the setup. This file at @file{grub-core/gdb_gr=
ub}
>  of the build directory and is also installed via @command{make install}.
> -If not building GRUB, the distribution may have a package which installs
> +When using a pre-built GRUB, the distribution may have a package which i=
nstalls
>  this GDB script along with debug symbol binaries, such as Debian's
>  @samp{grub-pc-dbg} package. The GDB scripts is intended to by used
> -like so, assuming:
> +like so, assuming that @samp{/path/to/script} is the path to the directo=
ry
> +containing the gdb_grub script and debug symbol files:
> =20
>  @example
>  cd $(dirname /path/to/script/gdb_grub)
> --=20
> 2.34.1
>=20

This patch does not apply on top of my docs fixes from earlier. So one
of us will have to rebase, depending on which patch goes in the tree
first.

- Oskari

--TPVpUG5YeXYreX9W
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQQfOU+JeXjo4uxN6vCp8he9GGIfEQUCZJz4eAAKCRCp8he9GGIf
Ed6cAQC4gjp6AfnO6nexmnH7C4HihvkE+EJNpSNIJuCdAE6lpwEAmbviwMHZCdfK
fFQd6pOh1xexMcAHmGpDG8E5QDFvpgI=
=TjW3
-----END PGP SIGNATURE-----

--TPVpUG5YeXYreX9W--

