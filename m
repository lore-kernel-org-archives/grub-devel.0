Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ae7id-0000Zy-0p
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2016 16:02:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35433)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae79t-0004xg-GB
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:26:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae79r-0000FO-Qa
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:26:09 -0500
Received: from mail-wm0-x242.google.com ([2a00:1450:400c:c09::242]:33178)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae79r-0000FK-FB
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:26:07 -0500
Received: by mail-wm0-x242.google.com with SMTP id n186so359009wmn.0
	for <grub-devel@gnu.org>; Thu, 10 Mar 2016 12:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=VPYgHB+ju0WsXZIvTQIJsgftUwwzl3cKKvDnDRIrbEM=;
	b=XfUBY/rr118zYMA8LF62tJ6QvTmbOmwKkxvs96hQnOm1Kk6Bae7mmVVPdJVL2cCwvf
	pAhASpvfYEUC8d8gXbtE6wqi6n0+xQQrn9Bi8LufLcu+OGsDJTl4JR9IY2ZpSaskiGA3
	Nrdar6L9Vv74B+OYzaY2vONtVhG9gBuoxOiUBlp0nxoZOe4jFJAZbLlX9Ua2PKFzevGe
	/XY7gWdSoZL9Sjnj8rXtBOn2g4AKBkGGyFXeXgQakEZJ4joYYR3z3kmy4vrIu+xYgtrm
	hPbip2VdaUNrA3zAopBjVYARMfjgdqRRdaa+IDok2s9Ia8v23vmqJaIFXNIunmed76ER
	01rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=VPYgHB+ju0WsXZIvTQIJsgftUwwzl3cKKvDnDRIrbEM=;
	b=cpPuTGqgAfJdUYd6V7gIMkJTnMeiKcwR1GZK9zoCnMbeyLM4/mk/Nt4Hj+wgtLp0xz
	YSCQ+76XbA2ySS2viH09NpuIoIT/XK64kX/i0S7mwV8Mc/Ga+OeULLAcUq2UnWBcmsJ9
	Nup82wWBpwjn/92lRFi42MW9U85LL79QFtiLUtzOvHXIjnfb6vJuMZp/bnNbTlS/rfWd
	H6hnXzpjxdY8/a1KujUrA4RAyEc327gtNkTdoUTdONdHpyJSDoKCIwqd+Nqts4PBr9Hd
	Stg6YnASR/MGwELm91Ppsof1ml3U9SEEAW4zG6H50se7TnQDqo/wWmRRxsOeZK+TF8xi
	Ktrw==
X-Gm-Message-State: AD7BkJKHaQTJrhnlaSOCQ48DLpLg3L+7fMis2XLJQzJzWFPrM0QVOTiZzSQbrzlkIQKYioDhC3XfjcwVsVq5zg==
MIME-Version: 1.0
X-Received: by 10.28.45.132 with SMTP id t126mr229931wmt.86.1457641566876;
	Thu, 10 Mar 2016 12:26:06 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Thu, 10 Mar 2016 12:26:06 -0800 (PST)
In-Reply-To: <1456937500-7855-3-git-send-email-daniel.kiper@oracle.com>
References: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
	<1456937500-7855-3-git-send-email-daniel.kiper@oracle.com>
Date: Thu, 10 Mar 2016 21:26:06 +0100
Message-ID: <CAEaD8JO_K74jVJFUAm2H9Ki7y-PQa8AM_Den9BDQYBEqvjLKPA@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v3 2/4] multiboot2: Add tags used to pass
	ImageHandle to loaded image
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=001a11422832cdc645052db79ffc
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::242
X-Mailman-Approved-At: Thu, 10 Mar 2016 16:02:02 -0500
Cc: "jgross@suse.com" <jgross@suse.com>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>,
	"eric.snowberg@oracle.com" <eric.snowberg@oracle.com>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
	"cardoe@cardoe.com" <cardoe@cardoe.com>,
	"pgnet.dev@gmail.com" <pgnet.dev@gmail.com>,
	"roy.franz@linaro.org" <roy.franz@linaro.org>,
	"ning.sun@intel.com" <ning.sun@intel.com>,
	"david.vrabel@citrix.com" <david.vrabel@citrix.com>,
	"jbeulich@suse.com" <jbeulich@suse.com>,
	"stefano.stabellini@eu.citrix.com" <stefano.stabellini@eu.citrix.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"qiaowei.ren@intel.com" <qiaowei.ren@intel.com>,
	"richard.l.maliszewski@intel.com" <richard.l.maliszewski@intel.com>,
	"gang.wei@intel.com" <gang.wei@intel.com>,
	"fu.wei@linaro.org" <fu.wei@linaro.org>,
	"seth.goldberg@oracle.com" <seth.goldberg@oracle.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 10 Mar 2016 20:26:11 -0000

