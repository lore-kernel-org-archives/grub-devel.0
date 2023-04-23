Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pqiTA-0004Yb-6b
	for mharc-grub-devel@gnu.org; Sun, 23 Apr 2023 18:46:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pqiT8-0004YQ-AN
 for grub-devel@gnu.org; Sun, 23 Apr 2023 18:46:06 -0400
Received: from mail-yb1-xb29.google.com ([2607:f8b0:4864:20::b29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pqiT4-0008Nd-GI
 for grub-devel@gnu.org; Sun, 23 Apr 2023 18:46:04 -0400
Received: by mail-yb1-xb29.google.com with SMTP id
 3f1490d57ef6-b951f5e1b3fso2426336276.2
 for <grub-devel@gnu.org>; Sun, 23 Apr 2023 15:46:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1682289960; x=1684881960;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=yZaw7CTk2fID0wPs71SHI64te7+gshHFHEXCHtGW1oY=;
 b=RqbCgfaJG1TZc7NsHUugBMQHa/LjmXLRi28BE+2BtheKYnRlH1J7T1NG/O5ptzZJEm
 yzmkhwRGsSIglpRPTOPJ5ggS6pYqndg1D+6RekgJa3YEJIfBAuvVDmAVZwtk0axjVoMx
 LfrdP3aB1srE1rTGKaI084UHwkZDUOGO9uNo708sxVc0mRPHmW9CC+fv1hE5UYGhepJm
 DlcVH5u0ohD02ym1SozmEbMmx1V0Iy1QgRxARbWFptutEqRkFSdjiZX3YxWoxUibQ/kv
 3j+KFUwgpVf6px2su8lCtVGaJlb03fRKQs1XS/fP8FZthp8uL/4qJMWZ9gdBMTidho7/
 8bnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1682289960; x=1684881960;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=yZaw7CTk2fID0wPs71SHI64te7+gshHFHEXCHtGW1oY=;
 b=IZHvTXjNWdUCwDHG6wCdAESSRL0NJieQYBxXSjb7Q9uCCCbGBz3QuDbyQh9kfxOOiR
 BP8yxTDG9PgR+hHp0B3mAG3XsucjAwiJlpRprnWErAJuXN553ynpNC8BB9AaYragJmJp
 9Rm5m3N1xUTqxRVK6sxe8aZh9ea9SEUUZGIvoxp+sphbv23ZaSOFyrOaOIK5wxAIFoyd
 JI2Q3rbEdgpiiNlaI0qGGp/wk4U9Jz8ZlrGNxU9lY7/hxe56RAsRKaJ/MqgIyXsAZU29
 6eLOVGgV2iNpKQxD1VFfROBjNlpjJa6Zs9EUH1ME1xyijiqg0PwFDP14Oo8iIvHycA5U
 Faow==
X-Gm-Message-State: AAQBX9fTMqHe0P06d+b3k91uR0ux11Rt22lR8zAedrykpOOf5tO3U+KI
 N1x79ov9aepEYVaWbWypQwOGfTH//Chxx3bSzV6P7EgcElqHEA==
X-Google-Smtp-Source: AKy350a9HEMSLkMIgLgGpNP/fUpnICvq1RGO686gtQEz6dx/SBK2PkKWTTwkAWqLGLaUFBKNa++2CYDMD78wz5ArIm4=
X-Received: by 2002:a25:cc01:0:b0:b8e:e422:aa7e with SMTP id
 l1-20020a25cc01000000b00b8ee422aa7emr8222851ybf.14.1682289960342; Sun, 23 Apr
 2023 15:46:00 -0700 (PDT)
MIME-Version: 1.0
References: <1hKFRqQO-qcal79uSN_p8A2NPRFBX2uzL79Y9suL8wIK6t-0lGCVsBfND7DCarxzD3_RR3GzlNXIalnDK_Qf0-gNvgb_-Xh_oCI867XyV2s=@protonmail.com>
In-Reply-To: <1hKFRqQO-qcal79uSN_p8A2NPRFBX2uzL79Y9suL8wIK6t-0lGCVsBfND7DCarxzD3_RR3GzlNXIalnDK_Qf0-gNvgb_-Xh_oCI867XyV2s=@protonmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 24 Apr 2023 00:45:45 +0200
Message-ID: <CAEaD8JPY2CrAB7hRvbXKGKbdfWAWy7rinhKuz07WU55xP3Nx6Q@mail.gmail.com>
Subject: Re: [PATCH] at_keyboard.c: add timeout to fix hang on hp elitebooks
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b29;
 envelope-from=phcoder@gmail.com; helo=mail-yb1-xb29.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Sun, 23 Apr 2023 22:46:06 -0000

LGTM

On Sun, Apr 23, 2023 at 3:39=E2=80=AFPM Riku Viitanen via Grub-devel
<grub-devel@gnu.org> wrote:
>
> This fixes GRUB on Coreboot on HP EliteBooks by implementing
> a 200ms timeout. GRUB used to hang. See: https://ticket.coreboot.org/issu=
es/141
> ---
>  grub-core/term/at_keyboard.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/term/at_keyboard.c b/grub-core/term/at_keyboard.c
> index 597111077..28d1d0a77 100644
> --- a/grub-core/term/at_keyboard.c
> +++ b/grub-core/term/at_keyboard.c
> @@ -42,7 +42,16 @@ keyboard_controller_wait_until_ready (void)
>  {
>    /* 50 us would be enough but our current time resolution is 1ms.  */
>    grub_millisleep (1);
> -  while (! KEYBOARD_COMMAND_ISREADY (grub_inb (KEYBOARD_REG_STATUS)));
> +
> +  unsigned i =3D 200;
> +  while (! KEYBOARD_COMMAND_ISREADY (grub_inb (KEYBOARD_REG_STATUS))) {
> +    grub_millisleep (1);
> +
> +    /* Timeout */
> +    if (! i--) {
> +      break;
> +    }
> +  }
>  }
>
>  static grub_uint8_t
> --
> 2.40.0
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir 'phcoder' Serbinenko

