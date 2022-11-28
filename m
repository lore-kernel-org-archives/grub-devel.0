Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ozjKI-00045K-Ll
	for mharc-grub-devel@gnu.org; Mon, 28 Nov 2022 13:57:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1ozjKH-00045B-R0
 for grub-devel@gnu.org; Mon, 28 Nov 2022 13:57:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1ozjKG-0004Bg-DW
 for grub-devel@gnu.org; Mon, 28 Nov 2022 13:57:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1669661873;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=HyJIHK4GmiOis7zmqiuqJEgwuHeF2V1oel8szgUuPAc=;
 b=VLrPwtR9dimnAJzoiCiyLrQNrnSbve1Dh8mPWru2WFrBIHOW/eU7JweT+lijn7o7PG+QzD
 nmJ5dANKL7buiuz2IozN04i40tq38H7FvvRqhqZVD4EQXb5lpuzM7hnvmy/ovCb9He5aM9
 LEsKwabWsxeKXORm3U+hE74frz91Z78=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_128_GCM_SHA256) id
 us-mta-562-8rBus3crOjiaLreP7RJU5Q-1; Mon, 28 Nov 2022 13:57:51 -0500
X-MC-Unique: 8rBus3crOjiaLreP7RJU5Q-1
Received: by mail-qv1-f71.google.com with SMTP id
 li11-20020a0562145e0b00b004c6b8b4dc29so14874325qvb.4
 for <grub-devel@gnu.org>; Mon, 28 Nov 2022 10:57:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=mime-version:message-id:date:references:in-reply-to:subject:cc:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=HyJIHK4GmiOis7zmqiuqJEgwuHeF2V1oel8szgUuPAc=;
 b=wnu5/HyIvOiBJtOyJpmvy4+q2uxysPDBols1d7XZnnkYr1ZHRLF/1hT58llCmgNuUC
 vnj75SbZVkr02bmCo5YCSjuGApeLr4GbIrmGY8BksSWrAMGxfa0kV4CnkToS5RExpNLK
 h7yqwQYM1iR/HZqkeou/sosNcy88KKopiEJGKOg7Z2ZTntX1DfLC3Ll5gIvyPmeoPjuH
 /quEvYdSpUGd5rcoUUilzt7E0tWdbH05KjOXZTBDAcxop7/QUUOP+qW24pdm6Tteo9tZ
 KegLNgZ263g/JJUiFlpjmkQecxIHtuGRNkRuMU/6ZC4pvO6dE3b1XG/4JEYwwBl/S6SJ
 PWMA==
X-Gm-Message-State: ANoB5plDLehNBs7+6VQ1LLBCe6CLh3+ooMeQOEQoUFJSaeSI4uX87LSp
 aVK0ideag5yOOpKKGa+kW3V8LvYCClpor1mCrtwPNIF4//5VY6mlC1CQyv3uJMj0RGYwLqtNkDm
 hKIlvrANEt0A=
X-Received: by 2002:a05:620a:8086:b0:6fa:7b74:1cc1 with SMTP id
 ef6-20020a05620a808600b006fa7b741cc1mr31461565qkb.144.1669661870792; 
 Mon, 28 Nov 2022 10:57:50 -0800 (PST)
X-Google-Smtp-Source: AA0mqf4KFor64wTMXELtdxCZKsTq5SeAI5PK1zwwxx1gr16XFpVOk+tzY94fLVieEbK71pQIFBcHMg==
X-Received: by 2002:a05:620a:8086:b0:6fa:7b74:1cc1 with SMTP id
 ef6-20020a05620a808600b006fa7b741cc1mr31461522qkb.144.1669661870235; 
 Mon, 28 Nov 2022 10:57:50 -0800 (PST)
Received: from localhost ([2600:4040:520a:8800:7d1c:f0a7:5c44:ed0e])
 by smtp.gmail.com with ESMTPSA id
 i13-20020a05620a248d00b006fbdeecad51sm9086102qkn.48.2022.11.28.10.57.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Nov 2022 10:57:49 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: Steve McIntyre <steve@einval.com>, grub-devel@gnu.org
Cc: 1021846@bugs.debian.org, programmer11180@programist.ru, Sudhakar
 Kuppusamy <sudhakar@linux.ibm.com>
Subject: Re: [programmer11180@programist.ru: Bug#1021846: grub-install is
 broken since 2.06-3: error: unknown filesystem]
In-Reply-To: <20221115183132.GJ3245702@tack.einval.com>
References: <20221115183132.GJ3245702@tack.einval.com>
Date: Mon, 28 Nov 2022 13:57:46 -0500
Message-ID: <jlgmt8a3o0l.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 28 Nov 2022 18:57:58 -0000

--=-=-=
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Steve McIntyre <steve@einval.com> writes:

> Hi all!
>
> =D0=BF=D1=80=D0=BE=D0=B3=D1=80=D0=B0=D0=BC=D0=BC=D0=B8=D1=81=D1=82 =D0=BD=
=D0=B5=D0=BA=D1=82=D0=BE (in CC) reported this bug a few weeks back in
> Debian. Since I applied the bundle of filesystem bounds-checking fixes
> a few months back, he can't run grub-install. He's done the work to
> determine that the patch that breaks things for him is
>
> 2d014248d540c7e087934a94b6e7a2aa7fc2c704 fs/f2fs: Do not read past the en=
d of nat journal entries
>
> The full thread of our discussion is at https://bugs.debian.org/1021846
>
> I don't have any knowledge of f2fs to go any further here. Help please! :=
-)

I don't know much about f2fs either, but has the value of `n` been
captured versus NAT_JOURNAL_ENTRIES in the failing case?  Might be
useful to know how much it's going over by.

Be well,
=2D-Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmOFBKoUHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpEI0iw//Y/g+ANq7/XetYYSyAwHm67UoAJY8
vnATAnoMGl5srCGhWx27BKszRKL3QaEbo8OM+HBHYRDjCPh7HKPpePVQ6RR+PpcV
jsB/keR9tbkk+acBwnLFwAqY7Wlg7V9wBJIZPMhE9EfTPFKJ671xDQLcTZvBGAnz
2iFQpB/dJ7/xxFJB1sQUNA+MaTbAjSEGf2rnCN7/htOIySrlEgTdMXDfM0Yo6jjD
7/tVtDbjLPogLCjLygSkPULzraO6zrT0nQo+JB9XgTwLGnRhIegg7Q/5jNbbWh/I
MAubHlvr2mwMDjMsstQrgL9AR5PIM3+7/lgMVjMzQZ81s+qP8sNCjFNTuQS1iBik
P2TlHLAcFX7dpQirVHpTzcCEzwPFghDuZI9ehPVsJbPteETvZCLiFDKqM9Y4AxAL
09oem8v88yEihmU9pp0UBBKh89AbqrTiN42oZUaDgc/+6AaEoJYxH9sagcMhOOzA
xLx+Tl+6FlZFokK9n1PD7WTnGxFs21mtLi2O0SY4+qdviwwtPFm5e7sAwpaPbEhp
/FQqFUVQWCGOs/bbGJ0AKPbqJVojlgrtZ6DAhgeNQ8IHt4PsDfDLcLs7TqTjAIx1
pLzALrx+DdCTWvLgIDpZhp01qGGuIvG9PUTiegC45ehcH7ioFuxCKNSDo+SRHCU+
MtImhANLKVJKUVE=
=G5KJ
-----END PGP SIGNATURE-----
--=-=-=--


