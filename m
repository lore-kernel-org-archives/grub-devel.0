Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nEazl-0003fd-Ln
	for mharc-grub-devel@gnu.org; Mon, 31 Jan 2022 13:01:41 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35640)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nEazk-0003aV-3N
 for grub-devel@gnu.org; Mon, 31 Jan 2022 13:01:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:51751)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nEazh-00085X-S4
 for grub-devel@gnu.org; Mon, 31 Jan 2022 13:01:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1643652061;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=vGvXAmao/fYMczYOe7g/Y17IYU3SmGRUKT4aHeE2YNU=;
 b=H2Vbfm5Al5dkjHckRlXdMJXzw3hYiRatrnPC0ZLyHyJCCNy/4QTzocG0OcKtfTx+rf8iTD
 WiDpXLo+ntM6iCiP4nLNgF/NhtnZdwKFdUnEZyitczF6+f9SKxkUpra3qrvucgoeFUlUJK
 PQaTCRyKb0Id60q76QywvNX3d6coi/4=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-115-KSot53uIPNCj4BpJBrZIhQ-1; Mon, 31 Jan 2022 13:00:57 -0500
X-MC-Unique: KSot53uIPNCj4BpJBrZIhQ-1
Received: by mail-qv1-f70.google.com with SMTP id
 x2-20020ad44622000000b0042555fbc04fso13448959qvv.18
 for <grub-devel@gnu.org>; Mon, 31 Jan 2022 10:00:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=vGvXAmao/fYMczYOe7g/Y17IYU3SmGRUKT4aHeE2YNU=;
 b=WPL3zP3+JkZ8b/8ZTM3z54T4tcvKmb68XAQCzM2HjDhN32Iy8HyWMUoxms/OPJ+Duq
 P7McbhFu43N/+wXB5vCR4EQB97AUYenHcb41yrOfMs6NWMZ9ZE2+Oot92jy1DVCnT2RB
 2bDhaA2RN0Q190QgQEG9wfci/YNKmLV02k0o7VIeQXb3hODtPXZKQe8qID1Qgb2MC2+0
 6tipzPILk0TcafSooGlAxkkwFztGH6NlfBC+tiW3kLoDJRQaulqfWhS7NrusUMuPP9nO
 xXqW+v8V6RF9eQilF6dHI+8Ib1H6fJ7UBtBvbCKb+cmUW+Hmb1W/OBpDjPkv57q7Ktcj
 O3hg==
X-Gm-Message-State: AOAM531FZX6c501y27uVg/DG+6bfmsDdecNA5RpSvWpHVyeowOCC3mrL
 tOvp45z0s+ZQ4tJfB1T/QqbQXStaPwaPMRh1qD+O9UJsQVJvuP+H1mwC2vfNEY+ZNxrx7m+lVMB
 7TNMpmviUt90=
X-Received: by 2002:a05:6214:2a85:: with SMTP id
 jr5mr17976501qvb.3.1643652056246; 
 Mon, 31 Jan 2022 10:00:56 -0800 (PST)
X-Google-Smtp-Source: ABdhPJwxgL/gcECEK4DCir9WG0lH+8zZOMYmPAvsxS77KEMHJd2Re/w/SjP7Lr/5/W2NeH+RL/b+ZQ==
X-Received: by 2002:a05:6214:2a85:: with SMTP id
 jr5mr17976413qvb.3.1643652055482; 
 Mon, 31 Jan 2022 10:00:55 -0800 (PST)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id s7sm9212503qki.20.2022.01.31.10.00.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 31 Jan 2022 10:00:55 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: Hans de Goede <hdegoede@redhat.com>, grub-devel@gnu.org
Cc: Hans de Goede <hdegoede@redhat.com>
Subject: Re: [PATCH 1/2] normal/menu: Don't show "Booting `%s'" msg when
 auto-booting with TIMEOUT_STYLE_HIDDEN
In-Reply-To: <20220128103033.74343-2-hdegoede@redhat.com>
References: <20220128103033.74343-1-hdegoede@redhat.com>
 <20220128103033.74343-2-hdegoede@redhat.com>
Date: Mon, 31 Jan 2022 13:00:54 -0500
Message-ID: <jlgy22vpyy1.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.088,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 31 Jan 2022 18:01:40 -0000

--=-=-=
Content-Type: text/plain

Hans de Goede <hdegoede@redhat.com> writes:

> When the user has asked the menu code to be hidden/quiet and the current
> entry is being autobooted because the timeout has expired don't show
> the "Booting `%s'" msg.
>
> This is necessary to let flicker-free boots really be flicker free,
> otherwise the "Booting `%s'" msg will kick the EFI fb into text mode
> and show the msg, breaking the flicker-free experience.
>
> Signed-off-by: Hans de Goede <hdegoede@redhat.com>
> ---
>  grub-core/normal/menu.c | 24 ++++++++++++++++--------
>  1 file changed, 16 insertions(+), 8 deletions(-)

Reviewed-by: Robbie Harwood <rharwood@redhat.com>

Be well,
--Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmH4I9YUHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpELp9RAAiJ7q8YGPZgHuivltHA3e1dlxT6Wv
PsmNRQyhEN96xlHWFpmc92XhnktaLO47luZe5nEBC1P9OuuBpxpSx/OtUC4yV4Ed
ypMGI/t8T236dr+ZPfbFRqW6vseiZqydBtdrWKVclCnZyo3Fk/kWuUHnMPSsm6oT
5I7H3FUaUiWY1dBNAz/IGkxFpQEmwktDW/NTDrzSFCkL+bqNeJcCzROsUuiv7umS
1MgEDe0v9Oq7DoCVcg9YVyMdJR37wf0Doz+iAz1Db86A7zKa0/rZQPCIsSzs6Kft
Nbii7jjbAPmdQxueuq/RZ01vevxW8tuOWmYcG/cstGr9TO9Fw/TtlpXXO+C6ZkeN
hYxMDcjofSpuhU0rFGdQBujhdi5kNMDPaDIXmGutYxS0EbJ4dRT3Jjh+TGJ7RXPJ
a5ccv9rIB4k+3RNTJJmfKyhzHpMbKfIk5HqvyOUubmRMOSArbJ+ZHrXTMBUXDZ/C
9EQ9T+T69/oLj+U4h7s2W0IGv9QqiSiIquWCKGmtyrhy0Bi6TFfRcJpypCR7XHRN
IRhyKmifdyA1DxWYLBV+uf7kzEaSKWEFsyQrdWRSNLEXaTdtlNMd4lhQ6NIOcHo3
Jt6u6Ur/dbRjpP6dUPlgU1OJDdF9LTUFNv9DgVZuzrl3bq7u3rr9+9aPxMEcRifD
zdwzNTLaHMfJK80=
=oKTz
-----END PGP SIGNATURE-----
--=-=-=--


