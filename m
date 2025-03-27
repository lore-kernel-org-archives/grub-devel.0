Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1D690C3600B
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 18:18:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txrnf-0005jW-Nh; Thu, 27 Mar 2025 14:17:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txrnb-0005j5-So
 for grub-devel@gnu.org; Thu, 27 Mar 2025 14:17:53 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txrnX-0002Qe-QI
 for grub-devel@gnu.org; Thu, 27 Mar 2025 14:17:51 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-30bee278c2aso24916021fa.0
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 11:17:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743099465; x=1743704265; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=W1oYHtibJg+1H1aUwZbC6+Z3fOe7JjfJjL08SZQfav4=;
 b=BjGQ0DH94obfCWgV523HOGayollcJoVTN/oAEFCSM7nGQUaw7n28MAFD42ZAsWxaf7
 G+hEmFF6eBNj43bc5QpyRQTQL3BD4HgSNOZ2tq9fIIeBdReJMWpvBUOOQ5ctL/QEwiHB
 wflZFyiJdA0B5rxqGEfYgCTqwuSK8r1BlAEa/3E7kA/GUKtlj+gl7ZGADI5ncejUcDqq
 oE4oUpgLGCamNABIrmv8ekajBhdZDwEuFMMhgwPN490MjsbfJkfiGaCNwjy6K3mz0dyk
 8d2JVPFCaj4sJWaWxNYF3XNGuc4sUa+E36kZ8C9q67eaJz5N8IezEM6cH8iiL8ERZUoc
 vrWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743099465; x=1743704265;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=W1oYHtibJg+1H1aUwZbC6+Z3fOe7JjfJjL08SZQfav4=;
 b=JpAsX9MS+FGs+Dmzry0hOE6MAtgdKkY+RjT3aXGNuwUExlp2TuDG4pzwrmDpVBaZq+
 LvZmXQ5Dy0CXpGwjCVCjmA6QQH7S/pzIyizhRyoD3tA/SnkxY361sR9f+MzRB9F4f6s9
 /FcYXcoKfV/IsGeEXWpwlk9y0sqLlCegbfhGAppqXuE+yb7I8RLjF2DUytZehwpWvANd
 k1wwUM7Jwwbh1ks7KK4MvraSKP2tJLBdxcclX7TMwz7wnzToKnc9gSWqf2Va+qiC0n5Y
 c6EKvB56WCV8683evkfIPPvVXadOhU9VYvocDH9GtQvDD1MVLtqJ+Tzrx5UM5/WNC3/w
 xZAw==
X-Gm-Message-State: AOJu0YyJpu+8uboBUipLd8uj2SdXdCOfCfJrHzMNOolKEbIPUPdkfC6t
 E8MAOdAt1UydkrvpCa5V4TsmqHkELxcWrUiG1xKqRxUQQTknCCxa2+M/mpHtgAYosyBDXpqCVSV
 izTjlm7ErMQaodmUEpLaLnRVewYsT7A==
X-Gm-Gg: ASbGncvGeQXZLKaQCQ0xLJjp04b04EC2HUoNkVoLdZgibuPIc2faNPw1naMTJXmL4w8
 U3pAcoIH1tfTWS/ljYVfSNu+2okc3IAh0hrv9z+Z0h74GziOyjDGxZN0rzHhmX4OgN/5BVNFm+Q
 sgcWWOToEzybRVFY6QCT63EP7lAQ==
X-Google-Smtp-Source: AGHT+IFauR8Uo6JiH8eBYDq2jRUTJ1AOm6qH2cqdfZWtTilxYGGUeYKBYYBjjvEFEKBxF421IMljKybrRpY0Nd5UvqU=
X-Received: by 2002:a2e:9a13:0:b0:309:20da:6188 with SMTP id
 38308e7fff4ca-30dd19e2615mr5746471fa.6.1743099464334; Thu, 27 Mar 2025
 11:17:44 -0700 (PDT)
MIME-Version: 1.0
References: <20250327175635.925615-1-lidong.chen@oracle.com>
 <20250327175635.925615-2-lidong.chen@oracle.com>
In-Reply-To: <20250327175635.925615-2-lidong.chen@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 27 Mar 2025 21:17:35 +0300
X-Gm-Features: AQ5f1JrrxYl0iLzHRnEt0pDz2tqzMYFz4oi9xhHFCDOAHRY8dtDBcK6jqlZlsAo
Message-ID: <CAEaD8JMvc0Qak_1paSkOhvQX9E6nGzz_Xu=ZUFnAHceDPJvzUQ@mail.gmail.com>
Subject: Re: [PATCH 1/5] disk/ldm: Fix memory leaks
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Ross Philipson <ross.philipson@oracle.com>, 
 Lidong Chen <lidong.chen@oracle.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::22e;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============1223612525563375214=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1223612525563375214==
Content-Type: multipart/alternative; boundary="000000000000614593063156f8ab"

--000000000000614593063156f8ab
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-By : Vladimir Serbinenko<phcoder@gmail.com>

Le jeu. 27 mars 2025, 20:57, Lidong Chen via Grub-devel <grub-devel@gnu.org=
>
a =C3=A9crit :

