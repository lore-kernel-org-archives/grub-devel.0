Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1afrRE-0006Xh-SS
	for mharc-grub-devel@gnu.org; Tue, 15 Mar 2016 12:03:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54346)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrR7-0006JR-4E
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:03:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrR0-0001Pu-NJ
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:03:09 -0400
Received: from mail-wm0-x241.google.com ([2a00:1450:400c:c09::241]:35534)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrR0-0001Pe-Cq
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:03:02 -0400
Received: by mail-wm0-x241.google.com with SMTP id n205so4269183wmf.2
	for <grub-devel@gnu.org>; Tue, 15 Mar 2016 09:03:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=FyasXG3ByMv5Bl+ejlqc/qJ/lckyTf2ug5fMB6BT2H8=;
	b=Gv/L8QrEzPOIi83np11twVvvysjSDCXKYnJOfZsaHbZq+3TBCILdEr9FqoCMFBuq7w
	JgLMn0IhQaWuh9CVw24Bi2pRYtgh7VSY4W2t1HUr+C2QdtGzmu4KJR3/QqzfyD5Kw8Wv
	fHh0+nVixGO9mJJMOs/Mre6nknHR3YlXRl/GGkxcXWPlzTCyqNntTupcGBr7WtpCZjYr
	dtIW+Dx2+p9EGo/5DB7k6L9PXkO8AEBzlhsV1BZUPybGpUS/bG3maGS77BGfP1j1PY+m
	dPWlSNtTmuc9BWAMCZCYCEH7nO9nDLiiopxzRYa9N5onGAP8YmnCdgnL6shq+45u6dZK
	ibgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=FyasXG3ByMv5Bl+ejlqc/qJ/lckyTf2ug5fMB6BT2H8=;
	b=GD09kf3S05qyZpH0nryTKdSJCHXWtOxYI2L2e9+kKjsTLoiiTuT3PY82I4FYgaGHDT
	AvQBXbYlXB+8lNwX3JFGQTwVKswk60cs+bQn4KjRfnRDeeB6UwQ/aOVZ1HNozyi4Ysot
	sJsggWdJr0Th0+QuABGvywxIav3eKY1/AJ+BPr7eYAqSOdPhFkASLIxAD9sED6rhJLx3
	46whgr1TggaPRW+eGU1vwhM7fjrjfIgyZMpxtSk/fxOnlU08LBKwnZ1lgkkepPSRq6+5
	UXpIVi1RALBbx0O3R26IrNHGD+WhG0T6YWhZY42+GZnIP0A1Nf3YRRswj1cvGjJoVzRu
	Xoxw==
X-Gm-Message-State: AD7BkJIy3ztX8ZlKSvf9bfWVatoPeO29npYSPbQ+RPZ72q0kCs7yRgKAW/QlYgL3aSyildWM2jVi2h//U1vVkw==
MIME-Version: 1.0
X-Received: by 10.194.121.136 with SMTP id lk8mr33897864wjb.92.1458057781630; 
	Tue, 15 Mar 2016 09:03:01 -0700 (PDT)
Received: by 10.28.22.211 with HTTP; Tue, 15 Mar 2016 09:03:01 -0700 (PDT)
In-Reply-To: <1458055562-24950-3-git-send-email-daniel.kiper@oracle.com>
References: <1458055562-24950-1-git-send-email-daniel.kiper@oracle.com>
	<1458055562-24950-3-git-send-email-daniel.kiper@oracle.com>
Date: Tue, 15 Mar 2016 17:03:01 +0100
Message-ID: <CAEaD8JNf5jhF_He-ic7z0NQcL+xEX7dPAt06NQVorMcY=PguKA@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v4 2/4] multiboot2: Add tags used to pass
	ImageHandle to loaded image
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=089e01227f4222e48f052e188851
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::241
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
X-List-Received-Date: Tue, 15 Mar 2016 16:03:15 -0000

--089e01227f4222e48f052e188851
Content-Type: text/plain; charset=UTF-8

Looks good. Let's give others a day to comment before committing

On Tuesday, March 15, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:

> Add tags used to pass ImageHandle to loaded image if requested.
> It is used by at least ExitBootServices() function.
>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com <javascript:;>>
> ---
> v4 - suggestions/fixes:
>    - reduce number of #ifdefs in grub_multiboot_get_mbi_size()
>      (suggested by Vladimir 'phcoder' Serbinenko).
>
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
>  grub-core/loader/multiboot_mbi2.c |   42
> ++++++++++++++++++++++++++++++-------
>  include/multiboot2.h              |   16 ++++++++++++++
>  2 files changed, 51 insertions(+), 7 deletions(-)
>
> diff --git a/grub-core/loader/multiboot_mbi2.c
> b/grub-core/loader/multiboot_mbi2.c
> index a3dca90..6c04402 100644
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
> @@ -407,13 +409,15 @@ grub_multiboot_get_mbi_size (void)
>                  + grub_get_multiboot_mmap_count ()
>                  * sizeof (struct multiboot_mmap_entry)),
> MULTIBOOT_TAG_ALIGN)
>      + ALIGN_UP (sizeof (struct multiboot_tag_framebuffer),
> MULTIBOOT_TAG_ALIGN)
> -    + ALIGN_UP (sizeof (struct multiboot_tag_efi32), MULTIBOOT_TAG_ALIGN)
> -    + ALIGN_UP (sizeof (struct multiboot_tag_efi64), MULTIBOOT_TAG_ALIGN)
>      + ALIGN_UP (sizeof (struct multiboot_tag_old_acpi)
>                 + sizeof (struct grub_acpi_rsdp_v10), MULTIBOOT_TAG_ALIGN)
>      + acpiv2_size ()
>      + net_size ()
>  #ifdef GRUB_MACHINE_EFI
> +    + ALIGN_UP (sizeof (struct multiboot_tag_efi32), MULTIBOOT_TAG_ALIGN)
> +    + ALIGN_UP (sizeof (struct multiboot_tag_efi32_ih),
> MULTIBOOT_TAG_ALIGN)
> +    + ALIGN_UP (sizeof (struct multiboot_tag_efi64), MULTIBOOT_TAG_ALIGN)
> +    + ALIGN_UP (sizeof (struct multiboot_tag_efi64_ih),
> MULTIBOOT_TAG_ALIGN)
>      + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)
>                 + efi_mmap_size, MULTIBOOT_TAG_ALIGN)
>  #endif
> @@ -907,11 +911,35 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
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
> index 46e7b71..f5bebe1 100644
> --- a/include/multiboot2.h
> +++ b/include/multiboot2.h
> @@ -60,6 +60,8 @@
>  #define MULTIBOOT_TAG_TYPE_NETWORK           16
>  #define MULTIBOOT_TAG_TYPE_EFI_MMAP          17
>  #define MULTIBOOT_TAG_TYPE_EFI_BS            18
> +#define MULTIBOOT_TAG_TYPE_EFI32_IH          19
> +#define MULTIBOOT_TAG_TYPE_EFI64_IH          20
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

--089e01227f4222e48f052e188851
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Looks good. Let&#39;s give others a day to comment before committing<br><br=
>On Tuesday, March 15, 2016, Daniel Kiper &lt;<a href=3D"mailto:daniel.kipe=
r@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">Add tags used to pass ImageHandle to loaded image if requeste=
d.<br>
It is used by at least ExitBootServices() function.<br>
<br>
Signed-off-by: Daniel Kiper &lt;<a href=3D"javascript:;" onclick=3D"_e(even=
t, &#39;cvml&#39;, &#39;daniel.kiper@oracle.com&#39;)">daniel.kiper@oracle.=
com</a>&gt;<br>
---<br>
v4 - suggestions/fixes:<br>
=C2=A0 =C2=A0- reduce number of #ifdefs in grub_multiboot_get_mbi_size()<br=
>
=C2=A0 =C2=A0 =C2=A0(suggested by Vladimir &#39;phcoder&#39; Serbinenko).<b=
r>
<br>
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
=C2=A0grub-core/loader/multiboot_mbi2.c |=C2=A0 =C2=A042 ++++++++++++++++++=
++++++++++++-------<br>
=C2=A0include/multiboot2.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
|=C2=A0 =C2=A016 ++++++++++++++<br>
=C2=A02 files changed, 51 insertions(+), 7 deletions(-)<br>
<br>
diff --git a/grub-core/loader/multiboot_mbi2.c b/grub-core/loader/multiboot=
_mbi2.c<br>
index a3dca90..6c04402 100644<br>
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
@@ -407,13 +409,15 @@ grub_multiboot_get_mbi_size (void)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ grub_get_mu=
ltiboot_mmap_count ()<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* sizeof (str=
uct multiboot_mmap_entry)), MULTIBOOT_TAG_ALIGN)<br>
=C2=A0 =C2=A0 =C2=A0+ ALIGN_UP (sizeof (struct multiboot_tag_framebuffer), =
MULTIBOOT_TAG_ALIGN)<br>
-=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi32), MULTIBOOT_T=
AG_ALIGN)<br>
-=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi64), MULTIBOOT_T=
AG_ALIGN)<br>
=C2=A0 =C2=A0 =C2=A0+ ALIGN_UP (sizeof (struct multiboot_tag_old_acpi)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + sizeof (struct gr=
ub_acpi_rsdp_v10), MULTIBOOT_TAG_ALIGN)<br>
=C2=A0 =C2=A0 =C2=A0+ acpiv2_size ()<br>
=C2=A0 =C2=A0 =C2=A0+ net_size ()<br>
=C2=A0#ifdef GRUB_MACHINE_EFI<br>
+=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi32), MULTIBOOT_T=
AG_ALIGN)<br>
+=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi32_ih), MULTIBOO=
T_TAG_ALIGN)<br>
+=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi64), MULTIBOOT_T=
AG_ALIGN)<br>
+=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi64_ih), MULTIBOO=
T_TAG_ALIGN)<br>
=C2=A0 =C2=A0 =C2=A0+ ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + efi_mmap_size, MU=
LTIBOOT_TAG_ALIGN)<br>
=C2=A0#endif<br>
@@ -907,11 +911,35 @@ grub_multiboot_make_mbi (grub_uint32_t *target)<br>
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
index 46e7b71..f5bebe1 100644<br>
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
r>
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

--089e01227f4222e48f052e188851--

