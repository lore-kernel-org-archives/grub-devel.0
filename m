Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nMYHR-00060c-Pv
	for mharc-grub-devel@gnu.org; Tue, 22 Feb 2022 11:44:49 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48468)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nMYHQ-0005xx-I5
 for grub-devel@gnu.org; Tue, 22 Feb 2022 11:44:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:48206)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nMYHO-0001lG-2T
 for grub-devel@gnu.org; Tue, 22 Feb 2022 11:44:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1645548284;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Nnuxvu60WB0X5vLBZR3OaAQgFbVJuXcnIXjWGM0gOFk=;
 b=emF9SJY43KnQgtJoag/2wyuU9U3k9vvItW8q4fq0WWYab3AQfSqBxU88fnG337e94VjOEN
 DEObenZzYanCliEqnT9lu+myEVF9vo3BtPURyWxy6S8VqHxGMrq/QBJnKjJjssYPVJwPz3
 pIWpT7BGipTSmNUJkQc6Pa6sazpE+YA=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-505-GLbJpBDbNaatQDzX_jyvrg-1; Tue, 22 Feb 2022 11:44:43 -0500
X-MC-Unique: GLbJpBDbNaatQDzX_jyvrg-1
Received: by mail-qk1-f198.google.com with SMTP id
 c19-20020a05620a11b300b00648cdeae21aso113176qkk.17
 for <grub-devel@gnu.org>; Tue, 22 Feb 2022 08:44:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=Nnuxvu60WB0X5vLBZR3OaAQgFbVJuXcnIXjWGM0gOFk=;
 b=zXF/8z8YGOHqC11cgWoecWT8QauxB1VX3vEzgDDHwWS9bYUn26WkbkW8LFxGXS8UWi
 liSJgAXcDh3B6Z58w05Oa2eXeGpqHhFbIkqQJTaG1ssR8248cytXE+9QfAYPhqvMZ2CR
 Lv3KhbgSUaEpc2sFWhc8HWc/iZi3kq443ublX9M5xqVysbbnMqTOiBZCzYQHUCa3w6h1
 8w+6HipcyXSLNeiFACEsEwncGJEci5G0gNRHEOa3MRF3hFLiCKJotL2Md0px6T4UwHOs
 sYg17CVt1RdwMPyaPFV4XkvXWMOcFWwzQv9WgwK5iu8FMZA52ZANJXwTdOUD4OjbKoiM
 n3BA==
X-Gm-Message-State: AOAM532mOoomjqMI3q+QZylWohXC+kzD2ZQZMGCD1XkyjNlGFfr/Pt0A
 JsRoi/BpLk9c0+N2fIQIe2iIyzSdQsBekPZp3FBg/qPC2v4UlXh3Y6e5Z5dvHSxnMOF6YrRbqv3
 1929leiCC4as=
X-Received: by 2002:a05:620a:2445:b0:648:ca87:d35a with SMTP id
 h5-20020a05620a244500b00648ca87d35amr8085870qkn.412.1645548281988; 
 Tue, 22 Feb 2022 08:44:41 -0800 (PST)
X-Google-Smtp-Source: ABdhPJyruPf4JrJYx3yKRnmzzAA0dthVBKVcA2dfACwEF3J3/q2ODYxFsb0JjNr2Tw7YCt3YegR3Dg==
X-Received: by 2002:a05:620a:2445:b0:648:ca87:d35a with SMTP id
 h5-20020a05620a244500b00648ca87d35amr8085822qkn.412.1645548280934; 
 Tue, 22 Feb 2022 08:44:40 -0800 (PST)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id s4sm45988qko.113.2022.02.22.08.44.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Feb 2022 08:44:40 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, development@efficientek.com
Subject: Re: [PATCH v5 0/4] Update gnulib and drop some patches
In-Reply-To: <20220222152122.enimol3yrdiufsl4@tomti.i.net-space.pl>
References: <20220216214142.555294-1-rharwood@redhat.com>
 <20220222152122.enimol3yrdiufsl4@tomti.i.net-space.pl>
Date: Tue, 22 Feb 2022 11:44:37 -0500
Message-ID: <jlga6ei6ebu.fsf@redhat.com>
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
X-List-Received-Date: Tue, 22 Feb 2022 16:44:48 -0000

--=-=-=
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Daniel Kiper <dkiper@net-space.pl> writes:

> On Wed, Feb 16, 2022 at 04:41:38PM -0500, Robbie Harwood wrote:
>> Changes in this version:
>>
>> - Include most _GL_* defines from gnulib.  Hopefully we do not need all =
their
>>   prereq logic as well, but I don't know what the compilers we support a=
re, so
>>   please correct that if needed.
>>
>> - Avoid creating empty #defines.
>>
>> - Fix issues with building gnulib's allocation modules observed by Glenn=
.  The
>>   tree now builds warning-free with default cflags for me.
>
> ./configure --target=3Darm-linux-gnueabihf --with-platform=3Dcoreboot --e=
nable-grub-mkfont ...
>
> make ...
>
> ... and you will get this... :-(
>
>   In file included from lib/gnulib/malloc/dynarray_resize.c:25:0:
>   lib/gnulib/malloc/dynarray_resize.c: In function =E2=80=98gl_dynarray_r=
esize=E2=80=99:
>   ../grub-core/lib/gnulib/intprops.h:592:8: error: comparison of unsigned=
 expression < 0 is always false [-Werror=3Dtype-limits]
>      ((b) < 0 \
>           ^
>   ../grub-core/lib/gnulib/intprops.h:536:4: note: in expansion of macro =
=E2=80=98_GL_INT_MULTIPLY_RANGE_OVERFLOW=E2=80=99
>      (overflow (a, b, tmin, tmax) \
>       ^~~~~~~~
>   ../grub-core/lib/gnulib/intprops.h:479:8: note: in expansion of macro =
=E2=80=98_GL_INT_OP_CALC=E2=80=99
>         ? _GL_INT_OP_CALC (a, b, r, op, overflow, unsigned int, st, smin,=
 smax) \
>           ^~~~~~~~~~~~~~~
>   ../grub-core/lib/gnulib/intprops.h:494:7: note: in expansion of macro =
=E2=80=98_GL_INT_OP_WRAPV_SMALLISH=E2=80=99
>        ? _GL_INT_OP_WRAPV_SMALLISH (a, b, r, op, overflow, \
>          ^~~~~~~~~~~~~~~~~~~~~~~~~
>   ../grub-core/lib/gnulib/intprops.h:418:4: note: in expansion of macro =
=E2=80=98_GL_INT_OP_WRAPV=E2=80=99
>       _GL_INT_OP_WRAPV (a, b, r, *, _GL_INT_MULTIPLY_RANGE_OVERFLOW)
>       ^~~~~~~~~~~~~~~~
>   lib/gnulib/malloc/dynarray_resize.c:45:7: note: in expansion of macro =
=E2=80=98INT_MULTIPLY_WRAPV=E2=80=99
>      if (INT_MULTIPLY_WRAPV (size, element_size, &new_size_bytes))
>          ^~~~~~~~~~~~~~~~~~
>   ...

I don't get that, actually.  What OS/gcc?  It's fine with the gcc-11 I'm
using here.

Be well,
=2D-Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmIVEvUUHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpEJ/eg/+JreLffu1DUGMysdHEXUvh1uGRppQ
81wcY0MKzNiPljb6ynIyKBQbAM8k19216dmDBM/Tpto7dT4iujbjEbmNsmBlIEkj
JmDDTRGjjwVxh8ag+1XCEU2I+4pdVy/D6H24qFAiYdd8wWIMWULXeM/8TS1CsKLD
3meItm2XGRhKtfbbUDJDIpn6vHeyXf/8RnA9jScg0TLjQrdFLz9TI2eiNK9N3s9T
3qk1xxj5U5Z61hWirAPatf52nFT1eGwVDl/nBh3i6YEMiAbaK2IB/LatOVW4C+Hr
YsTES7/F1HY5hWnbM7WGbCE17LydrnSv1ARWbgNUfDk555WqDZAwcaVySnEIx2+e
GUVZi1QjB/G61s3ydymQ/zo3HWPPy5UpqcTG1ATJRxAdH+g4H6dPSGMqsA5EDvQ4
rHcsvixfXuq7eMOuAEgg1G2gsqmW18xR4uwVsz4BIKObzkv0LhV6qoeQ7vM84w6Z
0nim0DUJcSCsMiGs1yEi8MouvJ91eI/VkaO2oR8xctu41Wlb7VJY5qnlYRBAp3DL
nRfWR6HfXumobn483LGC3KiIK2QpKUGeYgVSjIe1asOuQqDem1lbyKYWUbYUk18K
O48OK+/OqXJfdh8dgquZz9a0mGZCUCHDbQZKVHHK4VYb15mYn67CtHG7pxXI2UWe
a6BU43SI9fvhrSA=
=zCkB
-----END PGP SIGNATURE-----
--=-=-=--


