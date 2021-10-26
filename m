Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mfSLo-0005OM-28
	for mharc-grub-devel@gnu.org; Tue, 26 Oct 2021 15:43:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44756)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mfSLj-0005Ha-7q
 for grub-devel@gnu.org; Tue, 26 Oct 2021 15:43:08 -0400
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:21755)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mfSLd-0002Na-2q
 for grub-devel@gnu.org; Tue, 26 Oct 2021 15:43:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1635277378;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=jTqWg095LAQ4CiJIb1NNnxLqdl8ivXj9ncYFyXjxw3Q=;
 b=Itdukjkhf5kmib49W6YdcXvvksAj/KSPF4taYeVNAx0Mogwm+BZIzpnZCn3fBeSUi3Stiq
 uNB/OBVB8Bl02PbFq06IqZRdv3kuddJFgJpE+t9FXlcRDoTXk12Hng0ZD2vYTHsCuo6RWB
 X6XJpx/qSUaNqpftTU7DgulXuaER9DY=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-399-pg_YJBwrM8qBh24izAJq1A-1; Tue, 26 Oct 2021 15:42:57 -0400
X-MC-Unique: pg_YJBwrM8qBh24izAJq1A-1
Received: by mail-qv1-f71.google.com with SMTP id
 l5-20020a0cee25000000b003855e29486fso249850qvs.9
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 12:42:57 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=jTqWg095LAQ4CiJIb1NNnxLqdl8ivXj9ncYFyXjxw3Q=;
 b=Sox1v2n3AMyysuwZkVARIyCNAWb81V8jZOr1E0S9hbMihqy4IzQbinzA/y3wRWvohz
 b5uQwbiKiZ+UxSazUeHrNyLsPLOWdptbck6rmOUJ709WcsCfvqQyiQ9LGrm9vz0zF3Ma
 +OpFceVACZ0t/4u/gMkuNaZcqJ/W/rL7NXSA0LjC7lMxwSnmbS5w/iJcaU5Yx0+Uq794
 9atL7BuwMxhUEmETAaZMJjzbQGNZGfF9vqPAiMUN1qE63qT4iirZFNbiBovzv+L2kHUO
 EJ6M1mFcvwpKdSeI1tI8bb2OCsEmjPWeSbOSviO9tT49duG9STaE3EKHAlqhqmISyJFW
 CLNw==
X-Gm-Message-State: AOAM532YtL4V6nt3O6H27a+hfc/6KidLQLFkpnQL621Ew5KmL5oP1FDn
 6Twt97stysSsfagttCIVxUsbkIk4RAciJve0V+RZecV+c7yyU9ysvgSBZASDvCnn9Mc019bIiDQ
 LaURcVxjt0sE=
X-Received: by 2002:a05:620a:284a:: with SMTP id
 h10mr19909292qkp.149.1635277376598; 
 Tue, 26 Oct 2021 12:42:56 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJzBK/1CgfPeWyRB10vBAujljYcePetUfC4oi3lgm59CbYG1n84Sw2jm27AbJYRvB9mNaTkRJg==
X-Received: by 2002:a05:620a:284a:: with SMTP id
 h10mr19909230qkp.149.1635277375755; 
 Tue, 26 Oct 2021 12:42:55 -0700 (PDT)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id 6sm11765595qtz.13.2021.10.26.12.42.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 26 Oct 2021 12:42:55 -0700 (PDT)
From: Robbie Harwood <rharwood@redhat.com>
To: Daniel Axtens <dja@axtens.net>, Peter Jones <pjones@redhat.com>,
 grub-devel@gnu.org
Cc: daniel.kiper@oracle.com
Subject: Re: [PATCH] Retire ChangeLog-2015
In-Reply-To: <87r1omhjno.fsf@dja-thinkpad.axtens.net>
References: <20201120165142.3316403-1-pjones@redhat.com>
 <87r1omhjno.fsf@dja-thinkpad.axtens.net>
Date: Tue, 26 Oct 2021 15:42:54 -0400
Message-ID: <jlg1r47fu81.fsf@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=216.205.24.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 26 Oct 2021 19:43:09 -0000

--=-=-=
Content-Type: text/plain

Daniel Axtens <dja@axtens.net> writes:

>> ChangeLog-2015 has been untouched for nearly 5 years now, and any
>> information in it is purely for historical purposes.  At the same time,
>> grepping for code winds up matching this file quite a bit, almost never
>> accomplishing anything other than cluttering up your grep results.  We
>> don't need this in the main repo, and "git show" will find it if you're
>> looking at the old history of commits on some file.
>>
>> This patch deletes it.
>>
>
> Oh goodness yes, what a great idea. Not having to skip past it in git
> grep would be wonderful.
>
> Reviewed-by: Daniel Axtens <dja@axtens.net>

Reviewed-by: Robbie Harwood <rharwood@redhat.com>

Be well,
--Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmF4Wj4UHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpEKoew/+ISrMuJI79JwoQn8i2eSvVDY/UMhW
bkrS7LssnnAhgG/U5QzVAeFXvG5Yo72ZOd5fymfwADqfpbuT+yPSWlm2bzUINeTP
I/zj5+v2/X7r2DaqhAZRbIAmVuoNao8DdB2mcJMkiUnXBN95aalmUcOhOcGsOIoI
ZT/rzMEnQHbjwwi5bBQcNgsrhvc+IboCe7p01DoGuo2FYkM+VOSpv2IYbgJaYNSq
Umy8+LKkSowxJXsysmkeqo0gpF9Bhhbrg6waCs52IwjI+Qen+Lwb543IpJhvYjB4
0ESpwzLfHQSolEXFxbRZXmQpa4PAhEMJLJACGzb+GBPAPFAZG3ljrZUak2f8jKv0
6QHr2xRb1bGV0miELnkFDlcC3bUcuvQkH/bpJewcknk03r5kuhqdXQ6pFJa0RIo4
xz8VMjt0s5YnV4u0p4aeTxlX7zw+rRmLY8gSSa2XCxeZHtjGsD4iyppiHUi13cJM
Pbi9OlX/0A0UKzbv6Eq2u4iwZ6liRHL6b909lUaR9L2Q2dVlJuxyJRuSLQRdkOAd
E6w7rLY8gL1kEdjb8ef6Vp4iXsYJiunlWA+3M1mLQkP7Z6U0Apn2eTIRRIeVlwPj
q3AuSITf8boCKy0MLRipU7iGlUCiSW4+Hh8Yq3bh5VarCrlsGDu/e4s+yJ8zN6of
T3Egtv8lPJQmTDQ=
=Y5Jr
-----END PGP SIGNATURE-----
--=-=-=--


