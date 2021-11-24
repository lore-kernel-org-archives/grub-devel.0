Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mptNv-0008Ez-RF
	for mharc-grub-devel@gnu.org; Wed, 24 Nov 2021 09:36:32 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39788)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mptNt-0008En-QA
 for grub-devel@gnu.org; Wed, 24 Nov 2021 09:36:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.153.124]:27127)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mptNr-0007Sx-MF
 for grub-devel@gnu.org; Wed, 24 Nov 2021 09:36:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1637764585;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=MZOq5MYNjlIv5M+DqOMHFGhPvp7tNP/JBQAR0EOTIMA=;
 b=btLOV67P5oVMiJ0yCvzOlo1XWu21JzVB8MuRsp8ZzPyUUPCSaWHl8mBzXZeEls6ZYC/0U8
 g6z2XzfnHBaqNZ/oYEfoXASxDit86aFbzxRtMFlLVqSQ5xGYOZAAsBX0yEFKcZ7vZUAmTu
 29ym5u197eZu26sDZCsORmxHDbuMXxw=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-4-haz5nPAuPwG2NbsflmS7Sw-1; Wed, 24 Nov 2021 09:36:20 -0500
X-MC-Unique: haz5nPAuPwG2NbsflmS7Sw-1
Received: by mail-qk1-f200.google.com with SMTP id
 v14-20020a05620a0f0e00b0043355ed67d1so2267995qkl.7
 for <grub-devel@gnu.org>; Wed, 24 Nov 2021 06:36:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=MZOq5MYNjlIv5M+DqOMHFGhPvp7tNP/JBQAR0EOTIMA=;
 b=z/A+aQ6B2AlC+kp9h7rl4L16qJfmE7zCi4xWP5HLsRO3dE2w0nh+uqEBYBBvs/h6+Z
 YKCZbdkIIiAl/TbyFHFXhWvJhRB/0U8vPP7QFwzGST6HQn23eyBOPXcfS8kgMuCwTnEj
 f97Arw7J9QTR9kHYgY1x178l4f4oMlc484FkY9EsxLRChHNSkqC3Lj1csnHOUSt/M6il
 lmz2FYOMD4lgCYDuwZqI9stBL2ssoz2ND1jZrB3WsXiCqFc0A/I0rgsrFLVvZ9h1WgEd
 Oi6yB2uJBT6uQ5iVvYCDJ9rG3mpnqhrOilyUGLA8DThS4IcqKg4XHqumwPMMv/i6TkaE
 zntQ==
X-Gm-Message-State: AOAM530OluZ4Ua5affx7ew/x7Xy9KF4jQjFEy0Zw8oAUiB8krxN941qW
 QmMU1fW/mAVw2hcZTOX0RcO0xH/5E/gvZfhA+6xf3Jv4ZCsGAAzozXtYP/PNW46sHFrpttDyRHG
 P5kgI5+jYErk=
X-Received: by 2002:a05:620a:14ab:: with SMTP id
 x11mr6374138qkj.84.1637764579382; 
 Wed, 24 Nov 2021 06:36:19 -0800 (PST)
X-Google-Smtp-Source: ABdhPJzrahnylo2LUo/SBoAMVw72tjb/81kD3hHQCdZujHYRtrxmZwrVimgry8UFr0s6NV9CUm9RJw==
X-Received: by 2002:a05:620a:14ab:: with SMTP id
 x11mr6374044qkj.84.1637764578610; 
 Wed, 24 Nov 2021 06:36:18 -0800 (PST)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id q20sm8134061qkl.53.2021.11.24.06.36.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 24 Nov 2021 06:36:17 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Daniel Axtens <dja@axtens.net>, grub-devel@gnu.org,
 darren.kenny@oracle.com, ps@pks.im, phcoder@gmail.com
Subject: Re: [PATCH] Drop gnulib fix-base64.patch
In-Reply-To: <20211123172038.jnzcb23yq3llaefy@tomti.i.net-space.pl>
References: <20211028192227.351582-1-rharwood@redhat.com>
 <87wnkydgyk.fsf@dja-thinkpad.axtens.net> <jlgr1b6dfc8.fsf@redhat.com>
 <20211123172038.jnzcb23yq3llaefy@tomti.i.net-space.pl>
Date: Wed, 24 Nov 2021 09:36:14 -0500
Message-ID: <jlgczmp39k1.fsf@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.153.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.7,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 24 Nov 2021 14:36:30 -0000

--=-=-=
Content-Type: text/plain

Daniel Kiper <dkiper@net-space.pl> writes:

> CC-ing Daren, Patrick and Vladimir...
>
> When I started looking at this issue I realized we have bigger problem
> here than lack of _GL_ATTRIBUTE_CONST definition. In general all _GL_*
> constants land in config-util.h.in and finally in config-util.h. It
> does not make a lot of sense because config-util.h is not included
> when you build GRUB core. Instead it is included when you build GRUB
> utils. Huh!  AFAICT this means the gnulib is deprived of all its
> specific constants.  I am not sure how it worked at all in so
> far. Anyway, I think we have to fix it properly.
>
> Robbie, may I ask you to talk to gnulib folks and ask them how we
> should solve this problem? Please CC all folks CC-ed in this email.

I'm not opposed to getting gnulib's opinion, but don't we already know
what they suggest from
https://lists.gnu.org/archive/html/bug-gnulib/2021-11/msg00009.html
(i.e., run configure twice)?

(Though if other folks on CC want to provide more input on
https://lists.gnu.org/archive/html/bug-gnulib/2021-11/msg00028.html that
would be helpful.)

Be well,
--Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmGeTd4UHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpELAvxAAyUsK4xf3s4yaeMsa6AGtKwJj6UpR
6iLF/JFUAQtYYz9UXWGdRyTXAN2j8rEyUbgq+yIYfUquWlzHJ7IiTFdJZKTsb43q
WMfUmwgIa1PBNKLVLaDGWJHT1OIV9k2ZrqboqaK6BG2rT8t1BLbx26EysZKfbgf6
9sKaXijCImBGPumKrv1tpVW2dl6f8Crq9oYoaLByMZ5ur4xPxAcOpZvMwHLVWCGm
DNOdTO0ND9Fl0JjJXZ9yWmI3+8Oql0uZjr15DZzl7Awrh4yqOlUDtKA3Zc/V0F8n
xK2JiH03e9VuG/6QKnvCcsjeNZIWQUHvkkQA+zHyOll1FQcfbtEx+VmwdhcQQnYP
f+aIGdowiJM5lVNBDKBRuXKhnbbImk3s1dE24LbsUm+F7NlJHDzfkkgawpZOIcQA
+WHj1LMnk4y/8khxTwhpBcs0yGoeF5CPmBjc3ttTFbg+VvBGnbj3J5RCDFHqXn1Y
wX5YHLz9AWIIAhkBlwy/LVBE+02wU+m3baGJ7FTd7icCxCr1z/ffjI2rliZbe49r
c/IN8xGetuae1G2SSbg1mHMpCV96i1vIGFbwkvagzoyUXupbAWnL+8ViK/iD501v
qBCml05obUXHrCEJ61QJXNkDsuSZs23rDfdM9IneqKHZtwsMw/r1bR4WYXXQ29gO
CnqIipwDtTGoac4=
=M2yp
-----END PGP SIGNATURE-----
--=-=-=--