--001a11422832cdc645052db79ffc
Content-Type: text/plain; charset=UTF-8

On Wednesday, March 2, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:

> Add tags used to pass ImageHandle to loaded image if requested.
> It is used by at least ExitBootServices() function.
>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com <javascript:;>>
> ---
> v3 - suggestions/fixes:
>    - mbi EFI related stuff size calculation
>      should depend on target architecture
>      (suggested by Konrad Rzeszutek Wilk),
>    - use plain type instead of pointer
>      dereference as sizeof() argument
>      (suggested by Konrad Rzeszutek Wilk),
>    - improve commit message
>      (suggested by Konrad Rzeszutek Wilk).
> ---
>  grub-core/loader/multiboot_mbi2.c |   50
> ++++++++++++++++++++++++++++++-------
>  include/multiboot2.h              |   16 ++++++++++++
>  2 files changed, 57 insertions(+), 9 deletions(-)
>
> diff --git a/grub-core/loader/multiboot_mbi2.c
> b/grub-core/loader/multiboot_mbi2.c
> index a3dca90..7591edc 100644
> --- a/grub-core/loader/multiboot_mbi2.c
> +++ b/grub-core/loader/multiboot_mbi2.c
> @@ -172,6 +172,8 @@ grub_multiboot_load (grub_file_t file, const char
> *filename)
>               case MULTIBOOT_TAG_TYPE_NETWORK:
>               case MULTIBOOT_TAG_TYPE_EFI_MMAP:
>               case MULTIBOOT_TAG_TYPE_EFI_BS:
> +             case MULTIBOOT_TAG_TYPE_EFI32_IH:
> +             case MULTIBOOT_TAG_TYPE_EFI64_IH:
>                 break;
>
>               default:
> @@ -407,16 +409,22 @@ grub_multiboot_get_mbi_size (void)
>                  + grub_get_multiboot_mmap_count ()
>                  * sizeof (struct multiboot_mmap_entry)),
> MULTIBOOT_TAG_ALIGN)
>      + ALIGN_UP (sizeof (struct multiboot_tag_framebuffer),
> MULTIBOOT_TAG_ALIGN)
> +#ifdef GRUB_MACHINE_EFI
> +#ifdef __i386__
>      + ALIGN_UP (sizeof (struct multiboot_tag_efi32), MULTIBOOT_TAG_ALIGN)
> +    + ALIGN_UP (sizeof (struct multiboot_tag_efi32_ih),
> MULTIBOOT_TAG_ALIGN)
> +#endif
> +#ifdef __x86_64__
>      + ALIGN_UP (sizeof (struct multiboot_tag_efi64), MULTIBOOT_TAG_ALIGN)
> +    + ALIGN_UP (sizeof (struct multiboot_tag_efi64_ih),
> MULTIBOOT_TAG_ALIGN)
> +#endif
> +    + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)
> +               + efi_mmap_size, MULTIBOOT_TAG_ALIGN)
> +#endif
>
It doesn't need to be exact. It's just an upper bound. Feel free to
simplify knowing this, removing few #ifdef.