> Fix memory leaks in make_vg() with new helper functions, free_pv()
> and free_lv(). Additionally, correct a check after allocating
> comp->segments->nodes that mistakenly checked lv->segments->nodes
> instead, likely due to a copy-paste error.
>
> Fixes: CID 473878
> Fixes: CID 473884
> Fixes: CID 473889
> Fixes: CID 473890
>
> Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
> ---
>  grub-core/disk/ldm.c | 180 +++++++++++++++++++------------------------
>  1 file changed, 80 insertions(+), 100 deletions(-)
>
> diff --git a/grub-core/disk/ldm.c b/grub-core/disk/ldm.c
> index 048e29cd0..0f4f22aaa 100644
> --- a/grub-core/disk/ldm.c
> +++ b/grub-core/disk/ldm.c
> @@ -179,6 +179,36 @@ gpt_ldm_sector (grub_disk_t dsk)
>    return sector;
>  }
>
> +static void
> +free_pv (struct grub_diskfilter_pv *pv)
> +{
> +  if (pv =3D=3D NULL)
> +    return;
> +
> +  grub_free (pv->internal_id);
> +  grub_free (pv->id.uuid);
> +  grub_free (pv);
> +}
> +
> +static void
> +free_lv (struct grub_diskfilter_lv *lv)
> +{
> +  if (lv =3D=3D NULL)
> +    return;
> +
> +  grub_free (lv->internal_id);
> +  grub_free (lv->name);
> +  grub_free (lv->fullname);
> +  if (lv->segments)
> +    {
> +      unsigned int i;
> +      for (i =3D 0; i < lv->segment_count; i++)
> +       grub_free (lv->segments[i].nodes);
> +      grub_free (lv->segments);
> +    }
> +  grub_free (lv);
> +}
> +
>  static struct grub_diskfilter_vg *
>  make_vg (grub_disk_t disk,
>          const struct grub_ldm_label *label)
> @@ -196,12 +226,8 @@ make_vg (grub_disk_t disk,
>    vg->name =3D grub_malloc (LDM_NAME_STRLEN + 1);
>    vg->uuid =3D grub_malloc (LDM_GUID_STRLEN + 1);
>    if (! vg->uuid || !vg->name)
> -    {
> -      grub_free (vg->uuid);
> -      grub_free (vg->name);
> -      grub_free (vg);
> -      return NULL;
> -    }
> +    goto fail1;
> +
>    grub_memcpy (vg->uuid, label->group_guid, LDM_GUID_STRLEN);
>    grub_memcpy (vg->name, label->group_name, LDM_NAME_STRLEN);
>    vg->name[LDM_NAME_STRLEN] =3D 0;
> @@ -261,7 +287,7 @@ make_vg (grub_disk_t disk,
>           pv->internal_id =3D grub_malloc (sz);
>           if (!pv->internal_id)
>             {
> -             grub_free (pv);
> +             free_pv (pv);
>               goto fail2;
>             }
>           grub_memcpy (pv->internal_id, ptr, (grub_size_t) ptr[0] + 1);
> @@ -271,7 +297,7 @@ make_vg (grub_disk_t disk,
>           if (ptr + *ptr + 1 >=3D vblk[i].dynamic
>               + sizeof (vblk[i].dynamic))
>             {
> -             grub_free (pv);
> +             free_pv (pv);
>               goto fail2;
>             }
>           /* ptr =3D name.  */
> @@ -279,23 +305,21 @@ make_vg (grub_disk_t disk,
>           if (ptr + *ptr + 1
>               >=3D vblk[i].dynamic + sizeof (vblk[i].dynamic))
>             {
> -             grub_free (pv);
> +             free_pv (pv);
>               goto fail2;
>             }
>           pv->id.uuidlen =3D *ptr;
>
>           if (grub_add (pv->id.uuidlen, 1, &sz))
>             {
> -             grub_free (pv->internal_id);
> -             grub_free (pv);
> +             free_pv (pv);
>               goto fail2;
>             }
>
>           pv->id.uuid =3D grub_malloc (sz);
>           if (pv->id.uuid =3D=3D NULL)
>             {
> -             grub_free (pv->internal_id);
> -             grub_free (pv);
> +             free_pv (pv);
>               goto fail2;
>             }
>           grub_memcpy (pv->id.uuid, ptr + 1, pv->id.uuidlen);
> @@ -343,7 +367,7 @@ make_vg (grub_disk_t disk,
>           lv->segments =3D grub_zalloc (sizeof (*lv->segments));
>           if (!lv->segments)
>             {
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>           lv->segments->start_extent =3D 0;
> @@ -354,26 +378,25 @@ make_vg (grub_disk_t disk,
>                                              sizeof
> (*lv->segments->nodes));
>           if (!lv->segments->nodes)
>             {
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>           ptr =3D vblk[i].dynamic;
>           if (ptr + *ptr + 1 >=3D vblk[i].dynamic
>               + sizeof (vblk[i].dynamic))
>             {
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>           if (grub_add (ptr[0], 2, &sz))
>             {
> -             grub_free (lv->segments);
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>           lv->internal_id =3D grub_malloc (sz);
>           if (!lv->internal_id)
>             {
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>           grub_memcpy (lv->internal_id, ptr, ptr[0] + 1);
> @@ -383,20 +406,18 @@ make_vg (grub_disk_t disk,
>           if (ptr + *ptr + 1 >=3D vblk[i].dynamic
>               + sizeof (vblk[i].dynamic))
>             {
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>           if (grub_add (*ptr, 1, &sz))
>             {
> -             grub_free (lv->internal_id);
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>           lv->name =3D grub_malloc (sz);
>           if (!lv->name)
>             {
> -             grub_free (lv->internal_id);
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>           grub_memcpy (lv->name, ptr + 1, *ptr);
> @@ -405,36 +426,28 @@ make_vg (grub_disk_t disk,
>                                          vg->uuid, lv->name);
>           if (!lv->fullname)
>             {
> -             grub_free (lv->internal_id);
> -             grub_free (lv->name);
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>           ptr +=3D *ptr + 1;
>           if (ptr + *ptr + 1
>               >=3D vblk[i].dynamic + sizeof (vblk[i].dynamic))
>             {
> -             grub_free (lv->internal_id);
> -             grub_free (lv->name);
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>           /* ptr =3D volume type.  */
>           ptr +=3D *ptr + 1;
>           if (ptr >=3D vblk[i].dynamic + sizeof (vblk[i].dynamic))
>             {
> -             grub_free (lv->internal_id);
> -             grub_free (lv->name);
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>           /* ptr =3D flags.  */
>           ptr +=3D *ptr + 1;
>           if (ptr >=3D vblk[i].dynamic + sizeof (vblk[i].dynamic))
>             {
> -             grub_free (lv->internal_id);
> -             grub_free (lv->name);
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>
> @@ -443,17 +456,13 @@ make_vg (grub_disk_t disk,
>           /* ptr =3D number of children.  */
>           if (ptr >=3D vblk[i].dynamic + sizeof (vblk[i].dynamic))
>             {
> -             grub_free (lv->internal_id);
> -             grub_free (lv->name);
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>           ptr +=3D *ptr + 1;
>           if (ptr >=3D vblk[i].dynamic + sizeof (vblk[i].dynamic))
>             {
> -             grub_free (lv->internal_id);
> -             grub_free (lv->name);
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>
> @@ -463,9 +472,7 @@ make_vg (grub_disk_t disk,
>               || ptr + *ptr + 1>=3D vblk[i].dynamic
>               + sizeof (vblk[i].dynamic))
>             {
> -             grub_free (lv->internal_id);
> -             grub_free (lv->name);
> -             grub_free (lv);
> +             free_lv (lv);
>               goto fail2;
>             }
>           lv->size =3D read_int (ptr + 1, *ptr);
> @@ -515,18 +522,18 @@ make_vg (grub_disk_t disk,
>           ptr =3D vblk[i].dynamic;
>           if (ptr + *ptr + 1 >=3D vblk[i].dynamic + sizeof (vblk[i].dynam=
ic))
>             {
> -             grub_free (comp);
> +             free_lv (comp);
>               goto fail2;
>             }
>           if (grub_add (ptr[0], 2, &sz))
>             {
> -             grub_free (comp);
> +             free_lv (comp);
>               goto fail2;
>             }
>           comp->internal_id =3D grub_malloc (sz);
>           if (!comp->internal_id)
>             {
> -             grub_free (comp);
> +             free_lv (comp);
>               goto fail2;
>             }
>           grub_memcpy (comp->internal_id, ptr, ptr[0] + 1);
> @@ -535,16 +542,14 @@ make_vg (grub_disk_t disk,
>           ptr +=3D *ptr + 1;
>           if (ptr + *ptr + 1 >=3D vblk[i].dynamic + sizeof (vblk[i].dynam=
ic))
>             {
> -             grub_free (comp->internal_id);
> -             grub_free (comp);
> +             free_lv (comp);
>               goto fail2;
>             }
>           /* ptr =3D name.  */
>           ptr +=3D *ptr + 1;
>           if (ptr + *ptr + 1 >=3D vblk[i].dynamic + sizeof (vblk[i].dynam=
ic))
>             {
> -             grub_free (comp->internal_id);
> -             grub_free (comp);
> +             free_lv (comp);
>               goto fail2;
>             }
>           /* ptr =3D state.  */
> @@ -554,8 +559,7 @@ make_vg (grub_disk_t disk,
>           ptr +=3D 4;
>           if (ptr >=3D vblk[i].dynamic + sizeof (vblk[i].dynamic))
>             {
> -             grub_free (comp->internal_id);
> -             grub_free (comp);
> +             free_lv (comp);
>               goto fail2;
>             }
>
> @@ -563,16 +567,14 @@ make_vg (grub_disk_t disk,
>           ptr +=3D *ptr + 1;
>           if (ptr >=3D vblk[i].dynamic + sizeof (vblk[i].dynamic))
>             {
> -             grub_free (comp->internal_id);
> -             grub_free (comp);
> +             free_lv (comp);
>               goto fail2;
>             }
>           ptr +=3D 8 + 8;
>           if (ptr + *ptr + 1 >=3D vblk[i].dynamic
>               + sizeof (vblk[i].dynamic))
>             {
> -             grub_free (comp->internal_id);
> -             grub_free (comp);
> +             free_lv (comp);
>               goto fail2;
>             }
>           for (lv =3D vg->lvs; lv; lv =3D lv->next)
> @@ -583,8 +585,7 @@ make_vg (grub_disk_t disk,
>             }
>           if (!lv)
>             {
> -             grub_free (comp->internal_id);
> -             grub_free (comp);
> +             free_lv (comp);
>               continue;
>             }
>           comp->size =3D lv->size;
> @@ -596,8 +597,7 @@ make_vg (grub_disk_t disk,
>                                             sizeof (*comp->segments));
>               if (!comp->segments)
>                 {
> -                 grub_free (comp->internal_id);
> -                 grub_free (comp);
> +                 free_lv (comp);
>                   goto fail2;
>                 }
>             }
> @@ -608,8 +608,7 @@ make_vg (grub_disk_t disk,
>               comp->segments =3D grub_malloc (sizeof (*comp->segments));
>               if (!comp->segments)
>                 {
> -                 grub_free (comp->internal_id);
> -                 grub_free (comp);
> +                 free_lv (comp);
>                   goto fail2;
>                 }
>               comp->segments->start_extent =3D 0;
> @@ -624,27 +623,21 @@ make_vg (grub_disk_t disk,
>                 }
>               else
>                 {
> -                 grub_free (comp->segments);
> -                 grub_free (comp->internal_id);
> -                 grub_free (comp);
> +                 free_lv (comp);
>                   goto fail2;
>                 }
>               ptr +=3D *ptr + 1;
>               ptr++;
>               if (!(vblk[i].flags & 0x10))
>                 {
> -                 grub_free (comp->segments);
> -                 grub_free (comp->internal_id);
> -                 grub_free (comp);
> +                 free_lv (comp);
>                   goto fail2;
>                 }
>               if (ptr >=3D vblk[i].dynamic + sizeof (vblk[i].dynamic)
>                   || ptr + *ptr + 1 >=3D vblk[i].dynamic
>                   + sizeof (vblk[i].dynamic))
>                 {
> -                 grub_free (comp->segments);
> -                 grub_free (comp->internal_id);
> -                 grub_free (comp);
> +                 free_lv (comp);
>                   goto fail2;
>                 }
>               comp->segments->stripe_size =3D read_int (ptr + 1, *ptr);
> @@ -652,20 +645,16 @@ make_vg (grub_disk_t disk,
>               if (ptr + *ptr + 1 >=3D vblk[i].dynamic
>                   + sizeof (vblk[i].dynamic))
>                 {
> -                 grub_free (comp->segments);
> -                 grub_free (comp->internal_id);
> -                 grub_free (comp);
> +                 free_lv (comp);
>                   goto fail2;
>                 }
>               comp->segments->node_count =3D read_int (ptr + 1, *ptr);
>               comp->segments->node_alloc =3D comp->segments->node_count;
>               comp->segments->nodes =3D grub_calloc
> (comp->segments->node_alloc,
>                                                    sizeof
> (*comp->segments->nodes));
> -             if (!lv->segments->nodes)
> +             if (comp->segments->nodes =3D=3D NULL)
>                 {
> -                 grub_free (comp->segments);
> -                 grub_free (comp->internal_id);
> -                 grub_free (comp);
> +                 free_lv (comp);
>                   goto fail2;
>                 }
>             }
> @@ -677,20 +666,14 @@ make_vg (grub_disk_t disk,
>               if (grub_mul (lv->segments->node_alloc, 2,
> &lv->segments->node_alloc) ||
>                   grub_mul (lv->segments->node_alloc, sizeof
> (*lv->segments->nodes), &sz))
>                 {
> -                 grub_free (comp->segments->nodes);
> -                 grub_free (comp->segments);
> -                 grub_free (comp->internal_id);
> -                 grub_free (comp);
> +                 free_lv (comp);
>                   goto fail2;
>                 }
>
>               t =3D grub_realloc (lv->segments->nodes, sz);
>               if (!t)
>                 {
> -                 grub_free (comp->segments->nodes);
> -                 grub_free (comp->segments);
> -                 grub_free (comp->internal_id);
> -                 grub_free (comp);
> +                 free_lv (comp);
>                   goto fail2;
>                 }
>               lv->segments->nodes =3D t;
> @@ -830,7 +813,10 @@ make_vg (grub_disk_t disk,
>               comp->segments[comp->segment_count].nodes
>                 =3D grub_malloc (sizeof
> (*comp->segments[comp->segment_count].nodes));
>               if (!comp->segments[comp->segment_count].nodes)
> -               goto fail2;
> +               {
> +                 grub_free (comp->segments);
> +                 goto fail2;
> +               }
>               comp->segments[comp->segment_count].nodes[0] =3D part;
>               comp->segment_count++;
>             }
> @@ -845,25 +831,19 @@ make_vg (grub_disk_t disk,
>      struct grub_diskfilter_pv *pv, *next_pv;
>      for (lv =3D vg->lvs; lv; lv =3D next_lv)
>        {
> -       unsigned i;
> -       for (i =3D 0; i < lv->segment_count; i++)
> -         grub_free (lv->segments[i].nodes);
> -
>         next_lv =3D lv->next;
> -       grub_free (lv->segments);
> -       grub_free (lv->internal_id);
> -       grub_free (lv->name);
> -       grub_free (lv->fullname);
> -       grub_free (lv);
> +       free_lv (lv);
> +
>        }
>      for (pv =3D vg->pvs; pv; pv =3D next_pv)
>        {
>         next_pv =3D pv->next;
> -       grub_free (pv->id.uuid);
> -       grub_free (pv);
> +       free_pv (pv);
>        }
>    }
> + fail1:
>    grub_free (vg->uuid);
> +  grub_free (vg->name);
>    grub_free (vg);
>    return NULL;
>  }
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000614593063156f8ab
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: base64

PGRpdiBkaXI9ImF1dG8iPlJldmlld2VkLUJ5IDogVmxhZGltaXIgU2VyYmluZW5rbyZsdDs8YSBo
cmVmPSJtYWlsdG86cGhjb2RlckBnbWFpbC5jb20iPnBoY29kZXJAZ21haWwuY29tPC9hPiZndDs8
L2Rpdj48YnI+PGRpdiBjbGFzcz0iZ21haWxfcXVvdGUgZ21haWxfcXVvdGVfY29udGFpbmVyIj48
ZGl2IGRpcj0ibHRyIiBjbGFzcz0iZ21haWxfYXR0ciI+TGUgamV1LiAyNyBtYXJzIDIwMjUsIDIw
OjU3LCBMaWRvbmcgQ2hlbiB2aWEgR3J1Yi1kZXZlbCAmbHQ7PGEgaHJlZj0ibWFpbHRvOmdydWIt
ZGV2ZWxAZ251Lm9yZyI+Z3J1Yi1kZXZlbEBnbnUub3JnPC9hPiZndDsgYSDDqWNyaXTCoDo8YnI+
PC9kaXY+PGJsb2NrcXVvdGUgY2xhc3M9ImdtYWlsX3F1b3RlIiBzdHlsZT0ibWFyZ2luOjAgMCAw
IC44ZXg7Ym9yZGVyLWxlZnQ6MXB4ICNjY2Mgc29saWQ7cGFkZGluZy1sZWZ0OjFleCI+Rml4IG1l
bW9yeSBsZWFrcyBpbiBtYWtlX3ZnKCkgd2l0aCBuZXcgaGVscGVyIGZ1bmN0aW9ucywgZnJlZV9w
digpPGJyPg0KYW5kIGZyZWVfbHYoKS4gQWRkaXRpb25hbGx5LCBjb3JyZWN0IGEgY2hlY2sgYWZ0
ZXIgYWxsb2NhdGluZzxicj4NCmNvbXAtJmd0O3NlZ21lbnRzLSZndDtub2RlcyB0aGF0IG1pc3Rh
a2VubHkgY2hlY2tlZCBsdi0mZ3Q7c2VnbWVudHMtJmd0O25vZGVzPGJyPg0KaW5zdGVhZCwgbGlr
ZWx5IGR1ZSB0byBhIGNvcHktcGFzdGUgZXJyb3IuPGJyPg0KPGJyPg0KRml4ZXM6IENJRCA0NzM4
Nzg8YnI+DQpGaXhlczogQ0lEIDQ3Mzg4NDxicj4NCkZpeGVzOiBDSUQgNDczODg5PGJyPg0KRml4
ZXM6IENJRCA0NzM4OTA8YnI+DQo8YnI+DQpTaWduZWQtb2ZmLWJ5OiBMaWRvbmcgQ2hlbiAmbHQ7
PGEgaHJlZj0ibWFpbHRvOmxpZG9uZy5jaGVuQG9yYWNsZS5jb20iIHRhcmdldD0iX2JsYW5rIiBy
ZWw9Im5vcmVmZXJyZXIiPmxpZG9uZy5jaGVuQG9yYWNsZS5jb208L2E+Jmd0Ozxicj4NCi0tLTxi
cj4NCsKgZ3J1Yi1jb3JlL2Rpc2svbGRtLmMgfCAxODAgKysrKysrKysrKysrKysrKysrKy0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLTxicj4NCsKgMSBmaWxlIGNoYW5nZWQsIDgwIGluc2VydGlvbnMo
KyksIDEwMCBkZWxldGlvbnMoLSk8YnI+DQo8YnI+DQpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rp
c2svbGRtLmMgYi9ncnViLWNvcmUvZGlzay9sZG0uYzxicj4NCmluZGV4IDA0OGUyOWNkMC4uMGY0
ZjIyYWFhIDEwMDY0NDxicj4NCi0tLSBhL2dydWItY29yZS9kaXNrL2xkbS5jPGJyPg0KKysrIGIv
Z3J1Yi1jb3JlL2Rpc2svbGRtLmM8YnI+DQpAQCAtMTc5LDYgKzE3OSwzNiBAQCBncHRfbGRtX3Nl
Y3RvciAoZ3J1Yl9kaXNrX3QgZHNrKTxicj4NCsKgIMKgcmV0dXJuIHNlY3Rvcjs8YnI+DQrCoH08
YnI+DQo8YnI+DQorc3RhdGljIHZvaWQ8YnI+DQorZnJlZV9wdiAoc3RydWN0IGdydWJfZGlza2Zp
bHRlcl9wdiAqcHYpPGJyPg0KK3s8YnI+DQorwqAgaWYgKHB2ID09IE5VTEwpPGJyPg0KK8KgIMKg
IHJldHVybjs8YnI+DQorPGJyPg0KK8KgIGdydWJfZnJlZSAocHYtJmd0O2ludGVybmFsX2lkKTs8
YnI+DQorwqAgZ3J1Yl9mcmVlIChwdi0mZ3Q7aWQudXVpZCk7PGJyPg0KK8KgIGdydWJfZnJlZSAo
cHYpOzxicj4NCit9PGJyPg0KKzxicj4NCitzdGF0aWMgdm9pZDxicj4NCitmcmVlX2x2IChzdHJ1
Y3QgZ3J1Yl9kaXNrZmlsdGVyX2x2ICpsdik8YnI+DQorezxicj4NCivCoCBpZiAobHYgPT0gTlVM
TCk8YnI+DQorwqAgwqAgcmV0dXJuOzxicj4NCis8YnI+DQorwqAgZ3J1Yl9mcmVlIChsdi0mZ3Q7
aW50ZXJuYWxfaWQpOzxicj4NCivCoCBncnViX2ZyZWUgKGx2LSZndDtuYW1lKTs8YnI+DQorwqAg
Z3J1Yl9mcmVlIChsdi0mZ3Q7ZnVsbG5hbWUpOzxicj4NCivCoCBpZiAobHYtJmd0O3NlZ21lbnRz
KTxicj4NCivCoCDCoCB7PGJyPg0KK8KgIMKgIMKgIHVuc2lnbmVkIGludCBpOzxicj4NCivCoCDC
oCDCoCBmb3IgKGkgPSAwOyBpICZsdDsgbHYtJmd0O3NlZ21lbnRfY291bnQ7IGkrKyk8YnI+DQor
wqAgwqAgwqAgwqBncnViX2ZyZWUgKGx2LSZndDtzZWdtZW50c1tpXS5ub2Rlcyk7PGJyPg0KK8Kg
IMKgIMKgIGdydWJfZnJlZSAobHYtJmd0O3NlZ21lbnRzKTs8YnI+DQorwqAgwqAgfTxicj4NCivC
oCBncnViX2ZyZWUgKGx2KTs8YnI+DQorfTxicj4NCis8YnI+DQrCoHN0YXRpYyBzdHJ1Y3QgZ3J1
Yl9kaXNrZmlsdGVyX3ZnICo8YnI+DQrCoG1ha2VfdmcgKGdydWJfZGlza190IGRpc2ssPGJyPg0K
wqAgwqAgwqAgwqAgwqBjb25zdCBzdHJ1Y3QgZ3J1Yl9sZG1fbGFiZWwgKmxhYmVsKTxicj4NCkBA
IC0xOTYsMTIgKzIyNiw4IEBAIG1ha2VfdmcgKGdydWJfZGlza190IGRpc2ssPGJyPg0KwqAgwqB2
Zy0mZ3Q7bmFtZSA9IGdydWJfbWFsbG9jIChMRE1fTkFNRV9TVFJMRU4gKyAxKTs8YnI+DQrCoCDC
oHZnLSZndDt1dWlkID0gZ3J1Yl9tYWxsb2MgKExETV9HVUlEX1NUUkxFTiArIDEpOzxicj4NCsKg
IMKgaWYgKCEgdmctJmd0O3V1aWQgfHwgIXZnLSZndDtuYW1lKTxicj4NCi3CoCDCoCB7PGJyPg0K
LcKgIMKgIMKgIGdydWJfZnJlZSAodmctJmd0O3V1aWQpOzxicj4NCi3CoCDCoCDCoCBncnViX2Zy
ZWUgKHZnLSZndDtuYW1lKTs8YnI+DQotwqAgwqAgwqAgZ3J1Yl9mcmVlICh2Zyk7PGJyPg0KLcKg
IMKgIMKgIHJldHVybiBOVUxMOzxicj4NCi3CoCDCoCB9PGJyPg0KK8KgIMKgIGdvdG8gZmFpbDE7
PGJyPg0KKzxicj4NCsKgIMKgZ3J1Yl9tZW1jcHkgKHZnLSZndDt1dWlkLCBsYWJlbC0mZ3Q7Z3Jv
dXBfZ3VpZCwgTERNX0dVSURfU1RSTEVOKTs8YnI+DQrCoCDCoGdydWJfbWVtY3B5ICh2Zy0mZ3Q7
bmFtZSwgbGFiZWwtJmd0O2dyb3VwX25hbWUsIExETV9OQU1FX1NUUkxFTik7PGJyPg0KwqAgwqB2
Zy0mZ3Q7bmFtZVtMRE1fTkFNRV9TVFJMRU5dID0gMDs8YnI+DQpAQCAtMjYxLDcgKzI4Nyw3IEBA
IG1ha2VfdmcgKGdydWJfZGlza190IGRpc2ssPGJyPg0KwqAgwqAgwqAgwqAgwqAgcHYtJmd0O2lu
dGVybmFsX2lkID0gZ3J1Yl9tYWxsb2MgKHN6KTs8YnI+DQrCoCDCoCDCoCDCoCDCoCBpZiAoIXB2
LSZndDtpbnRlcm5hbF9pZCk8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB7PGJyPg0KLcKgIMKgIMKg
IMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChwdik7PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgZnJl
ZV9wdiAocHYpOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIGdvdG8gZmFpbDI7PGJyPg0KwqAg
wqAgwqAgwqAgwqAgwqAgfTxicj4NCsKgIMKgIMKgIMKgIMKgIGdydWJfbWVtY3B5IChwdi0mZ3Q7
aW50ZXJuYWxfaWQsIHB0ciwgKGdydWJfc2l6ZV90KSBwdHJbMF0gKyAxKTs8YnI+DQpAQCAtMjcx
LDcgKzI5Nyw3IEBAIG1ha2VfdmcgKGdydWJfZGlza190IGRpc2ssPGJyPg0KwqAgwqAgwqAgwqAg
wqAgaWYgKHB0ciArICpwdHIgKyAxICZndDs9IHZibGtbaV0uZHluYW1pYzxicj4NCsKgIMKgIMKg
IMKgIMKgIMKgIMKgICsgc2l6ZW9mICh2YmxrW2ldLmR5bmFtaWMpKTxicj4NCsKgIMKgIMKgIMKg
IMKgIMKgIHs8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKHB2KTs8YnI+DQor
wqAgwqAgwqAgwqAgwqAgwqAgwqBmcmVlX3B2IChwdik7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAg
wqAgZ290byBmYWlsMjs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB9PGJyPg0KwqAgwqAgwqAgwqAg
wqAgLyogcHRyID0gbmFtZS7CoCAqLzxicj4NCkBAIC0yNzksMjMgKzMwNSwyMSBAQCBtYWtlX3Zn
IChncnViX2Rpc2tfdCBkaXNrLDxicj4NCsKgIMKgIMKgIMKgIMKgIGlmIChwdHIgKyAqcHRyICsg
MTxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgICZndDs9IHZibGtbaV0uZHluYW1pYyArIHNpemVv
ZiAodmJsa1tpXS5keW5hbWljKSk8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB7PGJyPg0KLcKgIMKg
IMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChwdik7PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKg
ZnJlZV9wdiAocHYpOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIGdvdG8gZmFpbDI7PGJyPg0K
wqAgwqAgwqAgwqAgwqAgwqAgfTxicj4NCsKgIMKgIMKgIMKgIMKgIHB2LSZndDtpZC51dWlkbGVu
ID0gKnB0cjs8YnI+DQo8YnI+DQrCoCDCoCDCoCDCoCDCoCBpZiAoZ3J1Yl9hZGQgKHB2LSZndDtp
ZC51dWlkbGVuLCAxLCAmYW1wO3N6KSk8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB7PGJyPg0KLcKg
IMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChwdi0mZ3Q7aW50ZXJuYWxfaWQpOzxicj4NCi3C
oCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAocHYpOzxicj4NCivCoCDCoCDCoCDCoCDCoCDC
oCDCoGZyZWVfcHYgKHB2KTs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCBnb3RvIGZhaWwyOzxi
cj4NCsKgIMKgIMKgIMKgIMKgIMKgIH08YnI+DQo8YnI+DQrCoCDCoCDCoCDCoCDCoCBwdi0mZ3Q7
aWQudXVpZCA9IGdydWJfbWFsbG9jIChzeik7PGJyPg0KwqAgwqAgwqAgwqAgwqAgaWYgKHB2LSZn
dDtpZC51dWlkID09IE5VTEwpPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgezxicj4NCi3CoCDCoCDC
oCDCoCDCoCDCoCDCoGdydWJfZnJlZSAocHYtJmd0O2ludGVybmFsX2lkKTs8YnI+DQotwqAgwqAg
wqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKHB2KTs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqBm
cmVlX3B2IChwdik7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgZ290byBmYWlsMjs8YnI+DQrC
oCDCoCDCoCDCoCDCoCDCoCB9PGJyPg0KwqAgwqAgwqAgwqAgwqAgZ3J1Yl9tZW1jcHkgKHB2LSZn
dDtpZC51dWlkLCBwdHIgKyAxLCBwdi0mZ3Q7aWQudXVpZGxlbik7PGJyPg0KQEAgLTM0Myw3ICsz
NjcsNyBAQCBtYWtlX3ZnIChncnViX2Rpc2tfdCBkaXNrLDxicj4NCsKgIMKgIMKgIMKgIMKgIGx2
LSZndDtzZWdtZW50cyA9IGdydWJfemFsbG9jIChzaXplb2YgKCpsdi0mZ3Q7c2VnbWVudHMpKTs8
YnI+DQrCoCDCoCDCoCDCoCDCoCBpZiAoIWx2LSZndDtzZWdtZW50cyk8YnI+DQrCoCDCoCDCoCDC
oCDCoCDCoCB7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChsdik7PGJyPg0K
K8KgIMKgIMKgIMKgIMKgIMKgIMKgZnJlZV9sdiAobHYpOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKg
IMKgIGdvdG8gZmFpbDI7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgfTxicj4NCsKgIMKgIMKgIMKg
IMKgIGx2LSZndDtzZWdtZW50cy0mZ3Q7c3RhcnRfZXh0ZW50ID0gMDs8YnI+DQpAQCAtMzU0LDI2
ICszNzgsMjUgQEAgbWFrZV92ZyAoZ3J1Yl9kaXNrX3QgZGlzayw8YnI+DQrCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHNp
emVvZiAoKmx2LSZndDtzZWdtZW50cy0mZ3Q7bm9kZXMpKTs8YnI+DQrCoCDCoCDCoCDCoCDCoCBp
ZiAoIWx2LSZndDtzZWdtZW50cy0mZ3Q7bm9kZXMpPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgezxi
cj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAobHYpOzxicj4NCivCoCDCoCDCoCDC
oCDCoCDCoCDCoGZyZWVfbHYgKGx2KTs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCBnb3RvIGZh
aWwyOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIH08YnI+DQrCoCDCoCDCoCDCoCDCoCBwdHIgPSB2
YmxrW2ldLmR5bmFtaWM7PGJyPg0KwqAgwqAgwqAgwqAgwqAgaWYgKHB0ciArICpwdHIgKyAxICZn
dDs9IHZibGtbaV0uZHluYW1pYzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgICsgc2l6ZW9mICh2
YmxrW2ldLmR5bmFtaWMpKTxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIHs8YnI+DQotwqAgwqAgwqAg
wqAgwqAgwqAgwqBncnViX2ZyZWUgKGx2KTs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqBmcmVl
X2x2IChsdik7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgZ290byBmYWlsMjs8YnI+DQrCoCDC
oCDCoCDCoCDCoCDCoCB9PGJyPg0KwqAgwqAgwqAgwqAgwqAgaWYgKGdydWJfYWRkIChwdHJbMF0s
IDIsICZhbXA7c3opKTxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIHs8YnI+DQotwqAgwqAgwqAgwqAg
wqAgwqAgwqBncnViX2ZyZWUgKGx2LSZndDtzZWdtZW50cyk7PGJyPg0KLcKgIMKgIMKgIMKgIMKg
IMKgIMKgZ3J1Yl9mcmVlIChsdik7PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgZnJlZV9sdiAo
bHYpOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIGdvdG8gZmFpbDI7PGJyPg0KwqAgwqAgwqAg
wqAgwqAgwqAgfTxicj4NCsKgIMKgIMKgIMKgIMKgIGx2LSZndDtpbnRlcm5hbF9pZCA9IGdydWJf
bWFsbG9jIChzeik7PGJyPg0KwqAgwqAgwqAgwqAgwqAgaWYgKCFsdi0mZ3Q7aW50ZXJuYWxfaWQp
PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgezxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJf
ZnJlZSAobHYpOzxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoGZyZWVfbHYgKGx2KTs8YnI+DQrC
oCDCoCDCoCDCoCDCoCDCoCDCoCBnb3RvIGZhaWwyOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIH08
YnI+DQrCoCDCoCDCoCDCoCDCoCBncnViX21lbWNweSAobHYtJmd0O2ludGVybmFsX2lkLCBwdHIs
IHB0clswXSArIDEpOzxicj4NCkBAIC0zODMsMjAgKzQwNiwxOCBAQCBtYWtlX3ZnIChncnViX2Rp
c2tfdCBkaXNrLDxicj4NCsKgIMKgIMKgIMKgIMKgIGlmIChwdHIgKyAqcHRyICsgMSAmZ3Q7PSB2
YmxrW2ldLmR5bmFtaWM8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCArIHNpemVvZiAodmJsa1tp
XS5keW5hbWljKSk8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB7PGJyPg0KLcKgIMKgIMKgIMKgIMKg
IMKgIMKgZ3J1Yl9mcmVlIChsdik7PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgZnJlZV9sdiAo
bHYpOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIGdvdG8gZmFpbDI7PGJyPg0KwqAgwqAgwqAg
wqAgwqAgwqAgfTxicj4NCsKgIMKgIMKgIMKgIMKgIGlmIChncnViX2FkZCAoKnB0ciwgMSwgJmFt
cDtzeikpPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgezxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDC
oGdydWJfZnJlZSAobHYtJmd0O2ludGVybmFsX2lkKTs8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAg
wqBncnViX2ZyZWUgKGx2KTs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqBmcmVlX2x2IChsdik7
PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgZ290byBmYWlsMjs8YnI+DQrCoCDCoCDCoCDCoCDC
oCDCoCB9PGJyPg0KwqAgwqAgwqAgwqAgwqAgbHYtJmd0O25hbWUgPSBncnViX21hbGxvYyAoc3op
Ozxicj4NCsKgIMKgIMKgIMKgIMKgIGlmICghbHYtJmd0O25hbWUpPGJyPg0KwqAgwqAgwqAgwqAg
wqAgwqAgezxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAobHYtJmd0O2ludGVy
bmFsX2lkKTs8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGx2KTs8YnI+DQor
wqAgwqAgwqAgwqAgwqAgwqAgwqBmcmVlX2x2IChsdik7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAg
wqAgZ290byBmYWlsMjs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB9PGJyPg0KwqAgwqAgwqAgwqAg
wqAgZ3J1Yl9tZW1jcHkgKGx2LSZndDtuYW1lLCBwdHIgKyAxLCAqcHRyKTs8YnI+DQpAQCAtNDA1
LDM2ICs0MjYsMjggQEAgbWFrZV92ZyAoZ3J1Yl9kaXNrX3QgZGlzayw8YnI+DQrCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHZnLSZn
dDt1dWlkLCBsdi0mZ3Q7bmFtZSk7PGJyPg0KwqAgwqAgwqAgwqAgwqAgaWYgKCFsdi0mZ3Q7ZnVs
bG5hbWUpPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgezxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDC
oGdydWJfZnJlZSAobHYtJmd0O2ludGVybmFsX2lkKTs8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAg
wqBncnViX2ZyZWUgKGx2LSZndDtuYW1lKTs8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAgwqBncnVi
X2ZyZWUgKGx2KTs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqBmcmVlX2x2IChsdik7PGJyPg0K
wqAgwqAgwqAgwqAgwqAgwqAgwqAgZ290byBmYWlsMjs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB9
PGJyPg0KwqAgwqAgwqAgwqAgwqAgcHRyICs9ICpwdHIgKyAxOzxicj4NCsKgIMKgIMKgIMKgIMKg
IGlmIChwdHIgKyAqcHRyICsgMTxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgICZndDs9IHZibGtb
aV0uZHluYW1pYyArIHNpemVvZiAodmJsa1tpXS5keW5hbWljKSk8YnI+DQrCoCDCoCDCoCDCoCDC
oCDCoCB7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChsdi0mZ3Q7aW50ZXJu
YWxfaWQpOzxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAobHYtJmd0O25hbWUp
Ozxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAobHYpOzxicj4NCivCoCDCoCDC
oCDCoCDCoCDCoCDCoGZyZWVfbHYgKGx2KTs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCBnb3Rv
IGZhaWwyOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIH08YnI+DQrCoCDCoCDCoCDCoCDCoCAvKiBw
dHIgPSB2b2x1bWUgdHlwZS7CoCAqLzxicj4NCsKgIMKgIMKgIMKgIMKgIHB0ciArPSAqcHRyICsg
MTs8YnI+DQrCoCDCoCDCoCDCoCDCoCBpZiAocHRyICZndDs9IHZibGtbaV0uZHluYW1pYyArIHNp
emVvZiAodmJsa1tpXS5keW5hbWljKSk8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB7PGJyPg0KLcKg
IMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChsdi0mZ3Q7aW50ZXJuYWxfaWQpOzxicj4NCi3C
oCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAobHYtJmd0O25hbWUpOzxicj4NCi3CoCDCoCDC
oCDCoCDCoCDCoCDCoGdydWJfZnJlZSAobHYpOzxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoGZy
ZWVfbHYgKGx2KTs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCBnb3RvIGZhaWwyOzxicj4NCsKg
IMKgIMKgIMKgIMKgIMKgIH08YnI+DQrCoCDCoCDCoCDCoCDCoCAvKiBwdHIgPSBmbGFncy7CoCAq
Lzxicj4NCsKgIMKgIMKgIMKgIMKgIHB0ciArPSAqcHRyICsgMTs8YnI+DQrCoCDCoCDCoCDCoCDC
oCBpZiAocHRyICZndDs9IHZibGtbaV0uZHluYW1pYyArIHNpemVvZiAodmJsa1tpXS5keW5hbWlj
KSk8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1
Yl9mcmVlIChsdi0mZ3Q7aW50ZXJuYWxfaWQpOzxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoGdy
dWJfZnJlZSAobHYtJmd0O25hbWUpOzxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJl
ZSAobHYpOzxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoGZyZWVfbHYgKGx2KTs8YnI+DQrCoCDC
oCDCoCDCoCDCoCDCoCDCoCBnb3RvIGZhaWwyOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIH08YnI+
DQo8YnI+DQpAQCAtNDQzLDE3ICs0NTYsMTMgQEAgbWFrZV92ZyAoZ3J1Yl9kaXNrX3QgZGlzayw8
YnI+DQrCoCDCoCDCoCDCoCDCoCAvKiBwdHIgPSBudW1iZXIgb2YgY2hpbGRyZW4uwqAgKi88YnI+
DQrCoCDCoCDCoCDCoCDCoCBpZiAocHRyICZndDs9IHZibGtbaV0uZHluYW1pYyArIHNpemVvZiAo
dmJsa1tpXS5keW5hbWljKSk8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB7PGJyPg0KLcKgIMKgIMKg
IMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChsdi0mZ3Q7aW50ZXJuYWxfaWQpOzxicj4NCi3CoCDCoCDC
oCDCoCDCoCDCoCDCoGdydWJfZnJlZSAobHYtJmd0O25hbWUpOzxicj4NCi3CoCDCoCDCoCDCoCDC
oCDCoCDCoGdydWJfZnJlZSAobHYpOzxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoGZyZWVfbHYg
KGx2KTs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCBnb3RvIGZhaWwyOzxicj4NCsKgIMKgIMKg
IMKgIMKgIMKgIH08YnI+DQrCoCDCoCDCoCDCoCDCoCBwdHIgKz0gKnB0ciArIDE7PGJyPg0KwqAg
wqAgwqAgwqAgwqAgaWYgKHB0ciAmZ3Q7PSB2YmxrW2ldLmR5bmFtaWMgKyBzaXplb2YgKHZibGtb
aV0uZHluYW1pYykpPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgezxicj4NCi3CoCDCoCDCoCDCoCDC
oCDCoCDCoGdydWJfZnJlZSAobHYtJmd0O2ludGVybmFsX2lkKTs8YnI+DQotwqAgwqAgwqAgwqAg
wqAgwqAgwqBncnViX2ZyZWUgKGx2LSZndDtuYW1lKTs8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAg
wqBncnViX2ZyZWUgKGx2KTs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqBmcmVlX2x2IChsdik7
PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgZ290byBmYWlsMjs8YnI+DQrCoCDCoCDCoCDCoCDC
oCDCoCB9PGJyPg0KPGJyPg0KQEAgLTQ2Myw5ICs0NzIsNyBAQCBtYWtlX3ZnIChncnViX2Rpc2tf
dCBkaXNrLDxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIHx8IHB0ciArICpwdHIgKyAxJmd0Oz0g
dmJsa1tpXS5keW5hbWljPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgKyBzaXplb2YgKHZibGtb
aV0uZHluYW1pYykpPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgezxicj4NCi3CoCDCoCDCoCDCoCDC
oCDCoCDCoGdydWJfZnJlZSAobHYtJmd0O2ludGVybmFsX2lkKTs8YnI+DQotwqAgwqAgwqAgwqAg
wqAgwqAgwqBncnViX2ZyZWUgKGx2LSZndDtuYW1lKTs8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAg
wqBncnViX2ZyZWUgKGx2KTs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqBmcmVlX2x2IChsdik7
PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgZ290byBmYWlsMjs8YnI+DQrCoCDCoCDCoCDCoCDC
oCDCoCB9PGJyPg0KwqAgwqAgwqAgwqAgwqAgbHYtJmd0O3NpemUgPSByZWFkX2ludCAocHRyICsg
MSwgKnB0cik7PGJyPg0KQEAgLTUxNSwxOCArNTIyLDE4IEBAIG1ha2VfdmcgKGdydWJfZGlza190
IGRpc2ssPGJyPg0KwqAgwqAgwqAgwqAgwqAgcHRyID0gdmJsa1tpXS5keW5hbWljOzxicj4NCsKg
IMKgIMKgIMKgIMKgIGlmIChwdHIgKyAqcHRyICsgMSAmZ3Q7PSB2YmxrW2ldLmR5bmFtaWMgKyBz
aXplb2YgKHZibGtbaV0uZHluYW1pYykpPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgezxicj4NCi3C
oCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAoY29tcCk7PGJyPg0KK8KgIMKgIMKgIMKgIMKg
IMKgIMKgZnJlZV9sdiAoY29tcCk7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgZ290byBmYWls
Mjs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB9PGJyPg0KwqAgwqAgwqAgwqAgwqAgaWYgKGdydWJf
YWRkIChwdHJbMF0sIDIsICZhbXA7c3opKTxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIHs8YnI+DQot
wqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGNvbXApOzxicj4NCivCoCDCoCDCoCDCoCDC
oCDCoCDCoGZyZWVfbHYgKGNvbXApOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIGdvdG8gZmFp
bDI7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgfTxicj4NCsKgIMKgIMKgIMKgIMKgIGNvbXAtJmd0
O2ludGVybmFsX2lkID0gZ3J1Yl9tYWxsb2MgKHN6KTs8YnI+DQrCoCDCoCDCoCDCoCDCoCBpZiAo
IWNvbXAtJmd0O2ludGVybmFsX2lkKTxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIHs8YnI+DQotwqAg
wqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGNvbXApOzxicj4NCivCoCDCoCDCoCDCoCDCoCDC
oCDCoGZyZWVfbHYgKGNvbXApOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIGdvdG8gZmFpbDI7
PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgfTxicj4NCsKgIMKgIMKgIMKgIMKgIGdydWJfbWVtY3B5
IChjb21wLSZndDtpbnRlcm5hbF9pZCwgcHRyLCBwdHJbMF0gKyAxKTs8YnI+DQpAQCAtNTM1LDE2
ICs1NDIsMTQgQEAgbWFrZV92ZyAoZ3J1Yl9kaXNrX3QgZGlzayw8YnI+DQrCoCDCoCDCoCDCoCDC
oCBwdHIgKz0gKnB0ciArIDE7PGJyPg0KwqAgwqAgwqAgwqAgwqAgaWYgKHB0ciArICpwdHIgKyAx
ICZndDs9IHZibGtbaV0uZHluYW1pYyArIHNpemVvZiAodmJsa1tpXS5keW5hbWljKSk8YnI+DQrC
oCDCoCDCoCDCoCDCoCDCoCB7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChj
b21wLSZndDtpbnRlcm5hbF9pZCk7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVl
IChjb21wKTs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqBmcmVlX2x2IChjb21wKTs8YnI+DQrC
oCDCoCDCoCDCoCDCoCDCoCDCoCBnb3RvIGZhaWwyOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIH08
YnI+DQrCoCDCoCDCoCDCoCDCoCAvKiBwdHIgPSBuYW1lLsKgICovPGJyPg0KwqAgwqAgwqAgwqAg
wqAgcHRyICs9ICpwdHIgKyAxOzxicj4NCsKgIMKgIMKgIMKgIMKgIGlmIChwdHIgKyAqcHRyICsg
MSAmZ3Q7PSB2YmxrW2ldLmR5bmFtaWMgKyBzaXplb2YgKHZibGtbaV0uZHluYW1pYykpPGJyPg0K
wqAgwqAgwqAgwqAgwqAgwqAgezxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAo
Y29tcC0mZ3Q7aW50ZXJuYWxfaWQpOzxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJl
ZSAoY29tcCk7PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgZnJlZV9sdiAoY29tcCk7PGJyPg0K
wqAgwqAgwqAgwqAgwqAgwqAgwqAgZ290byBmYWlsMjs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB9
PGJyPg0KwqAgwqAgwqAgwqAgwqAgLyogcHRyID0gc3RhdGUuwqAgKi88YnI+DQpAQCAtNTU0LDgg
KzU1OSw3IEBAIG1ha2VfdmcgKGdydWJfZGlza190IGRpc2ssPGJyPg0KwqAgwqAgwqAgwqAgwqAg
cHRyICs9IDQ7PGJyPg0KwqAgwqAgwqAgwqAgwqAgaWYgKHB0ciAmZ3Q7PSB2YmxrW2ldLmR5bmFt
aWMgKyBzaXplb2YgKHZibGtbaV0uZHluYW1pYykpPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgezxi
cj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAoY29tcC0mZ3Q7aW50ZXJuYWxfaWQp
Ozxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAoY29tcCk7PGJyPg0KK8KgIMKg
IMKgIMKgIMKgIMKgIMKgZnJlZV9sdiAoY29tcCk7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAg
Z290byBmYWlsMjs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB9PGJyPg0KPGJyPg0KQEAgLTU2Mywx
NiArNTY3LDE0IEBAIG1ha2VfdmcgKGdydWJfZGlza190IGRpc2ssPGJyPg0KwqAgwqAgwqAgwqAg
wqAgcHRyICs9ICpwdHIgKyAxOzxicj4NCsKgIMKgIMKgIMKgIMKgIGlmIChwdHIgJmd0Oz0gdmJs
a1tpXS5keW5hbWljICsgc2l6ZW9mICh2YmxrW2ldLmR5bmFtaWMpKTxicj4NCsKgIMKgIMKgIMKg
IMKgIMKgIHs8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGNvbXAtJmd0O2lu
dGVybmFsX2lkKTs8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGNvbXApOzxi
cj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoGZyZWVfbHYgKGNvbXApOzxicj4NCsKgIMKgIMKgIMKg
IMKgIMKgIMKgIGdvdG8gZmFpbDI7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgfTxicj4NCsKgIMKg
IMKgIMKgIMKgIHB0ciArPSA4ICsgODs8YnI+DQrCoCDCoCDCoCDCoCDCoCBpZiAocHRyICsgKnB0
ciArIDEgJmd0Oz0gdmJsa1tpXS5keW5hbWljPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgKyBz
aXplb2YgKHZibGtbaV0uZHluYW1pYykpPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgezxicj4NCi3C
oCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAoY29tcC0mZ3Q7aW50ZXJuYWxfaWQpOzxicj4N
Ci3CoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAoY29tcCk7PGJyPg0KK8KgIMKgIMKgIMKg
IMKgIMKgIMKgZnJlZV9sdiAoY29tcCk7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgZ290byBm
YWlsMjs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB9PGJyPg0KwqAgwqAgwqAgwqAgwqAgZm9yIChs
diA9IHZnLSZndDtsdnM7IGx2OyBsdiA9IGx2LSZndDtuZXh0KTxicj4NCkBAIC01ODMsOCArNTg1
LDcgQEAgbWFrZV92ZyAoZ3J1Yl9kaXNrX3QgZGlzayw8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB9
PGJyPg0KwqAgwqAgwqAgwqAgwqAgaWYgKCFsdik8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB7PGJy
Pg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChjb21wLSZndDtpbnRlcm5hbF9pZCk7
PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChjb21wKTs8YnI+DQorwqAgwqAg
wqAgwqAgwqAgwqAgwqBmcmVlX2x2IChjb21wKTs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCBj
b250aW51ZTs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCB9PGJyPg0KwqAgwqAgwqAgwqAgwqAgY29t
cC0mZ3Q7c2l6ZSA9IGx2LSZndDtzaXplOzxicj4NCkBAIC01OTYsOCArNTk3LDcgQEAgbWFrZV92
ZyAoZ3J1Yl9kaXNrX3QgZGlzayw8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCBzaXplb2YgKCpjb21wLSZndDtzZWdt
ZW50cykpOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIGlmICghY29tcC0mZ3Q7c2VnbWVudHMp
PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgezxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoGdydWJfZnJlZSAoY29tcC0mZ3Q7aW50ZXJuYWxfaWQpOzxicj4NCi3CoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAoY29tcCk7PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgZnJlZV9sdiAoY29tcCk7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
Z290byBmYWlsMjs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCB9PGJyPg0KwqAgwqAgwqAg
wqAgwqAgwqAgfTxicj4NCkBAIC02MDgsOCArNjA4LDcgQEAgbWFrZV92ZyAoZ3J1Yl9kaXNrX3Qg
ZGlzayw8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCBjb21wLSZndDtzZWdtZW50cyA9IGdydWJf
bWFsbG9jIChzaXplb2YgKCpjb21wLSZndDtzZWdtZW50cykpOzxicj4NCsKgIMKgIMKgIMKgIMKg
IMKgIMKgIGlmICghY29tcC0mZ3Q7c2VnbWVudHMpPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgezxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAoY29tcC0mZ3Q7
aW50ZXJuYWxfaWQpOzxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfZnJlZSAo
Y29tcCk7PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgZnJlZV9sdiAoY29tcCk7PGJy
Pg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgZ290byBmYWlsMjs8YnI+DQrCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCB9PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgY29tcC0mZ3Q7c2VnbWVu
dHMtJmd0O3N0YXJ0X2V4dGVudCA9IDA7PGJyPg0KQEAgLTYyNCwyNyArNjIzLDIxIEBAIG1ha2Vf
dmcgKGdydWJfZGlza190IGRpc2ssPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgfTxicj4N
CsKgIMKgIMKgIMKgIMKgIMKgIMKgIGVsc2U8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCB7
PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChjb21wLSZndDtzZWdt
ZW50cyk7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChjb21wLSZn
dDtpbnRlcm5hbF9pZCk7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVl
IChjb21wKTs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBmcmVlX2x2IChjb21wKTs8
YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCBnb3RvIGZhaWwyOzxicj4NCsKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIH08YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCBwdHIgKz0gKnB0ciAr
IDE7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgcHRyKys7PGJyPg0KwqAgwqAgwqAgwqAgwqAg
wqAgwqAgaWYgKCEodmJsa1tpXS5mbGFncyAmYW1wOyAweDEwKSk8YnI+DQrCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCB7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChj
b21wLSZndDtzZWdtZW50cyk7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9m
cmVlIChjb21wLSZndDtpbnRlcm5hbF9pZCk7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgZ3J1Yl9mcmVlIChjb21wKTs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBmcmVl
X2x2IChjb21wKTs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCBnb3RvIGZhaWwyOzxi
cj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIH08YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCBp
ZiAocHRyICZndDs9IHZibGtbaV0uZHluYW1pYyArIHNpemVvZiAodmJsa1tpXS5keW5hbWljKTxi
cj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIHx8IHB0ciArICpwdHIgKyAxICZndDs9IHZi
bGtbaV0uZHluYW1pYzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgICsgc2l6ZW9mICh2
YmxrW2ldLmR5bmFtaWMpKTxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIHs8YnI+DQotwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGNvbXAtJmd0O3NlZ21lbnRzKTs8YnI+
DQotwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGNvbXAtJmd0O2ludGVybmFs
X2lkKTs8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGNvbXApOzxi
cj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGZyZWVfbHYgKGNvbXApOzxicj4NCsKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIGdvdG8gZmFpbDI7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgfTxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIGNvbXAtJmd0O3NlZ21lbnRzLSZndDtz
dHJpcGVfc2l6ZSA9IHJlYWRfaW50IChwdHIgKyAxLCAqcHRyKTs8YnI+DQpAQCAtNjUyLDIwICs2
NDUsMTYgQEAgbWFrZV92ZyAoZ3J1Yl9kaXNrX3QgZGlzayw8YnI+DQrCoCDCoCDCoCDCoCDCoCDC
oCDCoCBpZiAocHRyICsgKnB0ciArIDEgJmd0Oz0gdmJsa1tpXS5keW5hbWljPGJyPg0KwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgKyBzaXplb2YgKHZibGtbaV0uZHluYW1pYykpPGJyPg0KwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgezxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGdy
dWJfZnJlZSAoY29tcC0mZ3Q7c2VnbWVudHMpOzxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoGdydWJfZnJlZSAoY29tcC0mZ3Q7aW50ZXJuYWxfaWQpOzxicj4NCi3CoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoGdydWJfZnJlZSAoY29tcCk7PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgZnJlZV9sdiAoY29tcCk7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgZ290
byBmYWlsMjs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCB9PGJyPg0KwqAgwqAgwqAgwqAg
wqAgwqAgwqAgY29tcC0mZ3Q7c2VnbWVudHMtJmd0O25vZGVfY291bnQgPSByZWFkX2ludCAocHRy
ICsgMSwgKnB0cik7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgY29tcC0mZ3Q7c2VnbWVudHMt
Jmd0O25vZGVfYWxsb2MgPSBjb21wLSZndDtzZWdtZW50cy0mZ3Q7bm9kZV9jb3VudDs8YnI+DQrC
oCDCoCDCoCDCoCDCoCDCoCDCoCBjb21wLSZndDtzZWdtZW50cy0mZ3Q7bm9kZXMgPSBncnViX2Nh
bGxvYyAoY29tcC0mZ3Q7c2VnbWVudHMtJmd0O25vZGVfYWxsb2MsPGJyPg0KwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqBzaXplb2YgKCpjb21wLSZndDtzZWdtZW50cy0mZ3Q7bm9kZXMpKTs8YnI+DQotwqAg
wqAgwqAgwqAgwqAgwqAgwqBpZiAoIWx2LSZndDtzZWdtZW50cy0mZ3Q7bm9kZXMpPGJyPg0KK8Kg
IMKgIMKgIMKgIMKgIMKgIMKgaWYgKGNvbXAtJmd0O3NlZ21lbnRzLSZndDtub2RlcyA9PSBOVUxM
KTxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIHs8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqBncnViX2ZyZWUgKGNvbXAtJmd0O3NlZ21lbnRzKTs8YnI+DQotwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGNvbXAtJmd0O2ludGVybmFsX2lkKTs8YnI+DQotwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGNvbXApOzxicj4NCivCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoGZyZWVfbHYgKGNvbXApOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIGdvdG8gZmFpbDI7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgfTxicj4NCsKg
IMKgIMKgIMKgIMKgIMKgIH08YnI+DQpAQCAtNjc3LDIwICs2NjYsMTQgQEAgbWFrZV92ZyAoZ3J1
Yl9kaXNrX3QgZGlzayw8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCBpZiAoZ3J1Yl9tdWwgKGx2
LSZndDtzZWdtZW50cy0mZ3Q7bm9kZV9hbGxvYywgMiwgJmFtcDtsdi0mZ3Q7c2VnbWVudHMtJmd0
O25vZGVfYWxsb2MpIHx8PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgZ3J1Yl9tdWwg
KGx2LSZndDtzZWdtZW50cy0mZ3Q7bm9kZV9hbGxvYywgc2l6ZW9mICgqbHYtJmd0O3NlZ21lbnRz
LSZndDtub2RlcyksICZhbXA7c3opKTxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIHs8YnI+
DQotwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGNvbXAtJmd0O3NlZ21lbnRz
LSZndDtub2Rlcyk7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChj
b21wLSZndDtzZWdtZW50cyk7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1Yl9m
cmVlIChjb21wLSZndDtpbnRlcm5hbF9pZCk7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgZ3J1Yl9mcmVlIChjb21wKTs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBmcmVl
X2x2IChjb21wKTs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCBnb3RvIGZhaWwyOzxi
cj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIH08YnI+DQo8YnI+DQrCoCDCoCDCoCDCoCDCoCDC
oCDCoCB0ID0gZ3J1Yl9yZWFsbG9jIChsdi0mZ3Q7c2VnbWVudHMtJmd0O25vZGVzLCBzeik7PGJy
Pg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgaWYgKCF0KTxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIHs8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGNvbXAtJmd0
O3NlZ21lbnRzLSZndDtub2Rlcyk7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgZ3J1
Yl9mcmVlIChjb21wLSZndDtzZWdtZW50cyk7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgZ3J1Yl9mcmVlIChjb21wLSZndDtpbnRlcm5hbF9pZCk7PGJyPg0KLcKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChjb21wKTs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqBmcmVlX2x2IChjb21wKTs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCBnb3Rv
IGZhaWwyOzxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIH08YnI+DQrCoCDCoCDCoCDCoCDC
oCDCoCDCoCBsdi0mZ3Q7c2VnbWVudHMtJmd0O25vZGVzID0gdDs8YnI+DQpAQCAtODMwLDcgKzgx
MywxMCBAQCBtYWtlX3ZnIChncnViX2Rpc2tfdCBkaXNrLDxicj4NCsKgIMKgIMKgIMKgIMKgIMKg
IMKgIGNvbXAtJmd0O3NlZ21lbnRzW2NvbXAtJmd0O3NlZ21lbnRfY291bnRdLm5vZGVzPGJyPg0K
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgPSBncnViX21hbGxvYyAoc2l6ZW9mICgqY29tcC0mZ3Q7
c2VnbWVudHNbY29tcC0mZ3Q7c2VnbWVudF9jb3VudF0ubm9kZXMpKTs8YnI+DQrCoCDCoCDCoCDC
oCDCoCDCoCDCoCBpZiAoIWNvbXAtJmd0O3NlZ21lbnRzW2NvbXAtJmd0O3NlZ21lbnRfY291bnRd
Lm5vZGVzKTxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGdvdG8gZmFpbDI7PGJyPg0KK8Kg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgezxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGdy
dWJfZnJlZSAoY29tcC0mZ3Q7c2VnbWVudHMpOzxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoGdvdG8gZmFpbDI7PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgfTxicj4NCsKgIMKg
IMKgIMKgIMKgIMKgIMKgIGNvbXAtJmd0O3NlZ21lbnRzW2NvbXAtJmd0O3NlZ21lbnRfY291bnRd
Lm5vZGVzWzBdID0gcGFydDs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCBjb21wLSZndDtzZWdt
ZW50X2NvdW50Kys7PGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgfTxicj4NCkBAIC04NDUsMjUgKzgz
MSwxOSBAQCBtYWtlX3ZnIChncnViX2Rpc2tfdCBkaXNrLDxicj4NCsKgIMKgIMKgc3RydWN0IGdy
dWJfZGlza2ZpbHRlcl9wdiAqcHYsICpuZXh0X3B2Ozxicj4NCsKgIMKgIMKgZm9yIChsdiA9IHZn
LSZndDtsdnM7IGx2OyBsdiA9IG5leHRfbHYpPGJyPg0KwqAgwqAgwqAgwqB7PGJyPg0KLcKgIMKg
IMKgIMKgdW5zaWduZWQgaTs8YnI+DQotwqAgwqAgwqAgwqBmb3IgKGkgPSAwOyBpICZsdDsgbHYt
Jmd0O3NlZ21lbnRfY291bnQ7IGkrKyk8YnI+DQotwqAgwqAgwqAgwqAgwqBncnViX2ZyZWUgKGx2
LSZndDtzZWdtZW50c1tpXS5ub2Rlcyk7PGJyPg0KLTxicj4NCsKgIMKgIMKgIMKgIG5leHRfbHYg
PSBsdi0mZ3Q7bmV4dDs8YnI+DQotwqAgwqAgwqAgwqBncnViX2ZyZWUgKGx2LSZndDtzZWdtZW50
cyk7PGJyPg0KLcKgIMKgIMKgIMKgZ3J1Yl9mcmVlIChsdi0mZ3Q7aW50ZXJuYWxfaWQpOzxicj4N
Ci3CoCDCoCDCoCDCoGdydWJfZnJlZSAobHYtJmd0O25hbWUpOzxicj4NCi3CoCDCoCDCoCDCoGdy
dWJfZnJlZSAobHYtJmd0O2Z1bGxuYW1lKTs8YnI+DQotwqAgwqAgwqAgwqBncnViX2ZyZWUgKGx2
KTs8YnI+DQorwqAgwqAgwqAgwqBmcmVlX2x2IChsdik7PGJyPg0KKzxicj4NCsKgIMKgIMKgIMKg
fTxicj4NCsKgIMKgIMKgZm9yIChwdiA9IHZnLSZndDtwdnM7IHB2OyBwdiA9IG5leHRfcHYpPGJy
Pg0KwqAgwqAgwqAgwqB7PGJyPg0KwqAgwqAgwqAgwqAgbmV4dF9wdiA9IHB2LSZndDtuZXh0Ozxi
cj4NCi3CoCDCoCDCoCDCoGdydWJfZnJlZSAocHYtJmd0O2lkLnV1aWQpOzxicj4NCi3CoCDCoCDC
oCDCoGdydWJfZnJlZSAocHYpOzxicj4NCivCoCDCoCDCoCDCoGZyZWVfcHYgKHB2KTs8YnI+DQrC
oCDCoCDCoCDCoH08YnI+DQrCoCDCoH08YnI+DQorIGZhaWwxOjxicj4NCsKgIMKgZ3J1Yl9mcmVl
ICh2Zy0mZ3Q7dXVpZCk7PGJyPg0KK8KgIGdydWJfZnJlZSAodmctJmd0O25hbWUpOzxicj4NCsKg
IMKgZ3J1Yl9mcmVlICh2Zyk7PGJyPg0KwqAgwqByZXR1cm4gTlVMTDs8YnI+DQrCoH08YnI+DQot
LSA8YnI+DQoyLjM0LjE8YnI+DQo8YnI+DQo8YnI+DQpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXzxicj4NCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0PGJyPg0K
PGEgaHJlZj0ibWFpbHRvOkdydWItZGV2ZWxAZ251Lm9yZyIgdGFyZ2V0PSJfYmxhbmsiIHJlbD0i
bm9yZWZlcnJlciI+R3J1Yi1kZXZlbEBnbnUub3JnPC9hPjxicj4NCjxhIGhyZWY9Imh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwiIHJlbD0ibm9yZWZlcnJl
ciBub3JlZmVycmVyIiB0YXJnZXQ9Il9ibGFuayI+aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbDwvYT48YnI+DQo8L2Jsb2NrcXVvdGU+PC9kaXY+DQo=
--000000000000614593063156f8ab--


--===============1223612525563375214==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1223612525563375214==--

