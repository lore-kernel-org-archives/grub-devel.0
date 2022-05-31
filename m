Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nw1Lo-0005El-7r
	for mharc-grub-devel@gnu.org; Tue, 31 May 2022 08:51:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50252)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nw1Li-00058m-Rc
 for grub-devel@gnu.org; Tue, 31 May 2022 08:51:51 -0400
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629]:41871)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nw1Lf-00034i-Id
 for grub-devel@gnu.org; Tue, 31 May 2022 08:51:49 -0400
Received: by mail-ej1-x629.google.com with SMTP id u12so750103eja.8
 for <grub-devel@gnu.org>; Tue, 31 May 2022 05:51:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=jxD3zEhujNXnXFTvVoMnF/T+gXSGuYF5qoMpgh1+LN0=;
 b=cCHXeixrJqxUp+nUVHqoUKP4NTrZz4/Mf18cTr/rHnDhAKjUbUNggcGc7HIPxsNpg7
 6EwoySWd1qScAEHJ8/h0j/n3pJ6RrvxnHMi9Dfb8vUBsUq/w+KAkm1jlHY/sGOok4D67
 rQ+OEsZxbCqA2lSFVtCmDKWMFyXnljyhelxx0LAqGkXD5Yrx1jXcCZ74W0IvwUpTr6Os
 l9yF9zpIYVHXP19CUDojoe/BFf7bbfKVHhWAp3bRet89AvjQaC+tl80dRT0y6f1g0s3n
 Bt/Ig+IeuMA3/vUcVFyu7Z/nDzW720HWCaeTuq9yVnAeoh7/acJMB6/0EtoVMlqBMbyq
 HNiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=jxD3zEhujNXnXFTvVoMnF/T+gXSGuYF5qoMpgh1+LN0=;
 b=lbH1nUpuDZfOTenL1WniJOIPFN3kStVMdnzMb/cF6pkyiJNt7W/0fDalL9R2KCo+bD
 AocVyOkAn0XA6nCAcCYM5xe5vO9ISVjXMUpTN2qbZntwad1vAbdNcKEXuZV1h//HGLJN
 s7kT4+61NB4nUPI0axzPJmbENBBzHRTNC/8TZ+kICMJZtYraTVqwrBTfSwVBsloDp+Yx
 2337aXN1aiCIbEo3zn8OIxDWe3dfrcjRv6a+nTn3nycKc/VcvOHdWXLAWyVq4OtKYA1/
 JSyhP9JLONUoTkZgcmCKJgZIACec4ykEwC4Iumq+fX5hqL0PPb1Kp8lFlGdfW5R5rNjO
 kEJw==
X-Gm-Message-State: AOAM532ZwAlibLTkUyV5O8swJlMDcnLFxoqiF4eXfe2HSacvHPg37L+D
 fzYV7IIJ8i0hjrve8H/JosoheRF5ili4oL3W+M0psrQR
X-Google-Smtp-Source: ABdhPJwgqcqoZD8f0aKx7KcZKVnGTeAPRfbnNb8HcnMHCkJ/Uj4itrLUnGgC43aa6HzxaVr0/w0bMlD7GNhVSQERF5U=
X-Received: by 2002:a17:907:72c1:b0:6ff:c5f:6b7d with SMTP id
 du1-20020a17090772c100b006ff0c5f6b7dmr28261198ejc.676.1654001503324; Tue, 31
 May 2022 05:51:43 -0700 (PDT)
MIME-Version: 1.0
References: <20220531104450.427508-1-zhangboyang.id@gmail.com>
In-Reply-To: <20220531104450.427508-1-zhangboyang.id@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 31 May 2022 14:51:31 +0200
Message-ID: <CAEaD8JNrY42Qsww7NM-8i6pZisc=tYD3T64YKhp2vh_KV-7mxA@mail.gmail.com>
Subject: Re: [PATCH 1/2] font: Add font scaling feature to
 grub_font_draw_glyph()
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000001050c505e04e3c3b"
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x629.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 31 May 2022 12:51:51 -0000

--0000000000001050c505e04e3c3b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

We should avoid mallocs on every character as mallocs can be slow. Can we
instead save scaled versions and reuse them so that we need to do mallocs
only once per glyph instead of every time it's used?

Le mar. 31 mai 2022, 13:21, Zhang Boyang <zhangboyang.id@gmail.com> a
=C3=A9crit :