>      + ALIGN_UP (sizeof (struct multiboot_tag_old_acpi)
>                 + sizeof (struct grub_acpi_rsdp_v10), MULTIBOOT_TAG_ALIGN)
>      + acpiv2_size ()
>      + net_size ()
> -#ifdef GRUB_MACHINE_EFI
> -    + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)
> -               + efi_mmap_size, MULTIBOOT_TAG_ALIGN)
> -#endif
>      + sizeof (struct multiboot_tag_vbe) + MULTIBOOT_TAG_ALIGN - 1
>      + sizeof (struct multiboot_tag_apm) + MULTIBOOT_TAG_ALIGN - 1;
>  }
> @@ -907,11 +915,35 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
>
>    if (keep_bs)
>      {
> -      struct multiboot_tag *tag = (struct multiboot_tag *) ptrorig;
> -      tag->type = MULTIBOOT_TAG_TYPE_EFI_BS;
> -      tag->size = sizeof (struct multiboot_tag);
> -      ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> -       / sizeof (grub_properly_aligned_t);
> +      {
> +       struct multiboot_tag *tag = (struct multiboot_tag *) ptrorig;
> +       tag->type = MULTIBOOT_TAG_TYPE_EFI_BS;
> +       tag->size = sizeof (struct multiboot_tag);
> +       ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> +         / sizeof (grub_properly_aligned_t);
> +      }
> +
> +#ifdef __i386__
> +      {
> +       struct multiboot_tag_efi32_ih *tag = (struct
> multiboot_tag_efi32_ih *) ptrorig;
> +       tag->type = MULTIBOOT_TAG_TYPE_EFI32_IH;
> +       tag->size = sizeof (struct multiboot_tag_efi32_ih);
> +       tag->pointer = (grub_addr_t) grub_efi_image_handle;
> +       ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> +         / sizeof (grub_properly_aligned_t);
> +      }
> +#endif
> +
> +#ifdef __x86_64__
> +      {
> +       struct multiboot_tag_efi64_ih *tag = (struct
> multiboot_tag_efi64_ih *) ptrorig;
> +       tag->type = MULTIBOOT_TAG_TYPE_EFI64_IH;
> +       tag->size = sizeof (struct multiboot_tag_efi64_ih);
> +       tag->pointer = (grub_addr_t) grub_efi_image_handle;
> +       ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> +         / sizeof (grub_properly_aligned_t);
> +      }
> +#endif
>      }
>  #endif
>
> diff --git a/include/multiboot2.h b/include/multiboot2.h
> index d96aa40..36a174f 100644
> --- a/include/multiboot2.h
> +++ b/include/multiboot2.h
> @@ -60,6 +60,8 @@
>  #define MULTIBOOT_TAG_TYPE_NETWORK           16
>  #define MULTIBOOT_TAG_TYPE_EFI_MMAP          17
>  #define MULTIBOOT_TAG_TYPE_EFI_BS            18
> +#define MULTIBOOT_TAG_TYPE_EFI32_IH          19
> +#define MULTIBOOT_TAG_TYPE_EFI64_IH          20
>
Is there a followup to define those in texi doc as well?

>
>  #define MULTIBOOT_HEADER_TAG_END  0
>  #define MULTIBOOT_HEADER_TAG_INFORMATION_REQUEST  1
> @@ -371,6 +373,20 @@ struct multiboot_tag_efi_mmap
>    multiboot_uint8_t efi_mmap[0];
>  };
>
> +struct multiboot_tag_efi32_ih
> +{
> +  multiboot_uint32_t type;
> +  multiboot_uint32_t size;
> +  multiboot_uint32_t pointer;
> +};
> +
> +struct multiboot_tag_efi64_ih
> +{
> +  multiboot_uint32_t type;
> +  multiboot_uint32_t size;
> +  multiboot_uint64_t pointer;
> +};
> +
>  #endif /* ! ASM_FILE */
>
>  #endif /* ! MULTIBOOT_HEADER */
> --
> 1.7.10.4
>
>

