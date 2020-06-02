Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jg6UP-0001km-QK
	for mharc-grub-devel@gnu.org; Tue, 02 Jun 2020 08:57:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51450)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jg6UO-0001jA-Ed
 for grub-devel@gnu.org; Tue, 02 Jun 2020 08:57:56 -0400
Received: from mail-ej1-x642.google.com ([2a00:1450:4864:20::642]:40641)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jg6UN-0004VI-DY
 for grub-devel@gnu.org; Tue, 02 Jun 2020 08:57:56 -0400
Received: by mail-ej1-x642.google.com with SMTP id q19so7356592eja.7
 for <grub-devel@gnu.org>; Tue, 02 Jun 2020 05:57:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=W48SK6CV+7dRQUVf1DeP8qgQbVPdiaK+EVuoET/bJiw=;
 b=OenCqLukAD+mC1+mQqPqQ5MoI3Buh9KqrClEM4edNdDhwODrX6unaHgPe8sOzQCE7A
 8hluPWukQ8WsyRwlEMGkn4oT43qLGGbMFFEdtj9qkNAt1YfEuekB0WXfhu0N3yTO5gmL
 gpRKysI5B7g9xO9fauwqHzDGrlgV3UrJxiXyyMECbC90UIBE4JkM8OUOGLp8lylbuyDd
 1n50mq8si79Rg2/dsSYSUztiBxf1+NY/AnXlhB0aHsOZyZ56wGQ3CY9LNmYJTGmOm1RP
 MyBGUXb9hj0rI/pyW+sHnGv+8bNGwfuG9MMs2NKArQxKuDzGhPKEMYINUgQ14NjCIgiI
 SLmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=W48SK6CV+7dRQUVf1DeP8qgQbVPdiaK+EVuoET/bJiw=;
 b=MDQFmYHxUiT0ersxIYBpSxQnPoSng1trvRlxitMLMWqrf4GjCP+APAD5lBiYoReked
 1BKB8RaWcVbHI0RI97/WYb/sg2rLqYkiTQk6+w728YXb9q200fj8n7BJCsq7Tj8262ID
 /wOWwv5Yiq8YebHIuTQx7t5TG5Ja5FFEKdqDPZXwZH7Oaa6j4yM65kNf6ZAnE9pi2MEy
 0vpR2Ax0cGsR21J0QjSAzfGhYWeqJEDA8HR5aiqA5QxzHN1mb66LrL8bfuAA014v2VC1
 0bK1CaAWCg8Qwpo2kalFaEpOCtrQAiLlBIquKZ5fGSLJ0s3nYUGBKNVytQlDFnpNMiJO
 fPdA==
X-Gm-Message-State: AOAM530cv8YWSg+Itm/ehBCUtXchQPrE8tXIilmVfEqvEWfTBghH7Rxi
 RD166vnN/jVRWuSQm7fXp6ZwXG2yGAgN01vMd6gTMycX
X-Google-Smtp-Source: ABdhPJwS8gDWRYEjyRi6Nf7bK7DGfTrqDMqbJNlvBzvia1A8FcLCLuhW9Catdb8hIqsIeIrxVXRhAiGckcjEPI2YbGM=
X-Received: by 2002:a17:906:33ce:: with SMTP id
 w14mr21701284eja.35.1591102672606; 
 Tue, 02 Jun 2020 05:57:52 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1591040037.git.ps@pks.im>
 <008b751dbc5555bc14ef05d9f05857a4ae1cf111.1591040037.git.ps@pks.im>
In-Reply-To: <008b751dbc5555bc14ef05d9f05857a4ae1cf111.1591040037.git.ps@pks.im>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 2 Jun 2020 14:57:40 +0200
Message-ID: <CAEaD8JMb47dg0tjOgHMR6mHwqx1HfPCJvAuZ7owwApvgECcoXQ@mail.gmail.com>
Subject: Re: [RFC PATCH 3/3] efi: mm: implement runtime addition of pages
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000009a193205a719750d"
Received-SPF: pass client-ip=2a00:1450:4864:20::642;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x642.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Jun 2020 12:57:56 -0000

--0000000000009a193205a719750d
Content-Type: text/plain; charset="UTF-8"

On Mon, Jun 1, 2020, 21:34 Patrick Steinhardt <ps@pks.im> wrote:

> Adjust the interface of `grub_efi_mm_add_regions ()` to take a set of
> `GRUB_MM_REGION_*` flags, which most notably is currently only the
> `CONSECUTVE` flag. This allows us to set the function up as callback for
> the memory subsystem and have it call out to us in case there's not
> enough pages available in the current heap.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  grub-core/kern/efi/mm.c | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index 76f0f6a0f..092097355 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -468,7 +468,8 @@ static void
>  add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
>                     grub_efi_uintn_t desc_size,
>                     grub_efi_memory_descriptor_t *memory_map_end,
> -                   grub_efi_uint64_t required_pages)
> +                   grub_efi_uint64_t required_pages,
> +                   char consecutive)
>
Please don't use char for anything other than strings. It has unfortunate
design decisions. Currently we use int as bool. It's something we might
want to revisit in the future but until then, let's be consistent