> This patch adds an argument 'scale' to grub_font_draw_glyph(). If
> scale > 1, then the function will scale the bitmap of the drawing glyph
> on the fly, and draw the scaled glyph. The scaled bitmap is placed in a
> local static buffer, so it will not affect the glyph or font itself.
>
> Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
> ---
>  grub-core/commands/videotest.c |  4 +--
>  grub-core/font/font.c          | 54 ++++++++++++++++++++++++++++++----
>  grub-core/gfxmenu/font.c       |  2 +-
>  grub-core/term/gfxterm.c       |  2 +-
>  include/grub/font.h            |  3 +-
>  5 files changed, 55 insertions(+), 10 deletions(-)
>
> diff --git a/grub-core/commands/videotest.c
> b/grub-core/commands/videotest.c
> index ac145afc2..d95ee411d 100644
> --- a/grub-core/commands/videotest.c
> +++ b/grub-core/commands/videotest.c
> @@ -87,7 +87,7 @@ grub_cmd_videotest (grub_command_t cmd __attribute__
> ((unused)),
>        return grub_error (GRUB_ERR_BAD_FONT, "no font loaded");
>
>      glyph =3D grub_font_get_glyph (fixed, '*');
> -    grub_font_draw_glyph (glyph, color, 200 ,0);
> +    grub_font_draw_glyph (glyph, color, 200, 0, 1);
>
>      color =3D grub_video_map_rgb (255, 255, 255);
>
> @@ -148,7 +148,7 @@ grub_cmd_videotest (grub_command_t cmd __attribute__
> ((unused)),
>        {
>         color =3D grub_video_map_color (i);
>         palette[i] =3D color;
> -       grub_font_draw_glyph (glyph, color, 16 + i * 16, 220);
> +       grub_font_draw_glyph (glyph, color, 16 + i * 16, 220, 1);
>        }
>    }
>
> diff --git a/grub-core/font/font.c b/grub-core/font/font.c
> index 42189c325..ab74fddee 100644
> --- a/grub-core/font/font.c
> +++ b/grub-core/font/font.c
> @@ -1568,9 +1568,12 @@ grub_font_construct_glyph (grub_font_t hinted_font=
,
>     side location of the character.  */
>  grub_err_t
>  grub_font_draw_glyph (struct grub_font_glyph * glyph,
> -                     grub_video_color_t color, int left_x, int baseline_=
y)
> +                     grub_video_color_t color, int left_x, int baseline_=
y,
> +                     int scale)
>  {
>    struct grub_video_bitmap glyph_bitmap;
> +  static grub_uint8_t *buffer =3D NULL;
> +  static grub_size_t max_buffer_size =3D 0;
>
>    /* Don't try to draw empty glyphs (U+0020, etc.).  */
>    if (glyph->width =3D=3D 0 || glyph->height =3D=3D 0)
> @@ -1601,11 +1604,52 @@ grub_font_draw_glyph (struct grub_font_glyph *
> glyph,
>                           &glyph_bitmap.mode_info.fg_alpha);
>    glyph_bitmap.data =3D glyph->bitmap;
>
> -  int bitmap_left =3D left_x + glyph->offset_x;
> -  int bitmap_bottom =3D baseline_y - glyph->offset_y;
> -  int bitmap_top =3D bitmap_bottom - glyph->height;
> +  /* Try to scale glyph bitmap */
> +  grub_size_t new_buffer_size =3D
> +    ((glyph->width * scale) * (glyph->height * scale) + 7) / 8;
> +  if (scale > 1)
> +    {
> +      if (max_buffer_size < new_buffer_size)
> +       {
> +         grub_uint8_t *new_buffer =3D grub_malloc(new_buffer_size);
> +         if (new_buffer)
> +           {
> +             grub_free(buffer);
> +             buffer =3D new_buffer;
> +             max_buffer_size =3D new_buffer_size;
> +           }
> +       }
> +      if (max_buffer_size < new_buffer_size)
> +       {
> +         /* Unable to alloc buffer, fallback to no-scale */
> +         scale =3D 1;
> +       }
> +    }
> +  if (scale > 1)
> +    {
> +      /* FIXME: Scale bitmap pixel by pixel is slow */
> +      int i, j;
> +      grub_memset(buffer, 0, new_buffer_size);
> +      for (i =3D 0; i < glyph->height * scale; i++)
> +       for (j =3D 0; j < glyph->width * scale; j++)
> +         {
> +           int n =3D (i / scale) * glyph->width + (j / scale);
> +           int m =3D i * (glyph->width * scale) + j;
> +           int pixel =3D (glyph->bitmap[n / 8] >> (7 - n % 8)) & 1;
> +           buffer[m / 8] |=3D pixel << (7 - m % 8);
> +         }
> +      glyph_bitmap.mode_info.width =3D glyph->width * scale;
> +      glyph_bitmap.mode_info.height =3D glyph->height * scale;
> +      glyph_bitmap.mode_info.pitch =3D glyph->width * scale;
> +      glyph_bitmap.data =3D buffer;
> +    }
> +
> +  int bitmap_left =3D left_x + glyph->offset_x * scale;
> +  int bitmap_bottom =3D baseline_y - glyph->offset_y * scale;
> +  int bitmap_top =3D bitmap_bottom - glyph->height * scale;
>
>    return grub_video_blit_bitmap (&glyph_bitmap, GRUB_VIDEO_BLIT_BLEND,
>                                  bitmap_left, bitmap_top,
> -                                0, 0, glyph->width, glyph->height);
> +                                0, 0,
> +                                glyph->width * scale, glyph->height *
> scale);
>  }
> diff --git a/grub-core/gfxmenu/font.c b/grub-core/gfxmenu/font.c
> index 756c24f20..ed59ca954 100644
> --- a/grub-core/gfxmenu/font.c
> +++ b/grub-core/gfxmenu/font.c
> @@ -67,7 +67,7 @@ grub_font_draw_string (const char *str, grub_font_t fon=
t,
>           err =3D grub_errno;
>           goto out;
>         }
> -      err =3D grub_font_draw_glyph (glyph, color, x, baseline_y);
> +      err =3D grub_font_draw_glyph (glyph, color, x, baseline_y, 1);
>        if (err)
>         goto out;
>        x +=3D glyph->device_width;
> diff --git a/grub-core/term/gfxterm.c b/grub-core/term/gfxterm.c
> index 3c468f459..4512dee6f 100644
> --- a/grub-core/term/gfxterm.c
> +++ b/grub-core/term/gfxterm.c
> @@ -656,7 +656,7 @@ paint_char (unsigned cx, unsigned cy)
>    /* Render glyph to text layer.  */
>    grub_video_set_active_render_target (text_layer);
>    grub_video_fill_rect (bgcolor, x, y, width, height);
> -  grub_font_draw_glyph (glyph, color, x, y + ascent);
> +  grub_font_draw_glyph (glyph, color, x, y + ascent, 1);
>    grub_video_set_active_render_target (render_target);
>
>    /* Mark character to be drawn.  */
> diff --git a/include/grub/font.h b/include/grub/font.h
> index 708fa42ac..5d66ba523 100644
> --- a/include/grub/font.h
> +++ b/include/grub/font.h
> @@ -141,7 +141,8 @@ struct grub_font_glyph *EXPORT_FUNC
> (grub_font_get_glyph_with_fallback) (grub_fo
>
>  grub_err_t EXPORT_FUNC (grub_font_draw_glyph) (struct grub_font_glyph
> *glyph,
>                                                grub_video_color_t color,
> -                                              int left_x, int baseline_y=
);
> +                                              int left_x, int baseline_y=
,
> +                                              int scale);
>
>  int
>  EXPORT_FUNC (grub_font_get_constructed_device_width) (grub_font_t
> hinted_font,
> --
> 2.30.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000001050c505e04e3c3b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">We should avoid mallocs on every character as mallocs can=
 be slow. Can we instead save scaled versions and reuse them so that we nee=
d to do mallocs only once per glyph instead of every time it&#39;s used?</d=
iv><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le =
mar. 31 mai 2022, 13:21, Zhang Boyang &lt;<a href=3D"mailto:zhangboyang.id@=
gmail.com">zhangboyang.id@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex">This patch adds an argument &#39;scale&#39; to=
 grub_font_draw_glyph(). If<br>
scale &gt; 1, then the function will scale the bitmap of the drawing glyph<=
br>
on the fly, and draw the scaled glyph. The scaled bitmap is placed in a<br>
local static buffer, so it will not affect the glyph or font itself.<br>
<br>
Signed-off-by: Zhang Boyang &lt;<a href=3D"mailto:zhangboyang.id@gmail.com"=
 target=3D"_blank" rel=3D"noreferrer">zhangboyang.id@gmail.com</a>&gt;<br>
---<br>
=C2=A0grub-core/commands/videotest.c |=C2=A0 4 +--<br>
=C2=A0grub-core/font/font.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 54 ++++++++=
++++++++++++++++++++++----<br>
=C2=A0grub-core/gfxmenu/font.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 2 +-<br>
=C2=A0grub-core/term/gfxterm.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 2 +-<br>
=C2=A0include/grub/font.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
3 +-<br>
=C2=A05 files changed, 55 insertions(+), 10 deletions(-)<br>
<br>
diff --git a/grub-core/commands/videotest.c b/grub-core/commands/videotest.=
c<br>
index ac145afc2..d95ee411d 100644<br>
--- a/grub-core/commands/videotest.c<br>
+++ b/grub-core/commands/videotest.c<br>
@@ -87,7 +87,7 @@ grub_cmd_videotest (grub_command_t cmd __attribute__ ((un=
used)),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_FONT, &quot;no f=
ont loaded&quot;);<br>
<br>
=C2=A0 =C2=A0 =C2=A0glyph =3D grub_font_get_glyph (fixed, &#39;*&#39;);<br>
-=C2=A0 =C2=A0 grub_font_draw_glyph (glyph, color, 200 ,0);<br>
+=C2=A0 =C2=A0 grub_font_draw_glyph (glyph, color, 200, 0, 1);<br>
<br>
=C2=A0 =C2=A0 =C2=A0color =3D grub_video_map_rgb (255, 255, 255);<br>
<br>
@@ -148,7 +148,7 @@ grub_cmd_videotest (grub_command_t cmd __attribute__ ((=
unused)),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 color =3D grub_video_map_color (i);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 palette[i] =3D color;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_font_draw_glyph (glyph, color, 16 + i * 16=
, 220);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_font_draw_glyph (glyph, color, 16 + i * 16=
, 220, 1);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0}<br>
<br>
diff --git a/grub-core/font/font.c b/grub-core/font/font.c<br>
index 42189c325..ab74fddee 100644<br>
--- a/grub-core/font/font.c<br>
+++ b/grub-core/font/font.c<br>
@@ -1568,9 +1568,12 @@ grub_font_construct_glyph (grub_font_t hinted_font,<=
br>
=C2=A0 =C2=A0 side location of the character.=C2=A0 */<br>
=C2=A0grub_err_t<br>
=C2=A0grub_font_draw_glyph (struct grub_font_glyph * glyph,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0grub_video_color_t color, int left_x, int baseline_y)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0grub_video_color_t color, int left_x, int baseline_y,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0int scale)<br>
=C2=A0{<br>
=C2=A0 =C2=A0struct grub_video_bitmap glyph_bitmap;<br>
+=C2=A0 static grub_uint8_t *buffer =3D NULL;<br>
+=C2=A0 static grub_size_t max_buffer_size =3D 0;<br>
<br>
=C2=A0 =C2=A0/* Don&#39;t try to draw empty glyphs (U+0020, etc.).=C2=A0 */=
<br>
=C2=A0 =C2=A0if (glyph-&gt;width =3D=3D 0 || glyph-&gt;height =3D=3D 0)<br>
@@ -1601,11 +1604,52 @@ grub_font_draw_glyph (struct grub_font_glyph * glyp=
h,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 &amp;glyph_bitmap.mode_info.fg_alpha);<br>
=C2=A0 =C2=A0glyph_bitmap.data =3D glyph-&gt;bitmap;<br>
<br>
-=C2=A0 int bitmap_left =3D left_x + glyph-&gt;offset_x;<br>
-=C2=A0 int bitmap_bottom =3D baseline_y - glyph-&gt;offset_y;<br>
-=C2=A0 int bitmap_top =3D bitmap_bottom - glyph-&gt;height;<br>
+=C2=A0 /* Try to scale glyph bitmap */<br>
+=C2=A0 grub_size_t new_buffer_size =3D<br>
+=C2=A0 =C2=A0 ((glyph-&gt;width * scale) * (glyph-&gt;height * scale) + 7)=
 / 8;<br>
+=C2=A0 if (scale &gt; 1)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (max_buffer_size &lt; new_buffer_size)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint8_t *new_buffer =3D grub_malloc=
(new_buffer_size);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (new_buffer)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free(buffer);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0buffer =3D new_buffer;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0max_buffer_size =3D new_bu=
ffer_size;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 if (max_buffer_size &lt; new_buffer_size)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Unable to alloc buffer, fallback to n=
o-scale */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0scale =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 if (scale &gt; 1)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* FIXME: Scale bitmap pixel by pixel is slow */<br>
+=C2=A0 =C2=A0 =C2=A0 int i, j;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_memset(buffer, 0, new_buffer_size);<br>
+=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; i &lt; glyph-&gt;height * scale; i++)<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0for (j =3D 0; j &lt; glyph-&gt;width * scale; j=
++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int n =3D (i / scale) * glyph-&gt=
;width + (j / scale);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int m =3D i * (glyph-&gt;width * =
scale) + j;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int pixel =3D (glyph-&gt;bitmap[n=
 / 8] &gt;&gt; (7 - n % 8)) &amp; 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0buffer[m / 8] |=3D pixel &lt;&lt;=
 (7 - m % 8);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 glyph_bitmap.mode_info.width =3D glyph-&gt;width * sc=
ale;<br>
+=C2=A0 =C2=A0 =C2=A0 glyph_bitmap.mode_info.height =3D glyph-&gt;height * =
scale;<br>
+=C2=A0 =C2=A0 =C2=A0 glyph_bitmap.mode_info.pitch =3D glyph-&gt;width * sc=
ale;<br>
+=C2=A0 =C2=A0 =C2=A0 glyph_bitmap.data =3D buffer;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 int bitmap_left =3D left_x + glyph-&gt;offset_x * scale;<br>
+=C2=A0 int bitmap_bottom =3D baseline_y - glyph-&gt;offset_y * scale;<br>
+=C2=A0 int bitmap_top =3D bitmap_bottom - glyph-&gt;height * scale;<br>
<br>
=C2=A0 =C2=A0return grub_video_blit_bitmap (&amp;glyph_bitmap, GRUB_VIDEO_B=
LIT_BLEND,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bitmap_left, bitmap_top,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0, 0, glyph-&gt;width, glyph-&gt;hei=
ght);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0, 0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 glyph-&gt;width * scale, glyph-&gt;h=
eight * scale);<br>
=C2=A0}<br>
diff --git a/grub-core/gfxmenu/font.c b/grub-core/gfxmenu/font.c<br>
index 756c24f20..ed59ca954 100644<br>
--- a/grub-core/gfxmenu/font.c<br>
+++ b/grub-core/gfxmenu/font.c<br>
@@ -67,7 +67,7 @@ grub_font_draw_string (const char *str, grub_font_t font,=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D grub_errno;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto out;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
-=C2=A0 =C2=A0 =C2=A0 err =3D grub_font_draw_glyph (glyph, color, x, baseli=
ne_y);<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_font_draw_glyph (glyph, color, x, baseli=
ne_y, 1);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 goto out;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0x +=3D glyph-&gt;device_width;<br>
diff --git a/grub-core/term/gfxterm.c b/grub-core/term/gfxterm.c<br>
index 3c468f459..4512dee6f 100644<br>
--- a/grub-core/term/gfxterm.c<br>
+++ b/grub-core/term/gfxterm.c<br>
@@ -656,7 +656,7 @@ paint_char (unsigned cx, unsigned cy)<br>
=C2=A0 =C2=A0/* Render glyph to text layer.=C2=A0 */<br>
=C2=A0 =C2=A0grub_video_set_active_render_target (text_layer);<br>
=C2=A0 =C2=A0grub_video_fill_rect (bgcolor, x, y, width, height);<br>
-=C2=A0 grub_font_draw_glyph (glyph, color, x, y + ascent);<br>
+=C2=A0 grub_font_draw_glyph (glyph, color, x, y + ascent, 1);<br>
=C2=A0 =C2=A0grub_video_set_active_render_target (render_target);<br>
<br>
=C2=A0 =C2=A0/* Mark character to be drawn.=C2=A0 */<br>
diff --git a/include/grub/font.h b/include/grub/font.h<br>
index 708fa42ac..5d66ba523 100644<br>
--- a/include/grub/font.h<br>
+++ b/include/grub/font.h<br>
@@ -141,7 +141,8 @@ struct grub_font_glyph *EXPORT_FUNC (grub_font_get_glyp=
h_with_fallback) (grub_fo<br>
<br>
=C2=A0grub_err_t EXPORT_FUNC (grub_font_draw_glyph) (struct grub_font_glyph=
 *glyph,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0grub_video_color_t color,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 int left_x, int baseline_y);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 int left_x, int baseline_y,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 int scale);<br>
<br>
=C2=A0int<br>
=C2=A0EXPORT_FUNC (grub_font_get_constructed_device_width) (grub_font_t hin=
ted_font,<br>
-- <br>
2.30.2<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000001050c505e04e3c3b--

