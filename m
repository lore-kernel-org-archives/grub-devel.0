Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mrpyG-0002Ka-Aa
	for mharc-grub-devel@gnu.org; Mon, 29 Nov 2021 18:22:04 -0500
Received: from eggs.gnu.org ([209.51.188.92]:36448)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mrpyC-0002JU-Es
 for grub-devel@gnu.org; Mon, 29 Nov 2021 18:22:01 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:52304)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mrpy9-0003Hj-H8
 for grub-devel@gnu.org; Mon, 29 Nov 2021 18:21:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1638228115;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Uu4HJvWOwWc9kMHoMWJDkgLl0gE2byaDlnErQUeoTUA=;
 b=WWhazwgUjDpLFkAbMF6U5aEh+dNsg7dB8k+FS1ydXA5s7QVXKmwLq4Xy2jq53rKmvdGlM7
 uzjzqRxe3H/bDZ1aB7PlGwD5rgYJtwmsrszkVscMGNbrSTn6wLRlxzCNgINzj9zbMMk3C8
 TcAlNNAs+xDoSr+m1/sJN3YqIsvsS98=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-505-qpyY54CePrOkMldl-VuDKw-1; Mon, 29 Nov 2021 18:21:52 -0500
X-MC-Unique: qpyY54CePrOkMldl-VuDKw-1
Received: by mail-qk1-f199.google.com with SMTP id
 a10-20020a05620a066a00b0046742e40049so26570395qkh.14
 for <grub-devel@gnu.org>; Mon, 29 Nov 2021 15:21:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=Uu4HJvWOwWc9kMHoMWJDkgLl0gE2byaDlnErQUeoTUA=;
 b=VF3LQwMn1rdv3p0ExSS9obx3x1Ut4NcpedpJ0b1w/slzJhX23+60MvnvwJUGQohiPa
 IzaG8kVnOq9LACDKAa7OUot1W/PUnFh+122vZwlMQhzSc5iAQE4vJz0op25szPbDTMRf
 hm6g/0xEwt7cgh27GIf3aVCnmxl0Z6aZai+oVzAGnnEA0cmdi1zR3i+roA+7/vo1F39d
 j+7Hg3qZT4bqH+EFi3epsLJ9VFSSTZxiw/n8FYGFPozEsNH1zh3QeRKZbq3UZFXMvTin
 tZLLjnmf6sXpOhp+EEM3zg11ooi6YSdPSBX0TMFLOpM/PnYjdqR8gv3UUu0R2TSjjMXr
 B3cg==
X-Gm-Message-State: AOAM531eAm636tx7F22257JrTs5VB4pDbGBb/32S2kCM9SR8xwHjMi2b
 sFNGWYAsAVoXGYJxSjnMMxBfw0T2ZkPvKbMSeWTwXtHXcy/Vo0iVtVYhcKAdyaC6azSWwDGz2wP
 bF6LIxywMhv4=
X-Received: by 2002:a37:a353:: with SMTP id m80mr42001120qke.7.1638228111143; 
 Mon, 29 Nov 2021 15:21:51 -0800 (PST)
X-Google-Smtp-Source: ABdhPJzQKn0syKPl+iKFMbKR/EiH2XC14ooMkxfEP2OCsbft0OoAHpedPCBSPXaMKn+giWXMSCNxOQ==
X-Received: by 2002:a37:a353:: with SMTP id m80mr42001068qke.7.1638228110391; 
 Mon, 29 Nov 2021 15:21:50 -0800 (PST)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id 9sm8686463qkm.5.2021.11.29.15.21.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 29 Nov 2021 15:21:49 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Daniel Axtens <dja@axtens.net>, grub-devel@gnu.org,
 darren.kenny@oracle.com, ps@pks.im, phcoder@gmail.com
Subject: Re: [PATCH] Drop gnulib fix-base64.patch
In-Reply-To: <20211125170904.j5ivye2atyb44rzm@tomti.i.net-space.pl>
References: <20211028192227.351582-1-rharwood@redhat.com>
 <87wnkydgyk.fsf@dja-thinkpad.axtens.net> <jlgr1b6dfc8.fsf@redhat.com>
 <20211123172038.jnzcb23yq3llaefy@tomti.i.net-space.pl>
 <jlgczmp39k1.fsf@redhat.com>
 <20211125170904.j5ivye2atyb44rzm@tomti.i.net-space.pl>
Date: Mon, 29 Nov 2021 18:21:46 -0500
Message-ID: <jlgy2567dkl.fsf@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.717,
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
X-List-Received-Date: Mon, 29 Nov 2021 23:22:02 -0000

--=-=-=
Content-Type: text/plain

Daniel Kiper <dkiper@net-space.pl> writes:

> Yeah, but I think it would require major overhaul. Does not it? If yes
> then maybe we should consider move to the Kconfig or something like
> that.

Perhaps, but please don't mistake me as volunteering for build system
hacking - I'm mostly just here to upstream patches :)

In the end, I submit that you as the upstream maintainer have should
something you can work with and solve problems in.  If what's there
isn't that, then something needs to change in order for things to get
better - and maybe a major overhaul would be worth it.

Be well,
--Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmGlYIoUHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpEJDww/8DTJoZe/ybB1QD87YpAYJVzuAo7y5
YKHjtN2xRaDcpKuomKzCzeYnbGCO39a/kjy3FvotJqmgU+KXMaRd2FdbLqPf2fNj
4ablkgYHZdkDcXGL1dcjkk+8I2uMGfzNP2zDNsq6Ysy68d5CyhODRUMrJofoh601
EHwA5sm+/BkLzyDk06ny9m+Y8b6/FlbRD99b/7UB2/XxRUHWbLjBnqHjUh3xy44i
6Av11UEF24PgAbLoTw8OEv3UiYsW6INMOTDHkYmznYE2USo6QjlnsNWSEYwIgdFw
TWo0/UVnaEXofe4yxa5khXi9DLTBZMB6YSCdt6hVuPeA8COc94fNyFcYTnL6NrXm
mBqQSAAoyXH9Btj75F5psTF1cz5epGbQFeWhJdKdXlrhlHVgRqYPL0ZNYCgtSCQc
WcyUb8DZ80m6gotcy1kJ16eL1DhCWLG6QASrv/wGsFrSuR5I+PzIKaWcf8sYxr2C
pt4OLgxMgj0H3xnGn+0VszrslP1xO5ve6Up4+1abSqZa3vHrG+6Q+7gImuQYTudg
nv+gExVvowrTPoYzg5PJJJBu7uS/V+J/ggGZP0xn709JINQRKZy5aMWbEDkqaNBd
S389csIBqDc5BwmAJNcseUDe8jl3xdDGFFopCsmCCT2vx7ru5Rj6GVvnlglQJ4Od
y9AdbT4mntRTu34=
=6y4F
-----END PGP SIGNATURE-----
--=-=-=--


