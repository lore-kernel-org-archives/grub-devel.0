Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qOrum-0007zA-3Z
	for mharc-grub-devel@gnu.org; Wed, 26 Jul 2023 23:43:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qOruk-0007ye-8R
 for grub-devel@gnu.org; Wed, 26 Jul 2023 23:43:46 -0400
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qOrui-0004Md-RE
 for grub-devel@gnu.org; Wed, 26 Jul 2023 23:43:46 -0400
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-99313a34b2dso54209566b.1
 for <grub-devel@gnu.org>; Wed, 26 Jul 2023 20:43:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1690429423; x=1691034223;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=PWV7UOD8q5trreOtGcbHeRq39gVtJXt4Z+9iFO9ZDfw=;
 b=cj9spskAKHiecma9tySC5brHMbnO6hgkfhB7uCXq+hWUT6WrjFAHSIpkL251JIMxPy
 MkwtXlHndx3U1mbiDlFlfQaqLK3OTf4aFdbUaN0Vxb6M2zDZyhPqwW+ujkbRuMdKMLWA
 5QBv261DnANa8fV5sSO8WkYoSpc6JJB89wZVFeDStNw3uyojozBZCF6m5xNrD733kMSC
 T0KS2M/tpydOSjo4W7R4PTtmLapc7PhP54t2VQBZUdLcMOqQaOjxExb5rajbyczoFQCn
 nsbaiZ1Auqt1sMZQnEZpckxhFUa3dbw6prnYh227KlpHIHWwwWO9l5yEe0JIzanmn8ti
 ggbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1690429423; x=1691034223;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=PWV7UOD8q5trreOtGcbHeRq39gVtJXt4Z+9iFO9ZDfw=;
 b=aXWMJ2vc7cXGiO+xSrqe8YxZ7bat/OMYO8LSKoDH3N5JTddAljxRU1V5GHXGNaCly1
 9cwfFzt1IVTux9CKCZsi1Sj+ieJ3iS8Q6muf9j34wfvmh4GGYMFGMTBdJa+IsVPr8fx5
 TnCwsVjTEo2LALwJ/0HQ5itc6awZ7HysIySNA+LeCl6uTAP5cJkmENLmHoaTd413DVjy
 MtG5qtXzxbIjjqhburVGxp+OSM61otJ5QOEbGwLq0D0haq3ssuKiG4YurEjpa0cN7W5x
 c/ZEqY0ml7RcLWptJqm/eQ40BzQEU3C+ibKH2XQHiGp6Qz10SDAUViZxcg4YR/v9EUfN
 k3wQ==
X-Gm-Message-State: ABy/qLYfUysSBLdHbbsSbnzPJl5dEr5uEQuLlepNtuPrIRlol3NVFsRT
 NlBNw3RdikTKEY4XwyvzUGI+lvLrYPg=
X-Google-Smtp-Source: APBJJlHz0vJ6cpMHH1lU2Td9Ju3hjBFBAczVRprrlgewXSeHDkjUhSCVLtqInly8OeJtYx3jRKJg8A==
X-Received: by 2002:a17:907:2cd0:b0:99b:da39:838b with SMTP id
 hg16-20020a1709072cd000b0099bda39838bmr244385ejc.71.1690429422537; 
 Wed, 26 Jul 2023 20:43:42 -0700 (PDT)
Received: from dj3ntoo (140.sub-75-226-201.myvzw.com. [75.226.201.140])
 by smtp.gmail.com with ESMTPSA id
 ck8-20020a170906c44800b00982be08a9besm225354ejb.172.2023.07.26.20.43.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 26 Jul 2023 20:43:42 -0700 (PDT)
Date: Wed, 26 Jul 2023 22:43:37 -0500
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH 0/2] Documentation on hexdump
Message-ID: <ZMHn6eb3iq6KmdV_@dj3ntoo>
Mail-Followup-To: Glenn Washburn <development@efficientek.com>,
 grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
References: <cover.1690397321.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="nmE7o89CVbEA7hfL"
Content-Disposition: inline
In-Reply-To: <cover.1690397321.git.development@efficientek.com>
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
X-List-Received-Date: Thu, 27 Jul 2023 03:43:46 -0000


--nmE7o89CVbEA7hfL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Jul 26, 2023 at 13:50:10 -0500, Glenn Washburn wrote:
> Add documentation on hexdump.
>=20
> Glenn
>=20
> Glenn Washburn (2):
>   docs: Document hexdump command
>   docs: A note to cat that hexdump should be used for binary data
>=20
>  docs/grub.texi | 22 +++++++++++++++++++++-
>  1 file changed, 21 insertions(+), 1 deletion(-)
>=20

LGTM

Reviewed-by: Oskari Pirhonen <xxc3ncoredxx@gmail.com>

- Oskari

--nmE7o89CVbEA7hfL
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQQfOU+JeXjo4uxN6vCp8he9GGIfEQUCZMHn4AAKCRCp8he9GGIf
Eei3AP9vwh3NaeFE3ZOzUuBJr1x4zeBn02wSCcI+glDzzr1XPwEA/Gc8TESB84Dh
q1So7b9SpVutsXTJKq8mj/ZkWdYclQ8=
=37z6
-----END PGP SIGNATURE-----

--nmE7o89CVbEA7hfL--

