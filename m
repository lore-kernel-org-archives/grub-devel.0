Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qGWJn-000452-5E
	for mharc-grub-devel@gnu.org; Mon, 03 Jul 2023 23:03:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qGWJk-00044q-MN
 for grub-devel@gnu.org; Mon, 03 Jul 2023 23:03:04 -0400
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qGWJh-0003vk-Q3
 for grub-devel@gnu.org; Mon, 03 Jul 2023 23:03:04 -0400
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-5149aafef44so5749815a12.0
 for <grub-devel@gnu.org>; Mon, 03 Jul 2023 20:02:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1688439766; x=1691031766;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ht6g7CMwdtW4EYHE+fh+U3w2Fpv3xldQusHAaGar9KY=;
 b=n2xU15idWYktOvBvuecd1pTy1m5m1vY08apnMynJcIBNs1NNK9Gea8MheuUiBgiWp0
 jdZvLzLcBPJQuIi4vryT9Mw44o+kuGL9CJYUxRj9UaAde5rmht4fEaLaqbXKMRIALa/W
 MLwgv4T83hj2HGeoLOIJ4T3qrjAt0DpokyGU+FxsCEVx9fNyXVdgxVOWIQSU316zvgTN
 92u39Wvg8dSYxSPIr/Nyb7bcFmGbtnmAPElE2pMTJFir6T5YSK1UW8HcNCK+eDV/EcX3
 SQUjDH2WvXxktiC+HvZzs+EYdZJn+3Cc6BGxywmuN3AlhC27ZBpSD7860SkMhg9YtBnZ
 2hNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688439766; x=1691031766;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=ht6g7CMwdtW4EYHE+fh+U3w2Fpv3xldQusHAaGar9KY=;
 b=ZOqzkcSSTWg9LOG8KltAZqV98oDQKvvQJ4e4no/sUU3QmkS+5qCHHJkgosh6DWPprY
 a4pwknEb5BbLH3FEcpboLSov09fhGhYNT8eB3oGvvL55wjrjyYMnbKdHuPuSi0JL/QRv
 sl8/mcIzEeCk4HYbN1KsatFj0XTCfkBTXIRqk9rh6/EXed1q6KwKP4JZaymNmikrhZxt
 2Xd5PQlwE7vkHZrHd7p3ydwf9kMSMBPQQigLsPGjoUBhWo/sC2jfaEYPczl3iFkrcJ1H
 cpLIfAIP010B+mTrmi6mVVHbWz/tZykJDmLeUKTQHD8YwWn1LqsHVdkyXZiLc6fhh/Gk
 C0Jw==
X-Gm-Message-State: ABy/qLYK+uVvje1bpv8q+KZ7hPnqdhAtB4Wz4MlXsYRZ6BEadm3Bxvsl
 henzSdXxNbsY96epq7GpUxE=
X-Google-Smtp-Source: APBJJlFdHVCZDbmiDS0+jQIVOKgbxKLDK/W1XswwRAcNEKMWxFvwjlg6FJ3SEnn53HF2+OCFvrAG3A==
X-Received: by 2002:aa7:d5cf:0:b0:51d:9f71:23e2 with SMTP id
 d15-20020aa7d5cf000000b0051d9f7123e2mr8568074eds.21.1688439766119; 
 Mon, 03 Jul 2023 20:02:46 -0700 (PDT)
Received: from dj3ntoo (140.sub-75-226-201.myvzw.com. [75.226.201.140])
 by smtp.gmail.com with ESMTPSA id
 p23-20020a05640210d700b0051a4c1dc813sm11224519edu.82.2023.07.03.20.02.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Jul 2023 20:02:45 -0700 (PDT)
Date: Mon, 3 Jul 2023 22:02:41 -0500
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2] docs: Add missing assumption
Message-ID: <ZKOL0T4tW-y2O0Rz@dj3ntoo>
Mail-Followup-To: Glenn Washburn <development@efficientek.com>,
 grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
References: <20230704010115.1231933-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="lDtuNtFIf2MkCvk/"
Content-Disposition: inline
In-Reply-To: <20230704010115.1231933-1-development@efficientek.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-ed1-x534.google.com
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
X-List-Received-Date: Tue, 04 Jul 2023 03:03:06 -0000


--lDtuNtFIf2MkCvk/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Jul 03, 2023 at 20:01:15 -0500, Glenn Washburn wrote:
> Also reword a prior sentence to be more clear.
>=20
> Fixes: 5a3d2b4742df (docs: Add debugging chapter to development documenta=
tion)
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
> Changes from v1:
>  * Rebased onto latest master
> ---
>  docs/grub-dev.texi | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>=20
> diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
> index 0834ca562ad6..84d19dece9d6 100644
> --- a/docs/grub-dev.texi
> +++ b/docs/grub-dev.texi
> @@ -660,10 +660,11 @@ GDB is started from the @file{grub-core} directory =
in the GRUB2 build
>  directory. GRUB2 developers have made this more simple by including a GDB
>  script which does much of the setup. This file is at @file{grub-core/gdb=
_grub}
>  in the build directory and is also installed via @command{make install}.
> -If not building GRUB, the distribution may have a package which installs
> +When using a pre-built GRUB, the distribution may have a package which i=
nstalls
>  this GDB script along with debug symbol binaries, such as Debian's
> -@samp{grub-pc-dbg} package. The GDB script is intended to be used
> -like so, assuming:
> +@samp{grub-pc-dbg} package. The GDB scripts is intended to by used

Did you intentionally reintroduce the last 's' that I removed from "GDB
scripts"?

- Oskari

> +like so, assuming that @samp{/path/to/script} is the path to the directo=
ry
> +containing the gdb_grub script and debug symbol files:
> =20
>  @example
>  cd $(dirname /path/to/script/gdb_grub)
> --=20
> 2.34.1
>=20

--lDtuNtFIf2MkCvk/
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQQfOU+JeXjo4uxN6vCp8he9GGIfEQUCZKOLywAKCRCp8he9GGIf
EV6lAQC31Ta+XDrbHb9dGAjI3yZrbXEpTb7J8RoYEWzEvj46KQEAk78wFDqkgkYG
6zUCG9T1uQI0I6gwcxJICkLDP+ADgwY=
=IgJn
-----END PGP SIGNATURE-----

--lDtuNtFIf2MkCvk/--

