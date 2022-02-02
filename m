Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nFI4r-0003ZJ-7k
	for mharc-grub-devel@gnu.org; Wed, 02 Feb 2022 11:01:49 -0500
Received: from eggs.gnu.org ([209.51.188.92]:57560)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nFI4o-0003Re-SO
 for grub-devel@gnu.org; Wed, 02 Feb 2022 11:01:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:29600)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nFI4l-0006ZV-PJ
 for grub-devel@gnu.org; Wed, 02 Feb 2022 11:01:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1643817703;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=GU8HqplB6176pRCNEFQ6tpt+q7zNq/JIgz2gbsAKodM=;
 b=OG/etyuQNZQOHRZtcZ5gAE9IxhPp2LCfTLBZA4skGK+ovEs44JntGcxupQWkBfd2p9Rw8t
 pYKoCBlECykrlQMMDmzbRGksaEUAhfjPJeFd7Oe7oRFHOfBre2EyqlonNFhlTSNe4If2kS
 DDKk5LhAdbs7hC0otvewuhcGsLzYmVE=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-663-NMCI1HI0NPSg5mK9g6RoJQ-1; Wed, 02 Feb 2022 11:01:41 -0500
X-MC-Unique: NMCI1HI0NPSg5mK9g6RoJQ-1
Received: by mail-qv1-f69.google.com with SMTP id
 ge15-20020a05621427cf00b00421df9f8f23so19003689qvb.17
 for <grub-devel@gnu.org>; Wed, 02 Feb 2022 08:01:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=GU8HqplB6176pRCNEFQ6tpt+q7zNq/JIgz2gbsAKodM=;
 b=MXmqfO+Yt+rgl1Cc4ph6Ox/arF9yiCKr02l3hH/TXBsW7CZu5Fe8dvVt617FM6q+u9
 tNbpkLp4M6yj75XMs2puzRfSR4tw74eVru8uGi2o0Bv2iGXqo+L6I7lVRLO1m7G7hNJp
 sLuRpmFU5iPSxbGuTkm8iUrn0xhMOy7YugRSYSNTdM3aS8fC0BUIoQIPVEC81/VsskUT
 VvcMSrhp7rQVi5uNL8WUYAq/kxpbclSEe23Oia+uEfJIQezsV7POK21nHpx3APIhvJ9z
 LRdStv196mUHM1HmRDbtuGUebVygfPMJQmclc/fc4cm+6EOGQdB8G1RgABe6svuPg+dE
 XnoQ==
X-Gm-Message-State: AOAM533Y87B+eAzy5PJKCX8rEzjqlV84mbPWGwx5tlMJNqj+U89wBEtd
 NBX6uFeuu56DZVR2oSyKSZ1G8TERKgF9MOOvOFCf3aEbyLemk7ONupLYjYarBDyvhDWunhAWIdO
 8/1zRJwAU3vQ=
X-Received: by 2002:ac8:5905:: with SMTP id 5mr23762072qty.28.1643817700524;
 Wed, 02 Feb 2022 08:01:40 -0800 (PST)
X-Google-Smtp-Source: ABdhPJzmibPQcnYEFDa5BSOyqPavz59ImUazEJSUbizIrPr+v99lWs4RCj72JMHzDXNm05cZa4bKKQ==
X-Received: by 2002:ac8:5905:: with SMTP id 5mr23761895qty.28.1643817698817;
 Wed, 02 Feb 2022 08:01:38 -0800 (PST)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id u16sm6150240qtx.46.2022.02.02.08.01.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Feb 2022 08:01:38 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: Renaud =?utf-8?Q?M=C3=A9trich?= <rmetrich@redhat.com>, grub-devel@gnu.org
Cc: Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH] search: new --efidisk-only option on EFI systems
In-Reply-To: <22046ce8-51f6-5206-dea1-0eae0e9b41c6@redhat.com>
References: <22046ce8-51f6-5206-dea1-0eae0e9b41c6@redhat.com>
Date: Wed, 02 Feb 2022 11:01:33 -0500
Message-ID: <jlg8rutqmua.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.086,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Wed, 02 Feb 2022 16:01:47 -0000

--=-=-=
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Renaud M=C3=A9trich <rmetrich@redhat.com> writes:

> When using 'search' on EFI systems, we sometimes want to exclude devices
> that are not EFI disks (e.g. md, lvm).
> This is typically used when wanting to chainload when having a software
> raid (md) for EFI partition:
> with no option, 'search --file /EFI/redhat/shimx64.efi' sets root envvar
> to 'md/boot_efi' which cannot be used for chainloading since there is no
> effective EFI device behind.
>
> Signed-off-by: Renaud M=C3=A9trich <rmetrich@redhat.com>

The patch fixes the systems in question, and I don't see a way for it to
break other things.

Reviewed-by: Robbie Harwood <rharwood@redhat.com>

Be well,
=2D-Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmH6qt0UHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpEJ9Og/8CqS1BOcsYRMWZ/1EKiYj5Xr5ZOXo
dmSTogaaWs79sSUo7+NfsXbnte3T8gYiU/yCaNCzvsvZ0XqnUyRfEc0+N4quW5VB
EquYh7229P6RX7hd4x+WT8Oz/gzxlXYDupaZYljQybaiBD5fdPJtW/g6cThTEpbt
lF/4E/LYx6+N4NzeRTW5ekxuZ5mLkpqDMba4dRhNSmKca21n91QkAjG+t/tmVV2S
A+LaTIjvQ52soJpIjpVAPKQC8BQ4ihPsxMSJEroFHecGb0Qrp661Gr//00fH2FXl
IAjMiXISUjM3ey1OsLwrwax78Dr8uqLuXuxwxlWGB57ARlSYPLK4BhlbGzfr7dhh
KuuhieNw2fcBD+W12k9ThWpxCEm3RTYTJxlxzHWbvJiMOLcy6IMQu23A5wgJ6Y8D
hbfJT/4VkyzLtRA/hIoUkDOmfdtz0A2zLArT+B7ufxXxpsNU0kvsrmbICVHd6DOg
sY8GsR5jZV7+GQfd2lqz6J4PhhbOZobtnSCZLRyUNAn8QWCiedsnIy4TUgsPCzm2
PS+22npMcNy6Lt7OD357PHVfqetPcI53sloSpf759lu956BShTF+INvkfGvPyA+E
F0T+AFwouGNY3BVpIx6Zz7EUcboO/6Be+QWBFV4dJ44eAn8I2j1603vbYkwQM4LZ
eEbvoGmiovLPuT8=
=QrkU
-----END PGP SIGNATURE-----
--=-=-=--