>  {
>    grub_efi_memory_descriptor_t *desc;
>
> @@ -482,6 +483,10 @@ add_memory_regions (grub_efi_memory_descriptor_t
> *memory_map,
>
>        start = desc->physical_start;
>        pages = desc->num_pages;
> +
> +      if (pages < required_pages && consecutive)
> +       continue;
> +
>        if (pages > required_pages)
>         {
>           start += PAGES_TO_BYTES (pages - required_pages);
> @@ -543,7 +548,7 @@ print_memory_map (grub_efi_memory_descriptor_t
> *memory_map,
>  #endif
>
>  static grub_err_t
> -grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes)
> +grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes, unsigned flags)
>  {
>    grub_efi_memory_descriptor_t *memory_map;
>    grub_efi_memory_descriptor_t *memory_map_end;
> @@ -597,7 +602,8 @@ grub_efi_mm_add_regions (grub_efi_uint64_t
> required_bytes)
>    /* Allocate memory regions for GRUB's memory management.  */
>    add_memory_regions (filtered_memory_map, desc_size,
>                       filtered_memory_map_end,
> -                     BYTES_TO_PAGES (required_bytes));
> +                     BYTES_TO_PAGES (required_bytes),
> +                     flags & GRUB_MM_REGION_CONSECUTIVE);
>
>  #if 0
>    /* For debug.  */
> @@ -622,8 +628,9 @@ grub_efi_mm_add_regions (grub_efi_uint64_t
> required_bytes)
>  void
>  grub_efi_mm_init (void)
>  {
> -  if (grub_efi_mm_add_regions (DEFAULT_HEAP_SIZE) != GRUB_ERR_NONE)
> +  if (grub_efi_mm_add_regions (DEFAULT_HEAP_SIZE, 0) != GRUB_ERR_NONE)
>      grub_fatal (grub_errmsg);
> +  grub_mm_region_fn = grub_efi_mm_add_regions;
>  }
>
>  #if defined (__aarch64__) || defined (__arm__) || defined (__riscv)
> --
> 2.26.2
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000009a193205a719750d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Mon, Jun 1, 2020, 21:34 Patrick Steinhardt &lt;<a h=
ref=3D"mailto:ps@pks.im">ps@pks.im</a>&gt; wrote:<br></div><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">Adjust the interface of `grub_efi_mm_add_regions ()` to take=
 a set of<br>
`GRUB_MM_REGION_*` flags, which most notably is currently only the<br>
`CONSECUTVE` flag. This allows us to set the function up as callback for<br=
>
the memory subsystem and have it call out to us in case there&#39;s not<br>
enough pages available in the current heap.<br>
<br>
Signed-off-by: Patrick Steinhardt &lt;<a href=3D"mailto:ps@pks.im" target=
=3D"_blank" rel=3D"noreferrer">ps@pks.im</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/efi/mm.c | 15 +++++++++++----<br>
=C2=A01 file changed, 11 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
index 76f0f6a0f..092097355 100644<br>
--- a/grub-core/kern/efi/mm.c<br>
+++ b/grub-core/kern/efi/mm.c<br>
@@ -468,7 +468,8 @@ static void<br>
=C2=A0add_memory_regions (grub_efi_memory_descriptor_t *memory_map,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_=
efi_uintn_t desc_size,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_=
efi_memory_descriptor_t *memory_map_end,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_=
efi_uint64_t required_pages)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_=
efi_uint64_t required_pages,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char =
consecutive)<br></blockquote></div></div><div dir=3D"auto">Please don&#39;t=
 use char for anything other than strings. It has unfortunate design decisi=
ons. Currently we use int as bool. It&#39;s something we might want to revi=
sit in the future but until then, let&#39;s be consistent</div><div dir=3D"=
auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
=C2=A0{<br>
=C2=A0 =C2=A0grub_efi_memory_descriptor_t *desc;<br>
<br>
@@ -482,6 +483,10 @@ add_memory_regions (grub_efi_memory_descriptor_t *memo=
ry_map,<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0start =3D desc-&gt;physical_start;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0pages =3D desc-&gt;num_pages;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (pages &lt; required_pages &amp;&amp; consecutive)=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (pages &gt; required_pages)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 start +=3D PAGES_TO_BYTES (pages - requi=
red_pages);<br>
@@ -543,7 +548,7 @@ print_memory_map (grub_efi_memory_descriptor_t *memory_=
map,<br>
=C2=A0#endif<br>
<br>
=C2=A0static grub_err_t<br>
-grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes)<br>
+grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes, unsigned flags)=
<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_efi_memory_descriptor_t *memory_map;<br>
=C2=A0 =C2=A0grub_efi_memory_descriptor_t *memory_map_end;<br>
@@ -597,7 +602,8 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_byt=
es)<br>
=C2=A0 =C2=A0/* Allocate memory regions for GRUB&#39;s memory management.=
=C2=A0 */<br>
=C2=A0 =C2=A0add_memory_regions (filtered_memory_map, desc_size,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 filtered_memory_map_end,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0BYTES_TO_PAGES (required_bytes));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0BYTES_TO_PAGES (required_bytes),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0flags &amp; GRUB_MM_REGION_CONSECUTIVE);<br>
<br>
=C2=A0#if 0<br>
=C2=A0 =C2=A0/* For debug.=C2=A0 */<br>
@@ -622,8 +628,9 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_byt=
es)<br>
=C2=A0void<br>
=C2=A0grub_efi_mm_init (void)<br>
=C2=A0{<br>
-=C2=A0 if (grub_efi_mm_add_regions (DEFAULT_HEAP_SIZE) !=3D GRUB_ERR_NONE)=
<br>
+=C2=A0 if (grub_efi_mm_add_regions (DEFAULT_HEAP_SIZE, 0) !=3D GRUB_ERR_NO=
NE)<br>
=C2=A0 =C2=A0 =C2=A0grub_fatal (grub_errmsg);<br>
+=C2=A0 grub_mm_region_fn =3D grub_efi_mm_add_regions;<br>
=C2=A0}<br>
<br>
=C2=A0#if defined (__aarch64__) || defined (__arm__) || defined (__riscv)<b=
r>
-- <br>
2.26.2<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000009a193205a719750d--