-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a11422832cdc645052db79ffc
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Wednesday, March 2, 2016, Daniel Kiper &lt;<a href=3D"mailto:dan=
iel.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">Add tags used to pass ImageHandle to loaded image if re=
quested.<br>
It is used by at least ExitBootServices() function.<br>
<br>
Signed-off-by: Daniel Kiper &lt;<a href=3D"javascript:;" onclick=3D"_e(even=
t, &#39;cvml&#39;, &#39;daniel.kiper@oracle.com&#39;)">daniel.kiper@oracle.=
com</a>&gt;<br>
---<br>
v3 - suggestions/fixes:<br>
=C2=A0 =C2=A0- mbi EFI related stuff size calculation<br>
=C2=A0 =C2=A0 =C2=A0should depend on target architecture<br>
=C2=A0 =C2=A0 =C2=A0(suggested by Konrad Rzeszutek Wilk),<br>
=C2=A0 =C2=A0- use plain type instead of pointer<br>
=C2=A0 =C2=A0 =C2=A0dereference as sizeof() argument<br>
=C2=A0 =C2=A0 =C2=A0(suggested by Konrad Rzeszutek Wilk),<br>
=C2=A0 =C2=A0- improve commit message<br>
=C2=A0 =C2=A0 =C2=A0(suggested by Konrad Rzeszutek Wilk).<br>
---<br>
=C2=A0grub-core/loader/multiboot_mbi2.c |=C2=A0 =C2=A050 ++++++++++++++++++=
++++++++++++-------<br>
=C2=A0include/multiboot2.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
|=C2=A0 =C2=A016 ++++++++++++<br>
=C2=A02 files changed, 57 insertions(+), 9 deletions(-)<br>
<br>
diff --git a/grub-core/loader/multiboot_mbi2.c b/grub-core/loader/multiboot=
_mbi2.c<br>
index a3dca90..7591edc 100644<br>
--- a/grub-core/loader/multiboot_mbi2.c<br>
+++ b/grub-core/loader/multiboot_mbi2.c<br>
@@ -172,6 +172,8 @@ grub_multiboot_load (grub_file_t file, const char *file=
name)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case MULTIBOOT_TAG_TYPE_NE=
TWORK:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case MULTIBOOT_TAG_TYPE_EF=
I_MMAP:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case MULTIBOOT_TAG_TYPE_EF=
I_BS:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_TAG_TYPE_EF=
I32_IH:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_TAG_TYPE_EF=
I64_IH:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 default:<br>
@@ -407,16 +409,22 @@ grub_multiboot_get_mbi_size (void)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ grub_get_mu=
ltiboot_mmap_count ()<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* sizeof (str=
uct multiboot_mmap_entry)), MULTIBOOT_TAG_ALIGN)<br>
=C2=A0 =C2=A0 =C2=A0+ ALIGN_UP (sizeof (struct multiboot_tag_framebuffer), =
MULTIBOOT_TAG_ALIGN)<br>
+#ifdef GRUB_MACHINE_EFI<br>
+#ifdef __i386__<br>
=C2=A0 =C2=A0 =C2=A0+ ALIGN_UP (sizeof (struct multiboot_tag_efi32), MULTIB=
OOT_TAG_ALIGN)<br>
+=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi32_ih), MULTIBOO=
T_TAG_ALIGN)<br>
+#endif<br>
+#ifdef __x86_64__<br>
=C2=A0 =C2=A0 =C2=A0+ ALIGN_UP (sizeof (struct multiboot_tag_efi64), MULTIB=
OOT_TAG_ALIGN)<br>
+=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi64_ih), MULTIBOO=
T_TAG_ALIGN)<br>
+#endif<br>
+=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ efi_mmap_size, MU=
LTIBOOT_TAG_ALIGN)<br>
+#endif<br></blockquote><div>It doesn&#39;t need to be exact. It&#39;s just=
 an upper bound. Feel free to simplify knowing this, removing few #ifdef.=
