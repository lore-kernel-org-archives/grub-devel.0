Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nSilh-0004tE-CR
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2022 12:09:33 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53264)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nSilf-0004pS-85
 for grub-devel@gnu.org; Fri, 11 Mar 2022 12:09:31 -0500
Received: from [2607:f8b0:4864:20::72f] (port=33477
 helo=mail-qk1-x72f.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nSild-0002Rv-BU
 for grub-devel@gnu.org; Fri, 11 Mar 2022 12:09:30 -0500
Received: by mail-qk1-x72f.google.com with SMTP id k125so2079521qkf.0
 for <grub-devel@gnu.org>; Fri, 11 Mar 2022 09:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=JzPh6Y0QYQEJe1eGpz/wNt54phgvpdOpZnbhNvuY4GY=;
 b=jjD8Lg1mY3uUiVu4KlsmK4AIHfG1XSCXlvlLWwKH3I1tDxfJq2bWBP2v3kuhZCwYt+
 VKw2HwWkTyB86uMjLu7+qbibY8GQLhTwXUXWzjkcWpOp34obZvota6sq25ASTt9/aier
 LuTp6MDw+GWesiR5mL45yu2YorFodVA3/Efocb16qJ7XUEuuvaS61Oi7CeVOYrMHsoe0
 ulXBMv2kj4IIDAwF0FIPX83hFYeT1U/q6QlgCKAP3sl131CvsanbCAe4fWyYj32Pa8kv
 E3oaVP0IUoANaZAgpjG5k4/r3AAmI0fLM4/krxFWPtNRERRg5+o6mAs8aAMprZhIuzx6
 C1FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=JzPh6Y0QYQEJe1eGpz/wNt54phgvpdOpZnbhNvuY4GY=;
 b=bet5dsztUR766XJEtKobIZmfusJ5Jp+KeQbUhPguhMzoigVFC2/EB/jnxabOIBn9VR
 Vpr+UGWdn0ZlBxt5EwWzbrxeANKMM4+4XYblLWyU2YUSc2Q6rK6llArCKYyzegs+SKIm
 tsn8dJBubv1zyqOAd/8qyRDxOlJTAyny54tPs2JqNLI6XE+9XWM97CRcj7+NJX5YV2yi
 +/49AGo/j0/CrniUNyxQJZaUvyD18OJ6r424Ful7PlisAoV0iT5Y0TCfXOVXHfbTh+iq
 Q1XG6PTXXI60N69kb6MpbwuShNmXZJAliFCrSnSc66YTwSqX7X5/DGs+1E4QTOAXWe1K
 wqNg==
X-Gm-Message-State: AOAM533I9QbpRWqWTv+pGrpzvm5zromBuaqyfQ3hMA2X3Qo246p1+gnv
 KZx6ArJCsPn/OPoV/of4z5G7Hw==
X-Google-Smtp-Source: ABdhPJwKGy1kytuyoXlrgw3Y/hl5wTbbYnBDe3asqMMLc3sz6eGA8NuJGATkCkp6twOtEUuVNaz7Ug==
X-Received: by 2002:a05:620a:993:b0:67b:1385:242a with SMTP id
 x19-20020a05620a099300b0067b1385242amr7301791qkx.14.1647018567991; 
 Fri, 11 Mar 2022 09:09:27 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 t7-20020a05622a180700b002e0ccf0aa49sm5990922qtc.62.2022.03.11.09.09.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Mar 2022 09:09:27 -0800 (PST)
Date: Fri, 11 Mar 2022 11:09:16 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, rharwood@redhat.com
Subject: Re: [PATCH 3/6] commands/i386/pc/sendkey: Fix "writing 1 byte into
 a region of size 0" build error
Message-ID: <20220311110916.7c3e123b@crass-HP-ZBook-15-G2>
In-Reply-To: <20220310233600.25910-4-daniel.kiper@oracle.com>
References: <20220310233600.25910-1-daniel.kiper@oracle.com>
 <20220310233600.25910-4-daniel.kiper@oracle.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72f
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72f;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72f.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 11 Mar 2022 17:09:31 -0000

On Fri, 11 Mar 2022 00:35:57 +0100
Daniel Kiper <daniel.kiper@oracle.com> wrote:

> Latest GCC may complain in that way:
>=20
>   commands/i386/pc/sendkey.c: In function =E2=80=98grub_sendkey_postboot=
=E2=80=99:
>   commands/i386/pc/sendkey.c:223:21: error: writing 1 byte into a region =
of size 0 [-Werror=3Dstringop-overflow=3D]
>     223 |   *((char *) 0x41a) =3D 0x1e;
>         |   ~~~~~~~~~~~~~~~~~~^~~~~~

I'm curious why I'm not seeing this. It looks like the target was
i386-pc, correct? I'm guessing this is on GCC11. What compiler are you
using? Any extra CFLAGS? Anything else I might need to reproduce?

Glenn

>=20
> The volatile keyword addition helps and additionally assures us the
> compiler will not optimize out fixed assignments.
>=20
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/commands/i386/pc/sendkey.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>=20
> diff --git a/grub-core/commands/i386/pc/sendkey.c b/grub-core/commands/i3=
86/pc/sendkey.c
> index 26d9acd3d..ab4bca9e9 100644
> --- a/grub-core/commands/i386/pc/sendkey.c
> +++ b/grub-core/commands/i386/pc/sendkey.c
> @@ -220,8 +220,8 @@ grub_sendkey_postboot (void)
> =20
>    *flags =3D oldflags;
> =20
> -  *((char *) 0x41a) =3D 0x1e;
> -  *((char *) 0x41c) =3D 0x1e;
> +  *((volatile char *) 0x41a) =3D 0x1e;
> +  *((volatile char *) 0x41c) =3D 0x1e;
> =20
>    return GRUB_ERR_NONE;
>  }
> @@ -236,8 +236,8 @@ grub_sendkey_preboot (int noret __attribute__ ((unuse=
d)))
>    oldflags =3D *flags;
>   =20
>    /* Set the sendkey.  */
> -  *((char *) 0x41a) =3D 0x1e;
> -  *((char *) 0x41c) =3D keylen + 0x1e;
> +  *((volatile char *) 0x41a) =3D 0x1e;
> +  *((volatile char *) 0x41c) =3D keylen + 0x1e;
>    grub_memcpy ((char *) 0x41e, sendkey, 0x20);
> =20
>    /* Transform "any ctrl" to "right ctrl" flag.  */

