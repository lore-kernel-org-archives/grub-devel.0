Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nD6OV-0001wS-Ln
	for mharc-grub-devel@gnu.org; Thu, 27 Jan 2022 10:09:03 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37954)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nD6OU-0001sc-0L
 for grub-devel@gnu.org; Thu, 27 Jan 2022 10:09:02 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:26703)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nD6OS-0001w8-F2
 for grub-devel@gnu.org; Thu, 27 Jan 2022 10:09:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1643296139;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=0lcsZajLlYZK+sZMCfl5z+lKzILqo/fN3VVzpFSCPMM=;
 b=Maxpt7fakL8SkKQn7Pb8nYuOhA+0OL8N38mzAOQUE8AHg+KjSOIl69sXS3N/mtP3aQclY6
 hgYbdtFWK9XffeetaQVhyvDZYinpHlJf2OnxntaWD0/GFuO+73QYerSGD6rsBNyxs+bNZ3
 qsqnuB5pe3e4MYYnFCCC/NJGTzPLBtI=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-567-gj05jl_pPk2ZJY_qtI2-GA-1; Thu, 27 Jan 2022 10:08:58 -0500
X-MC-Unique: gj05jl_pPk2ZJY_qtI2-GA-1
Received: by mail-qk1-f200.google.com with SMTP id
 k190-20020a37a1c7000000b0047d8a74b130so2503923qke.10
 for <grub-devel@gnu.org>; Thu, 27 Jan 2022 07:08:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=0lcsZajLlYZK+sZMCfl5z+lKzILqo/fN3VVzpFSCPMM=;
 b=1HAiN4jCEPtRaucNx3POfs9N0lvkWVfzGYW+ohsSKQwVypXdpb546+bMWfJ+wrXFaS
 EVQ4SyQwcSZmQWCutASboI63SxdeFcd31RZH926K+h9cMsB3y/8yz9cnRiREWdt/aI6H
 joIPH6rHgY9VpmcCBZkpN0f8Rwnussr+j6Vb4gNUI88KrDT/PDmNQCsZZonEYQlK78fU
 Qk7CIuo2JxLyqeC9UE9zUfDANXRFD7tispzTSJoQ9/McruJfcCjHtgWouctQn8ngZCvS
 9Lmd90hObh4UOsgrLKFoNBdADOSrm0zObxGsVBhplUWVlZLFY8JtW229odYv6tYjMXhg
 QXgg==
X-Gm-Message-State: AOAM533Yj7JWEEXNW7W8i9xH9MdNN9Wcj0tim/uOZC4Z2aW3lRrnZioM
 HkmmBif8HirhCE25RZM7+ep8hp6iHayjfd2yQKcqCb4DawHNL7nVQsCjWvtlAYpbrK9pOtFv9Xz
 i7zbXnffg2W8=
X-Received: by 2002:a37:9bcb:: with SMTP id d194mr2896843qke.35.1643296137122; 
 Thu, 27 Jan 2022 07:08:57 -0800 (PST)
X-Google-Smtp-Source: ABdhPJwZ64rOSj/9WfBpo94mh46QEbdoftnm49MpD3r+DjEofxyOaoVsMkyhh1lcEdPwtUaum1qsKA==
X-Received: by 2002:a37:9bcb:: with SMTP id d194mr2896788qke.35.1643296136476; 
 Thu, 27 Jan 2022 07:08:56 -0800 (PST)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id a128sm1459376qkf.1.2022.01.27.07.08.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 27 Jan 2022 07:08:56 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl,
 darren.kenny@oracle.com, ps@pks.im, dja@axtens.net
Subject: Re: [PATCH v2 4/4] Update gnulib version and drop all gnulib patches
In-Reply-To: <20220126210622.5a0edaf6@crass-HP-ZBook-15-G2>
References: <20220126220912.84413-1-rharwood@redhat.com>
 <20220126220912.84413-5-rharwood@redhat.com>
 <20220126210622.5a0edaf6@crass-HP-ZBook-15-G2>
Date: Thu, 27 Jan 2022 10:08:53 -0500
Message-ID: <jlgr18tusfu.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.159,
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
X-List-Received-Date: Thu, 27 Jan 2022 15:09:02 -0000

--=-=-=
Content-Type: text/plain

Glenn Washburn <development@efficientek.com> writes:

> Robbie Harwood <rharwood@redhat.com> wrote:
>
>
>> -scriptversion=2019-01-04.17; # UTC
>> +scriptversion=2021-04-11.09; # UTC
>
> This version doesn't match and is older than the version in the
> $GNULIB_REVISION below. Was there a reason why you didn't want to
> update the bootstrap script to that revision level?

No, I just had a local checkout with a slightly older version and forgot
to commit it for update :)  Will fix.

Be well,
--Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmHytYUUHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpELA4BAAwuO2RiQYpVkIAAZNcHnsU6pq6sqN
pMX/3M9UR7W5tPW8nZO6IhRRpgB2qvREt4GX0QRjhxkSUpChfDiLXFr0q+UVC0Az
qx8h64S8IcrYsaAoWYCr+TsAhzwmvMaX+YuI9KRoue0Z/LydCwg2HALYoYyQT5tc
HU0BzapvNlJkyRN8VRuGbbkYq8FvNkaMIkzoMsODGhvuaqtLRHOCjo+syfeWGfYw
GzD9xxa0uSo8PmVLhUcDVi2Xb48wUDBKLcYOaD1ZdTEOcNiMGNwRvvEREq1W1RVO
Dt1zpRKyOT36OrashdNWLhckchw6IEW8kByYNU2UN+mzUcEGpxxwPuCXWihRK1CA
0V6b+mAyl0jn1Rsj0bmkRHe7MdBdOHix3D8/D8C0pIoHjBFXmJzvVKJ9OsiF7AfJ
zEuOtOCnMCG4xXNp7Quua1z9dqPc2BJdgq4WgEAJHCwbi8jEWJWWnjV8+WFSJ+9Q
K9HDpUQ2miwmCbkIal4DSx+/HVFt+327b6d2z92YCEU3SwSVqb4uBrH0v+TbZhmC
slxJ+r4BkbchqFKZEUZVDgkHzkD8vDUGpY8IMY2NLKKoDnxgqTJonbv3R6kai3WX
Jw/loSGawExoxCkWCcLixTD/adE6vIN//cneqQWMU1rcRnyG1in47kjNK5XLiKdL
K15SB1r0QurbZkI=
=xOtG
-----END PGP SIGNATURE-----
--=-=-=--