=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex">
=C2=A0 =C2=A0 =C2=A0+ ALIGN_UP (sizeof (struct multiboot_tag_old_acpi)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + sizeof (struct gr=
ub_acpi_rsdp_v10), MULTIBOOT_TAG_ALIGN)<br>
=C2=A0 =C2=A0 =C2=A0+ acpiv2_size ()<br>
=C2=A0 =C2=A0 =C2=A0+ net_size ()<br>
-#ifdef GRUB_MACHINE_EFI<br>
-=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ efi_mmap_size, MU=
LTIBOOT_TAG_ALIGN)<br>
-#endif<br>
=C2=A0 =C2=A0 =C2=A0+ sizeof (struct multiboot_tag_vbe) + MULTIBOOT_TAG_ALI=
GN - 1<br>
=C2=A0 =C2=A0 =C2=A0+ sizeof (struct multiboot_tag_apm) + MULTIBOOT_TAG_ALI=
GN - 1;<br>
=C2=A0}<br>
@@ -907,11 +915,35 @@ grub_multiboot_make_mbi (grub_uint32_t *target)<br>
<br>
=C2=A0 =C2=A0if (keep_bs)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 struct multiboot_tag *tag =3D (struct multiboot_tag *=
) ptrorig;<br>
-=C2=A0 =C2=A0 =C2=A0 tag-&gt;type =3D MULTIBOOT_TAG_TYPE_EFI_BS;<br>
-=C2=A0 =C2=A0 =C2=A0 tag-&gt;size =3D sizeof (struct multiboot_tag);<br>
-=C2=A0 =C2=A0 =C2=A0 ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBOOT_TAG_AL=
IGN)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct multiboot_tag *tag =3D (struct multiboot=
_tag *) ptrorig;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;type =3D MULTIBOOT_TAG_TYPE_EFI_BS;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;size =3D sizeof (struct multiboot_tag);=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBOOT_=
TAG_ALIGN)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+#ifdef __i386__<br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct multiboot_tag_efi32_ih *tag =3D (struct =
multiboot_tag_efi32_ih *) ptrorig;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;type =3D MULTIBOOT_TAG_TYPE_EFI32_IH;<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;size =3D sizeof (struct multiboot_tag_e=
fi32_ih);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;pointer =3D (grub_addr_t) grub_efi_imag=
e_handle;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBOOT_=
TAG_ALIGN)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+#endif<br>
+<br>
+#ifdef __x86_64__<br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct multiboot_tag_efi64_ih *tag =3D (struct =
multiboot_tag_efi64_ih *) ptrorig;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;type =3D MULTIBOOT_TAG_TYPE_EFI64_IH;<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;size =3D sizeof (struct multiboot_tag_e=
fi64_ih);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;pointer =3D (grub_addr_t) grub_efi_imag=
e_handle;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBOOT_=
TAG_ALIGN)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+#endif<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0#endif<br>
<br>
diff --git a/include/multiboot2.h b/include/multiboot2.h<br>
index d96aa40..36a174f 100644<br>
--- a/include/multiboot2.h<br>
+++ b/include/multiboot2.h<br>
@@ -60,6 +60,8 @@<br>
=C2=A0#define MULTIBOOT_TAG_TYPE_NETWORK=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A016<br>
=C2=A0#define MULTIBOOT_TAG_TYPE_EFI_MMAP=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 17<br>
=C2=A0#define MULTIBOOT_TAG_TYPE_EFI_BS=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 18<br>
+#define MULTIBOOT_TAG_TYPE_EFI32_IH=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 19<b=
r>
+#define MULTIBOOT_TAG_TYPE_EFI64_IH=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 20<b=
r></blockquote><div>Is there a followup to define those in texi doc as well=
?=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex">
<br>
=C2=A0#define MULTIBOOT_HEADER_TAG_END=C2=A0 0<br>
=C2=A0#define MULTIBOOT_HEADER_TAG_INFORMATION_REQUEST=C2=A0 1<br>
@@ -371,6 +373,20 @@ struct multiboot_tag_efi_mmap<br>
=C2=A0 =C2=A0multiboot_uint8_t efi_mmap[0];<br>
=C2=A0};<br>
<br>
+struct multiboot_tag_efi32_ih<br>
+{<br>
+=C2=A0 multiboot_uint32_t type;<br>
+=C2=A0 multiboot_uint32_t size;<br>
+=C2=A0 multiboot_uint32_t pointer;<br>
+};<br>
+<br>
+struct multiboot_tag_efi64_ih<br>
+{<br>
+=C2=A0 multiboot_uint32_t type;<br>
+=C2=A0 multiboot_uint32_t size;<br>
+=C2=A0 multiboot_uint64_t pointer;<br>
+};<br>
+<br>
=C2=A0#endif /* ! ASM_FILE */<br>
<br>
=C2=A0#endif /* ! MULTIBOOT_HEADER */<br>
--<br>
1.7.10.4<br>
<br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a11422832cdc645052db79ffc--

