Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n8PfZ-0000A8-Md
	for mharc-grub-devel@gnu.org; Fri, 14 Jan 2022 11:43:17 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58760)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1n8PfX-00005e-Im
 for grub-devel@gnu.org; Fri, 14 Jan 2022 11:43:15 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:20752)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1n8PfV-0003t9-54
 for grub-devel@gnu.org; Fri, 14 Jan 2022 11:43:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1642178591;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=zKJ49FfB9RtB5lvY2cbcoO21al0vk/UeWIak3lzS3ZM=;
 b=RLmT8Y7xpb+6TNtXDuQA+A6BCUfgzICld2oVolDfMCv6fiP7e/xnIXQZCozmGmHLCW6UbS
 ZRQSmGQBGHOCSDmm0+7gC2m/PP2h0l0xmYz9EZPvCq6BgnZvXoi2rcXEJHtpSGCHTLkl/g
 1hylyWQToUSzXIuLIi0FHy0rgYGIaZ4=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-335-2JeGvQiENmSfyh3X2_ImfQ-1; Fri, 14 Jan 2022 11:43:08 -0500
X-MC-Unique: 2JeGvQiENmSfyh3X2_ImfQ-1
Received: by mail-qt1-f197.google.com with SMTP id
 g16-20020ac85810000000b002b212f2662aso8250792qtg.20
 for <grub-devel@gnu.org>; Fri, 14 Jan 2022 08:43:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=T8Np4/aAm1UNqZYmyTw7ABKyiC3pFr6tjoN9fzn/s1M=;
 b=x58WJ5QFpxj9p+/ArZKb1KSSp32BLfnuf2SNXAa+NqEPYljFS0oDTtUHujYVv9Ev2a
 5++1HJ26bSKyyTxlzbKuD1UywMn7IjQBlBInhB+iU4PDeyNJIZuF929m2UM+GHbGOJwj
 Ch3lAyw13HzE/tb/oE+k2OWLZJkHj0ON7Rd2nPkZZH+w/Q19TNt7IRuC+2GS6p9CvYZM
 dUwpIbal4PLt4jyfQ73AgjrTlSBXxQXb6tPA2AbLGRQ5LuM8hcPTHjlJQXwiOp3+8NQT
 BbeNowU2/ujCCTE1Czzs/9+qU3Q1qyvkjYEbNwT66WEJEUvVWfQlE7vRCmW+Lqvl771i
 Zl/w==
X-Gm-Message-State: AOAM532kVlwQj2VWtz4/lCBZNUkAzvSn/rKol/JOpA8LiKZi7SS2A0r3
 HOlmmgMFSgZktEOgLHr/2KH9d4jYJUZ3yNHg4QowQg/n128eSKdM2yBAANX7sffm8lMjW1rXLiB
 pdDVHYOJ9y6w=
X-Received: by 2002:ac8:7f8b:: with SMTP id z11mr8445840qtj.396.1642178587664; 
 Fri, 14 Jan 2022 08:43:07 -0800 (PST)
X-Google-Smtp-Source: ABdhPJy+0NWLl4fheZAqgPEYBBWu/ufq5dDEEw82/XtCDoZR58+Ctq8bG6tS4Gc3Q+r6hsO3yam8rw==
X-Received: by 2002:ac8:7f8b:: with SMTP id z11mr8445799qtj.396.1642178587017; 
 Fri, 14 Jan 2022 08:43:07 -0800 (PST)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id bq15sm2181259qtb.54.2022.01.14.08.43.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Jan 2022 08:43:06 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Daniel Axtens
 <dja@axtens.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 0/2] powerpc-ieee1275: support larger core.elf images
In-Reply-To: <c0167059-0b1e-b1a1-d698-998e433bb1b9@physik.fu-berlin.de>
References: <20211116034205.463101-1-dja@axtens.net>
 <645a4ced-d98f-06a8-32f5-5b309dd706b9@physik.fu-berlin.de>
 <87tug2cr4j.fsf@dja-thinkpad.axtens.net>
 <c0167059-0b1e-b1a1-d698-998e433bb1b9@physik.fu-berlin.de>
Date: Fri, 14 Jan 2022 11:43:03 -0500
Message-ID: <jlgtue6z2so.fsf@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.595,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Fri, 14 Jan 2022 16:43:15 -0000

--=-=-=
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> writes:

> On 11/24/21 01:51, Daniel Axtens wrote:
>> Could you humour me and:
>>  - check that your kernel.img in /usr is indeed up to date
>>  - try grub-install ... -d ./grub-core?
>>=20
>> Many thanks!
>
> Apologies for the late reply. I will give it a try later today and
> report back.

Hi Adrian, did you get a chance to try Daniel's suggestion?

Be well,
--Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmHhqBcUHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpEJfgQ/+IkKBoOuJf33u7hrBOEqC6pGAH3zs
wqgXF3E4bfdxzpeGhH6QHQW+sMT6GnIxi6XjBoBKe7gvd3bCAyh/aKsWTNKiZLy4
IcdNrermOyY01E86cNEobg1ptod+vrAtgLpVXkbQod18nGjdhkfmspzjU9Q3hET/
lby/y2GLg/tw+8k3gmYZ+/5ym5Tz54e9C2Vlv1byX7JDpwkxrTZK0sW3SGBCUGsR
EaQegq7/9CRhHShGPFbyP3pSIcyDlRdHRiQ3FjVOd5GlT4GxH4C+/ldlRDmbdLON
xugNfei6fVTH5QZO/ML591As70Ci4nGK1+Bu+kURfWmWj1h481RoWCqbp9JLGgTA
rv6ZUl1A5CXE3V/n0RasMZJ3pYj00AIHSr1XEEjt5SNe+IPDtIWLnJcuiQauno6m
ytfwqCCnkmrxTDGNurLf+kMrUZosEq7m4kr9OLb3K+53e/pSGQcehd3swyeN1b02
HWRJUIs52q9mdQVgacUt8CAalcRu0ZicHx6Ua75YVz0WGbowKHe/DTI18lNoTfBu
+vMw++gqdbSdaNfr5g4s8zz5D/vrzU5pZMzhdVMU1LzHz3dUGAdmzTHs4CFsEYrv
6l3oWfuSMiw0LpbgWFxssU+oYNj12KykgDbenRF9wmpYo/5sdFAzQkVslvxa3hLD
aQApLAF4w8prBRw=
=jsf8
-----END PGP SIGNATURE-----
--=-=-=--


