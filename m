Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ppcTE-0000xO-BR
	for mharc-grub-devel@gnu.org; Thu, 20 Apr 2023 18:09:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ppcTD-0000vB-AV
 for grub-devel@gnu.org; Thu, 20 Apr 2023 18:09:39 -0400
Received: from mail-yb1-xb2d.google.com ([2607:f8b0:4864:20::b2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ppcTB-0007HE-L6
 for grub-devel@gnu.org; Thu, 20 Apr 2023 18:09:39 -0400
Received: by mail-yb1-xb2d.google.com with SMTP id
 3f1490d57ef6-b8f557b241fso167979276.0
 for <grub-devel@gnu.org>; Thu, 20 Apr 2023 15:09:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1682028576; x=1684620576;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Fw45Hgl/GCOvs9OufuU6vdntz+T186szAnHMSLoop6s=;
 b=l/hhKfgCsLxe5a69bkJHrai6wEd2ntNDomebuvfnrQyV3KPrGN7haPHnp/peKvywrD
 kClUlMAoiI3rlBQWCy3BuKLH14emqOsPT9hkTa35Uecv+dxGdPd94FyNO3WCFb2I1UtE
 hPpjmkPe7JoEKLbQwm//0ql2XbdGfpWtkeXLyi0BKQgfB4zlxYHnXVqXnyxbbSBgGmxP
 XXtl3xgvbxUcPqBzvjJvWrUqFEkj1I3lOFLQW1T+AJERteOUejuHwY4ArYUSTOqewNxI
 DniZbdZ+SYfMOkloUUAPy/HJmriV19yhcJSkJz2vJjqmXbxgy4FAh1A7AZg+TeaYvWWB
 gh0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1682028576; x=1684620576;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Fw45Hgl/GCOvs9OufuU6vdntz+T186szAnHMSLoop6s=;
 b=R0j6knhyarMUGAG2LZWnW7u+PeNh6qi08UmlObh9s4H9uvnA6RB1SwZauGz7kqyilP
 hoiaQUDXwJlv6Em+XduPgPTcWYT0iJHHjSeygrncLsvmqNg4Xw4D3tKc5LCFDswqX6Uy
 Ff32q+yMc5YiQGBHVfl137dpT5jeNCKiJ7q8K3Vn1ABUTCN9LJ5Pj5hkTSairv2aqdxD
 InlZofzFrXi154IEYJrL5TGvjtbergKTt4sCefGKU1fNSpV3CoMYhEQsIGzsgX/AwLEm
 6ln5GHvj+7n7bdEvY+LphlIfEYBzI9QhJTrGP2B8ZzTXfdJusZGuqEotQIp9py+AXJ1Z
 kJYw==
X-Gm-Message-State: AAQBX9csE8NoMx/JnP6sL3w5fLX6YqwJiMjLpIm4Iz+VodvqcNZx6jgv
 15Du8eGOtRAaVD41VVzYGv4mpWJTOGKgzDlzTRSVq/Mfi6Q=
X-Google-Smtp-Source: AKy350ax1f+zsyARwkRsA8iHGmOS7AUunJ0351il7tENBG6Qgiq1CBOkA7YAxL7M6Ff5tAR0AdJwDcXFAzAq6WdJ0oI=
X-Received: by 2002:a25:1fc2:0:b0:b92:59f7:297c with SMTP id
 f185-20020a251fc2000000b00b9259f7297cmr433496ybf.32.1682028576128; Thu, 20
 Apr 2023 15:09:36 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1682012254.git.lidong.chen@oracle.com>
 <374ba47a52e485c5708fb0a3d449b9c3c24690f9.1682012254.git.lidong.chen@oracle.com>
In-Reply-To: <374ba47a52e485c5708fb0a3d449b9c3c24690f9.1682012254.git.lidong.chen@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 21 Apr 2023 00:09:23 +0200
Message-ID: <CAEaD8JM3vsF1GbHpsDxBQFKL6w_zX_ar_XTAS-=VsG-CS=mc3g@mail.gmail.com>
Subject: Re: [PATCH 2/4] fs/hfsplus: Prevent out of bound access in catalog
 file
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2d;
 envelope-from=phcoder@gmail.com; helo=mail-yb1-xb2d.google.com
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
X-List-Received-Date: Thu, 20 Apr 2023 22:09:39 -0000

On Thu, Apr 20, 2023 at 8:00=E2=80=AFPM Lidong Chen <lidong.chen@oracle.com=
> wrote:
>
> A corrupted hfsplus can have a catalog key that is out of range.
> This can lead to out of bound access when advancing the pointer to
> access catalog file info.
Can you explain where 6 and 516 come from?
>
> Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
> ---
>  grub-core/fs/hfsplus.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/grub-core/fs/hfsplus.c b/grub-core/fs/hfsplus.c
> index 1ffebc8be..9c1f12574 100644
> --- a/grub-core/fs/hfsplus.c
> +++ b/grub-core/fs/hfsplus.c
> @@ -87,6 +87,9 @@ struct grub_hfsplus_catfile
>  #define HFSPLUS_BTNODE_MINSZ   (1 << 9)
>  #define HFSPLUS_BTNODE_MAXSZ   (1 << 15)
>
> +#define HFSPLUS_CATKEY_MIN_LEN 6
> +#define HFSPLUS_CATKEY_MAX_LEN 516
> +
>  /* Some pre-defined file IDs.  */
>  enum
>    {
> @@ -699,6 +702,13 @@ list_nodes (void *record, void *hook_arg)
>
>    catkey =3D (struct grub_hfsplus_catkey *) record;
>
> +  if (grub_be_to_cpu16 (catkey->keylen) < HFSPLUS_CATKEY_MIN_LEN ||
> +      grub_be_to_cpu16 (catkey->keylen) > HFSPLUS_CATKEY_MAX_LEN)
> +    {
> +      grub_error (GRUB_ERR_BAD_FS, "catalog key length is out of range")=
;
> +      return 1;
> +    }
> +
>    fileinfo =3D
>      (struct grub_hfsplus_catfile *) ((char *) record
>                                      + grub_be_to_cpu16 (catkey->keylen)
> --
> 2.39.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir 'phcoder' Serbinenko

