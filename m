Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mn2rw-0007wY-14
	for mharc-grub-devel@gnu.org; Tue, 16 Nov 2021 13:07:44 -0500
Received: from eggs.gnu.org ([209.51.188.92]:50614)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mn2ru-0007oV-MW
 for grub-devel@gnu.org; Tue, 16 Nov 2021 13:07:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:45416)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mn2rq-0001SV-SH
 for grub-devel@gnu.org; Tue, 16 Nov 2021 13:07:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1637086057;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=HhPpUoZbYmkopPipiFrFgXSn48CYY7gkR4cyFjocn+k=;
 b=Pwi2ksP/jU6v827+oN+hHvspTYkVF7vX0PVdGUXq68v1jyyt7ulMg9Ot3YYQ23ongFmgBA
 0h4TMfv/Hdi/KakMciro1/ohfvJqlUU35ZydNaxgxHtJQDb3hGdKymfMZHxzGFFD4C4WDk
 sknsCM6Mtj9VGN1rCO8pc8/72E9me+I=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-468-f9V440o1ObmbuYycgbv-sg-1; Tue, 16 Nov 2021 13:07:33 -0500
X-MC-Unique: f9V440o1ObmbuYycgbv-sg-1
Received: by mail-qk1-f197.google.com with SMTP id
 o19-20020a05620a22d300b0046754380e8aso14245618qki.13
 for <grub-devel@gnu.org>; Tue, 16 Nov 2021 10:07:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=HhPpUoZbYmkopPipiFrFgXSn48CYY7gkR4cyFjocn+k=;
 b=dRM0G5SDzKMs64zpUKUW9BMbLWtpm24cXgb4q5wdH8/rfM9HfAgUQ5yuwjH8eK68ec
 tij+HekbeWKcSIpwdtnCYb0wBVZ/mtYyr9fV4GX9tSCMPpVwLI6yfabfs+KPydDvk2Of
 ICxUTK5U3/MH3FJm5uqPKURljIdrOAnjG2B/uy8BWw+YPqUN4xWNvWJNzJSauBD52fRE
 leKMPi5H+nEhqoTMLZeTzse6kpaMwwnIrJMJvaeLukLWSVpqgPblF7NiHTCYc9y0PxJa
 t39trUPaCtcm8KGe//6tyHxJ0RWR8rr9R1EK3nfYi4F8cm2Upj571sdcbiTtycqeJzm0
 lzXA==
X-Gm-Message-State: AOAM531YQ+in19PB+DZAnwoeGqTQlnoewqdHxeeh+5TVONJJoZgEMknp
 c8Wm1m+c4ogd4PzBdgGD/Zxd7hCHph3FGg3BPYUWt/Ocu0CxaSB6NWbIVQtOhZFO31Hi98lbFB9
 eQG+HJcHmN7I=
X-Received: by 2002:a05:620a:ce5:: with SMTP id
 c5mr7771542qkj.285.1637086052725; 
 Tue, 16 Nov 2021 10:07:32 -0800 (PST)
X-Google-Smtp-Source: ABdhPJxXfacI1hOWbmDR0pZ+hHTUd7f2ZbAKvA8PMh4vXr7H8KjKODmXCQRGo0iGB+9dx/B8PM7Ypg==
X-Received: by 2002:a05:620a:ce5:: with SMTP id
 c5mr7771482qkj.285.1637086052176; 
 Tue, 16 Nov 2021 10:07:32 -0800 (PST)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id f10sm9288103qkp.135.2021.11.16.10.07.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 16 Nov 2021 10:07:31 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, The
 development of GNU GRUB <grub-devel@gnu.org>, Vladimir 'phcoder'
 Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH 1/2] powerpc-ieee1275: load grub at 8MB, not 2MB
In-Reply-To: <c4ea61c1-9791-1b75-5149-6436d3311cac@physik.fu-berlin.de>
References: <20211116034205.463101-1-dja@axtens.net>
 <20211116034205.463101-2-dja@axtens.net>
 <CAEaD8JPpwPZXU=S+b43_FVpFcWv5Rk-4bg0OZXe8Jc5EgY1nDg@mail.gmail.com>
 <jlg4k8chx9u.fsf@redhat.com>
 <9bb4780b-4d69-8db5-4b8d-70cfe886c9ca@physik.fu-berlin.de>
 <c4ea61c1-9791-1b75-5149-6436d3311cac@physik.fu-berlin.de>
Date: Tue, 16 Nov 2021 13:07:19 -0500
Message-ID: <jlgilwsj7oo.fsf@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.697,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 16 Nov 2021 18:07:42 -0000

--=-=-=
Content-Type: text/plain

John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> writes:

> On 11/16/21 17:48, John Paul Adrian Glaubitz wrote:
>
> I work a commercial Linux vendor myself, but I find it a bit frustrating
> when some people think Linux development should care about commercial use
> cases only.

This is a mischaracterization of what I said - I didn't mention anything
about use cases, commercial or otherwise.  My statement was that we
shouldn't be bound by behavior on retro hardware that we can't test.  If
you're willing and able to test them, that's great and I'll go be quiet.

Be well,
--Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmGT81cUHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpEJo2RAAmrhyA35Ob47HSdQDFD/Yrveef2zd
s17AK42/cXkDyagneRQZXQO93Cnfhwk4MoRRrbaH01qTqcKMXvDHPyFgON2lsC5A
pFa7wGmhfmrIoTSerVkzViTmDgLkgRa2EYPoRL33hJCjz5FEQ0BhIbcGZUGYW31e
cdQobsUvhblwTBZ2I2gnPLWN8yHsDDtuE1PKowsxNxTbok7VM6n5zpjMce+2m9N7
2fORONJn2E+6L/9IXy7JAO/7BUDlqqBmVypuKj5232WCat+rva6Z7JI5SubIb3qz
IJzeIEHDjgpLfMkffS+9athK4GcpcXXQaDYI/csI0EiPLaH5sFvKE0Lw1zShRtdU
CIUEgjMzVbYzzsgXpPZUDl9ffYZa3tFMtA8/izlzIqVbi4oFMblYwDxRtxqqlUmz
gjT7zHb5DbIQgi8GRE1tcrr58X6k9DFze3FA1OUoSlLD4YKdt5vCDbl6uxm0b05S
VpaFtryUvHuWwlNLFwKnIb/AHtd4RyKGEXvv+Oozrlg6XKztHfuRpZYvOtXoJs97
SaSLj1uplcGQyErFY8Xv/RjSfuZUA2R1IXp1u2vdWcau66x0wrvCKBeqySarkfzZ
RC9P73v1rF8U2UYqSw4NTkAfEtIxn91cPODFHbFidC39UWTZBRQotoLS8M1Iz7kz
gFSwrnFrXTtcyQY=
=EYJW
-----END PGP SIGNATURE-----
--=-=-=--


