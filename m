Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nSkCn-0003pR-G1
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2022 13:41:38 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45468)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nSkCk-0003p5-TY
 for grub-devel@gnu.org; Fri, 11 Mar 2022 13:41:35 -0500
Received: from [2a00:1450:4864:20::531] (port=47066
 helo=mail-ed1-x531.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nSkCj-0005y3-0e
 for grub-devel@gnu.org; Fri, 11 Mar 2022 13:41:34 -0500
Received: by mail-ed1-x531.google.com with SMTP id c25so9815219edj.13
 for <grub-devel@gnu.org>; Fri, 11 Mar 2022 10:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=qHDB0VvW8HfqxdrO5I+UvbqngCpyBFJJGQ79lR5EA9Y=;
 b=KrJvcCImmpawN2UYAK1+cQmuGf8an0ttuiDJBoD/WQI1bVcBJ8aw42oNMSKSd97fry
 a0kvmlaqFjjV7+kNrPVZohEKqGfe66urwOP7uBPQWnZVWxLSmDtC9refJMgH34uXT5S9
 yLdVp6LEPJ5RVER9IQkQ5j1p6gb4Uzv4COrA+iVwWmmbRryTHF7ZkujI5i8wrKE9Sd3a
 8+1EMnd54sskYft9af4kha19ViIuD1mKrQoRcnBa1TEq0cshGCkbiUFcH/unC/KBk5Rw
 fp3rXiX3XZ2Ksc1Tz9e++WWcefFksyMiCGPnmGMck8aGoDmWIrYUS6MCfeg5whl1rw+q
 Wp/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:content-transfer-encoding;
 bh=qHDB0VvW8HfqxdrO5I+UvbqngCpyBFJJGQ79lR5EA9Y=;
 b=zmkv/1sfOeQ0XdPjmxtea1Huds9LKuQRqvknUlfpJZAeUFgZvPjvWNycRZk09hFUKi
 /ypQ++VqH6rZ7pI5LuU73V+2CgpIDoib+VFHYQde+njdFe5YPZel2KEac864ucqEvExM
 qWLyTv9WLwXCMwEFXX5QgV5RZrCQZHkXttYubHUA2206wCpZKCVLtTN9gRJgXr+pHxug
 VLmDyFfBvxgyAYIe1T127743ZrlbHFBHH9FyQF83+yicHK8ccAhfxB5jZ06TTaG1DMDK
 cZ6JsnVc5qZ2NEfq1gIQEwwWfRarCdhsKysJaBVJzjl5XMCXY3Zj+Egf0qkFaiGo18nn
 pdDw==
X-Gm-Message-State: AOAM530ivIq17K0XGAhoNZESLuy8FM2dC3kqK8PQ1HRxNyHgDWZUykn2
 217aE3cZUaS4EdEhFtZ8R2J/axxBu6H25UqPR4aIBiGej2TsNw==
X-Google-Smtp-Source: ABdhPJwkQLjbd85sIfJfJOP19f0N6yn7ZewQLkV61TBrEoFbleVcdb/Sxu2GZQ096NsXtJb4xexLuASopy6WUaMCR0o=
X-Received: by 2002:a50:baa8:0:b0:415:b0bc:6353 with SMTP id
 x37-20020a50baa8000000b00415b0bc6353mr10285272ede.220.1647024084274; Fri, 11
 Mar 2022 10:41:24 -0800 (PST)
MIME-Version: 1.0
References: <20220310233600.25910-1-daniel.kiper@oracle.com>
 <20220310233600.25910-4-daniel.kiper@oracle.com>
In-Reply-To: <20220310233600.25910-4-daniel.kiper@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 11 Mar 2022 19:41:12 +0100
Message-ID: <CAEaD8JNtLndkzqof6Kb88QVzt6g+4ce2ecv3FY2iy=FiYQ_8gg@mail.gmail.com>
Subject: Re: [PATCH 3/6] commands/i386/pc/sendkey: Fix "writing 1 byte into a
 region of size 0" build error
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::531
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x531.google.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 11 Mar 2022 18:41:35 -0000

LGTM

On Fri, Mar 11, 2022 at 12:37 AM Daniel Kiper <daniel.kiper@oracle.com> wro=
te:
>
> Latest GCC may complain in that way:
>
>   commands/i386/pc/sendkey.c: In function =E2=80=98grub_sendkey_postboot=
=E2=80=99:
>   commands/i386/pc/sendkey.c:223:21: error: writing 1 byte into a region =
of size 0 [-Werror=3Dstringop-overflow=3D]
>     223 |   *((char *) 0x41a) =3D 0x1e;
>         |   ~~~~~~~~~~~~~~~~~~^~~~~~
>
> The volatile keyword addition helps and additionally assures us the
> compiler will not optimize out fixed assignments.
>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/commands/i386/pc/sendkey.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/commands/i386/pc/sendkey.c b/grub-core/commands/i3=
86/pc/sendkey.c
> index 26d9acd3d..ab4bca9e9 100644
> --- a/grub-core/commands/i386/pc/sendkey.c
> +++ b/grub-core/commands/i386/pc/sendkey.c
> @@ -220,8 +220,8 @@ grub_sendkey_postboot (void)
>
>    *flags =3D oldflags;
>
> -  *((char *) 0x41a) =3D 0x1e;
> -  *((char *) 0x41c) =3D 0x1e;
> +  *((volatile char *) 0x41a) =3D 0x1e;
> +  *((volatile char *) 0x41c) =3D 0x1e;
>
>    return GRUB_ERR_NONE;
>  }
> @@ -236,8 +236,8 @@ grub_sendkey_preboot (int noret __attribute__ ((unuse=
d)))
>    oldflags =3D *flags;
>
>    /* Set the sendkey.  */
> -  *((char *) 0x41a) =3D 0x1e;
> -  *((char *) 0x41c) =3D keylen + 0x1e;
> +  *((volatile char *) 0x41a) =3D 0x1e;
> +  *((volatile char *) 0x41c) =3D keylen + 0x1e;
>    grub_memcpy ((char *) 0x41e, sendkey, 0x20);
>
>    /* Transform "any ctrl" to "right ctrl" flag.  */
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir 'phcoder' Serbinenko

