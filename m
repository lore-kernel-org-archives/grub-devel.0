Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pGRc8-0000fO-Ue
	for mharc-grub-devel@gnu.org; Fri, 13 Jan 2023 16:29:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1pGRc5-0000f6-7b
 for grub-devel@gnu.org; Fri, 13 Jan 2023 16:29:25 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1pGRc3-0005Uh-B7
 for grub-devel@gnu.org; Fri, 13 Jan 2023 16:29:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1673645362;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=/bxcPuYgmo8yUr7CYirvvLCrYX9ojA3KdFlnrST/MSo=;
 b=hVZwt2h8MLTNbO8vogbal6icKcBPwFTW44t5iA3Lcen3l4mrRKXis42UPLmi7SykfRN3td
 M6RtWrTFSQcNA6xATxcCluxmIwjwgU0MYcvcYyUtTOq/IzUWKWrjVTAQdo9itaX6ALhcvr
 zuCqsNjuPr/vn1Pgy7VsVOmO9nMLH6k=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_128_GCM_SHA256) id
 us-mta-330-UQB2JfuuOHyR4qpOtsDniA-1; Fri, 13 Jan 2023 16:29:20 -0500
X-MC-Unique: UQB2JfuuOHyR4qpOtsDniA-1
Received: by mail-qt1-f198.google.com with SMTP id
 k7-20020ac84747000000b003a87ca26200so10882428qtp.6
 for <grub-devel@gnu.org>; Fri, 13 Jan 2023 13:29:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=mime-version:message-id:date:references:in-reply-to:subject:to:from
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=/bxcPuYgmo8yUr7CYirvvLCrYX9ojA3KdFlnrST/MSo=;
 b=1fEkptwKRTXSvpY6DT6f1++J1sHWGE2E1EIPN78n7EBgQ6dHFrDB/7ZQMwAIDrxHGC
 /bSbcek69u3ouPNS+HlBqBCItmvsNSoSVKaHMuFNYBiG8ANvVgPkP/Gc72sz+wWFRSPh
 6PJDbmUQf5Dky9ls8jjJ387HV1aNhl6hFbOwpeA1nNUMDA8D/4ALrVHNmVR3tG9tYm2Q
 H6JY76sKG8ge0DV+RfwFFDpz3zzlWmWOEj7GQKpO480T1tNOaMHQ1FhmjZBN/4rmYD/7
 4EsgFu4+BnlCAx59GLUpi6LaZwdbe9ZeUAMPCgj+6OAIe5UL03rjj3OEx+eMDU14QacG
 crrQ==
X-Gm-Message-State: AFqh2kqBOSUIPkFv8WWdHAhaWdMu+X/tOmXV25qOMSwU0s5qQGF7vq2C
 O8qS+AwleGAJtSOLyTtLgq+W3vtKyz9hCyMLaYyeYBTYYJi2FhTT6nPbLni3G40LmHSMlU4XNRw
 EA5DOn/AwdgY=
X-Received: by 2002:a05:622a:230e:b0:3a4:e849:a235 with SMTP id
 ck14-20020a05622a230e00b003a4e849a235mr123338583qtb.34.1673645360078; 
 Fri, 13 Jan 2023 13:29:20 -0800 (PST)
X-Google-Smtp-Source: AMrXdXvC8L4fL1tngC4WwXzVaNezQDXh6fi4e099FXTk9b9rwUkN8QTkGSxyln6Kf6MIw17E+eDvsg==
X-Received: by 2002:a05:622a:230e:b0:3a4:e849:a235 with SMTP id
 ck14-20020a05622a230e00b003a4e849a235mr123338535qtb.34.1673645359622; 
 Fri, 13 Jan 2023 13:29:19 -0800 (PST)
Received: from localhost ([2600:4040:520a:8800:7d1c:f0a7:5c44:ed0e])
 by smtp.gmail.com with ESMTPSA id
 d10-20020a05622a100a00b003a526675c07sm8892287qte.52.2023.01.13.13.29.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Jan 2023 13:29:18 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, The development of
 GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v1 2/2] Fix prefix and root on ppc64le CDs
In-Reply-To: <CAEaD8JM9z06geiryQQcRuSFnaSXKtT+TDXZ+67BtnFpTc9uJbA@mail.gmail.com>
References: <20230113202651.15607-1-rharwood@redhat.com>
 <20230113202651.15607-3-rharwood@redhat.com>
 <CAEaD8JM9z06geiryQQcRuSFnaSXKtT+TDXZ+67BtnFpTc9uJbA@mail.gmail.com>
Date: Fri, 13 Jan 2023 16:29:16 -0500
Message-ID: <jlgpmbii0nn.fsf@redhat.com>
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
X-List-Received-Date: Fri, 13 Jan 2023 21:29:26 -0000

--=-=-=
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> writes:

> The ,0 suffix sounds like a bug in a detection
> As for the prefix, can=E2=80=98t we solve it by setting prefix properly.
> If there is really no better solution (doubtful) then it needs to be
> restricted to chrp platforms and even there, probably only a subset

Isn't that what I did?

Be well,
=2D-Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmPBzSwUHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpELNVA//U6uH5jDO4NZ5pweFAylkqoOI4JFQ
m6IwI7oP5Us4aCG4Mszi3YP8ZmYtznj8ckwrXwFnEQHPXORd4AGO7kGkJIoUwJvB
3pFiWZzWMnWpmCwllsxja75SFTR5qYNJs/ahX4lUuTpR5c5KkeAqgR+K49B+qqTO
8uCEk2RKRPIwnYYFdmPNjUSvfeguKh3LRZmpTosNl9lxpbKltrRo6dK0Opt1sddX
QODT2ddYPOjdE7SWlydI7+GQULRcKB5U5h/L0VBi2q31526C+aGvbhFff+2A/fkx
Xw6Ocdfwwrfw5NKXirZ1pHX0dMY3XROEdUCX6carKzXRDG6O7nT9dgvYEk17WMzi
nVTLn+joqfpkNKFN8W2F53g5O+pWbNw6CuuzsJ2j5LaXyNKXIGy3Qgq5LN7Kq9cL
VxsoHPO/4xvvAKQmi8T/fKfQMZTbNU3N2jzVBBcgjEbSnCksk+wsDecgbfNIQno8
uR3AbhjdedQ3jVoqPyoIrDf7Esha59jIZYLIQaP4daq3wcw26jVtaRKn69+exXXh
Ea+gNz2DEDUWStF3sjAtd6Vq+HGSPm7cSQbrJkl6uwPMJIV9xWb/W9YlGP2l3yE7
wo9zWVa3RURogcy4kKdgNWBVTlAySJOfvsuvEzqmCE26zRHZXXjstF90n04kWDBP
N5v6w+YkzOrd7t4=
=qmAo
-----END PGP SIGNATURE-----
--=-=-=--


