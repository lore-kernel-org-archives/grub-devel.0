Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNK1W-0002Al-RA
	for mharc-grub-devel@gnu.org; Thu, 24 Feb 2022 14:43:36 -0500
Received: from eggs.gnu.org ([209.51.188.92]:38198)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nNK1U-00029D-F9
 for grub-devel@gnu.org; Thu, 24 Feb 2022 14:43:32 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:56361)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nNK1Q-0005Tg-9q
 for grub-devel@gnu.org; Thu, 24 Feb 2022 14:43:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1645731807;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=w+P4xsKQEU9fkoFXbguWxzQRVnFVo8NTGG1j6gKdC5s=;
 b=RrLpwg4oHU1ZkfpStpz2gqAI0g1nCNgbzFiIlZEeOy2r06rA/rtAw7thFSoSkCny5PpXGy
 83LoV3ZT7c/nVFc7ZuPYJSxheKsaRrCCVxazXDp+rnHT4cIKukwpPWmebLNRboVVidEDy1
 lzEnoucv8T3KRbx/ydgvYQwWI71Hrkw=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-643-ehPeQan3Phu5V78pPRfqCw-1; Thu, 24 Feb 2022 14:43:25 -0500
X-MC-Unique: ehPeQan3Phu5V78pPRfqCw-1
Received: by mail-qt1-f197.google.com with SMTP id
 y1-20020ac87041000000b002c3db9c25f8so383595qtm.5
 for <grub-devel@gnu.org>; Thu, 24 Feb 2022 11:43:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=w+P4xsKQEU9fkoFXbguWxzQRVnFVo8NTGG1j6gKdC5s=;
 b=xI2oFjJ4H7Q0EZIXSoJ9IdlzrQwp6MNpS/UGuBpvHQvespRKMtJNEs2iIirLnxeVzG
 /t2KGD7QWYiPz/UuNGC/4RpXMvz+hkYLTo586OCS5IyhBRX0zT77BJZZy8WNHx3+cxLO
 BfRVMGOhrWVHKfRmNCR4wyIzyuCCVS0WOysoy4vwE2RbQW6GlzAvf7dwRn4/F7GfgIwc
 gwH2HEcdMlrl5hK2YIQ3LiUWRxSwvc8pPoQ+WasIuugtzYsk5SVk0Hb5xcErHnRtscc/
 JlTwd64A3WzFYH23m2K5zonZIIBhg6EQn6fnoc5QA7C6KsZJOqvAfkMtZuON2JhqK2MO
 hGFg==
X-Gm-Message-State: AOAM530fmoT1RuhHeEMF9RRkGz2mkz5t82z6f0m+0vWNRj9rL+o3r8Iy
 b9Jpp723WYn6ilat57Gjkd/RbgD8Pkj9uCiOa3glhFJNin+l5En2WIz+wMpualMLxgJ/CnMHPsj
 CfZjOnerPLAI=
X-Received: by 2002:a05:622a:1985:b0:2de:b88:4673 with SMTP id
 u5-20020a05622a198500b002de0b884673mr3944755qtc.230.1645731805007; 
 Thu, 24 Feb 2022 11:43:25 -0800 (PST)
X-Google-Smtp-Source: ABdhPJzV0T1RxkjCcyBxPDVI/5xAucNITvdWmhJXgLjir4rzX9WuAcm4ZZnoeyzRnFcuJVD+A79k1A==
X-Received: by 2002:a05:622a:1985:b0:2de:b88:4673 with SMTP id
 u5-20020a05622a198500b002de0b884673mr3944709qtc.230.1645731804064; 
 Thu, 24 Feb 2022 11:43:24 -0800 (PST)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id
 n8-20020ac85a08000000b002de658d6748sm147775qta.55.2022.02.24.11.43.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Feb 2022 11:43:23 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, development@efficientek.com
Subject: Re: [PATCH v5 0/4] Update gnulib and drop some patches
In-Reply-To: <20220224172844.lgb623oa7vnfeu4y@tomti.i.net-space.pl>
References: <20220216214142.555294-1-rharwood@redhat.com>
 <20220222152122.enimol3yrdiufsl4@tomti.i.net-space.pl>
 <jlga6ei6ebu.fsf@redhat.com>
 <20220222171751.e6lwotgsi3mvct4t@tomti.i.net-space.pl>
 <jlg7d9m6bzv.fsf@redhat.com>
 <20220224172844.lgb623oa7vnfeu4y@tomti.i.net-space.pl>
Date: Thu, 24 Feb 2022 14:43:21 -0500
Message-ID: <jlgv8x4cap2.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Thu, 24 Feb 2022 19:43:32 -0000

--=-=-=
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Daniel Kiper <dkiper@net-space.pl> writes:

> Robbie Harwood wrote:
>
>> Also, gnulib's position on sign comparison issues is to ignore them,
>> so the "fix" from our end would probably be to pragma them
>
> Huh! Where did you see that? Could you point me a source where they
> say that thing?

"If -Wsign-compare complains, let's disable -Wsign-compare instead of
changing carefully-written signed integers to be unsigned."

from subthread starting here:
https://lists.gnu.org/archive/html/bug-gnulib/2021-12/msg00017.html
on a patch I proposed to fix a bunch of their sign comparison issues
(originally written by pjones).

>> away... but that assumes this is the only issue, which hasn't been
>> checked yet.
>
> I am not sure what you mean here.

I mean that there may be other issues lurking when building with that
gcc version, which there were, but they're fixed in the v6 I sent.

Be well,
=2D-Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmIX39kUHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpEIFIBAAmgSru6+cpScDiHsmr9mI+0Zn6ES1
0o4pVaIo/8NNtvZWrcw77qMuJfQIwmMCY6Um3IJkGToq9Q11OpP2XMpSb5zau4PX
MJPsxoEL6oXhB/1mgQxOog+DEQ/ANYLbos5bakt31IeNvIPr0m/m8jloQGHkT5Sd
VW+yNImYxED+WweaA73U/XJ6mlUJhoCDUYEvOkerbunJ4IL0AehN/jknWSo+krbN
XsTW2cA6BiEvL/P76ORzWSi9NfiZk8NaQ3ywZ3YFKxadzT/QJ5aelqoEHOD9gs0x
JucL4gSSgKYnoWzUpesgj+vmiexNPK5/E8vAeX5kKgDQ5ZTqVa7WbPXuRscUcUV+
83avJOBifC0JZNj8Fmm1+znUGEpmheX5ophONfOf74k4OqjnQmSiHcZpODhIbCNW
854CYAPpyK+VuCNd//PWv71avJbwPHTpDWI0JI9f2OjZO8mSbpHkAi50D8zheNFq
cbOF67xj0wloxNWfv6fyAzhmmAzLXRezXDN1rerkLMrdpm/5iwcvZeOcCCIZIaYA
PRUmp+c/2X9cEDc0fZT5DuWol3+DytcLSe2cGUS5UzuKltfcftwf1f1GSAT2oTEu
jJY87Jwmc60fpIsBDi1ID6x2LX6gwJ+ysW+rgz42+K3OwRHt1AeJGHKFy6/YgHiq
lrZ0+XNmpKZI+EM=
=BOeH
-----END PGP SIGNATURE-----
--=-=-=--


