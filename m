Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ae7ie-0000cT-CN
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2016 16:02:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35955)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae7C8-0005QG-7U
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:28:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae7C6-0000o0-Ap
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:28:28 -0500
Received: from mail-wm0-x242.google.com ([2a00:1450:400c:c09::242]:34326)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae7C5-0000nt-Vd
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:28:26 -0500
Received: by mail-wm0-x242.google.com with SMTP id p65so359071wmp.1
	for <grub-devel@gnu.org>; Thu, 10 Mar 2016 12:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=TjDwmLEaWqQKyaC3vpF7/wUndP9FbhKB6rfeWIhD6ug=;
	b=m0MDl8hUyu3K74iK06+b2B170K/h91H38TZnqIQUPRptHCVPLaHu0QCC+av16WLCPg
	guZdZuRB7ph6yhIVWGqZJZtTh39hFdG7hPaFNBwQUyhUSwtiOrXvl0E3HFsV/CUT026j
	Y06byM4ZqHyfQQohScM61SmGZQXiLjDVzQxIpWHwOxNTaIQkehKW/eDwKpLYrS4tYAjW
	rIKTeR7UcalM/89jEBBB+xEcD54uVj5lIEAvT3Cq/ozCIl4Ax9gh1ddkAkVbWQXTJbR8
	h1wTLclmL5VlmxhEGSyxt1qqSUBbmFeTdoukUyoWL3RAIUVWWD95p2m+uKZ1gndN+/uf
	qGjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=TjDwmLEaWqQKyaC3vpF7/wUndP9FbhKB6rfeWIhD6ug=;
	b=DLStJ57htW+EW7nKdLu5dWM22qQg9ZdeH4umwS4+HhQSd7vcAAGgv+saZxbqHXBY8R
	oLZ2+3Y6wTiiV86JBlE8dBzOcRGraetTQl/ePup8lpDSpCtmOB1BcINPLgQSI5GXaINw
	4TORAw34TdobvcDaSpb6TcLOv7dOLinkkk9g2OwN1YOAjx0P6xvQ879cFRq4V3YX5WeZ
	RmEwnSmrFZhoXxYaQObKtQUUCwCnWS64wPHlEx0gzDZnh0uJsO9FWhu3E87t5UVMGr/S
	8fQ7ZJYnHuWbharX+IIjGTIgts7RtT2DPBEEl+4mmQH/rb2/2CVwNwzzdCvnVeueQHyH
	XuDA==
X-Gm-Message-State: AD7BkJI1/Fjso2xe8/dn1scuCy6Yacu5QysRBJNmpPaB0VULHkJGh57niu108fS7aPOuTERbNnCVUwCFV0XYlg==
MIME-Version: 1.0
X-Received: by 10.194.249.42 with SMTP id yr10mr6008128wjc.12.1457641705401;
	Thu, 10 Mar 2016 12:28:25 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Thu, 10 Mar 2016 12:28:25 -0800 (PST)
In-Reply-To: <1456937500-7855-4-git-send-email-daniel.kiper@oracle.com>
References: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
	<1456937500-7855-4-git-send-email-daniel.kiper@oracle.com>
Date: Thu, 10 Mar 2016 21:28:25 +0100
Message-ID: <CAEaD8JNNQS-AgTAu=ZBVKnSRtr8TfA3Rymauhn6DktQu5XUX6g@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v3 3/4] multiboot2: Do not pass memory maps to image
	if EFI boot services are enabled
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=001a11c287060f77d6052db7a850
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
X-List-Received-Date: Thu, 10 Mar 2016 20:28:30 -0000

--001a11c287060f77d6052db7a850
Content-Type: text/plain; charset=UTF-8

On Wednesday, March 2, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:

> Do not pass memory maps to image if it asked for EFI boot services.
> Main reason for not providing maps is because they will likely be
> invalid. We do a few allocations after filling them, e.g. for relocator
> needs. Usually we do not care as we would already finish boot services.
> If we keep boot services then it is easier to not provide maps. However,
> if image needs memory maps and they are not provided by bootloader then
> it should get them itself just before ExitBootServices() call.
>
Patch gets too cluttered. Can you provide 2 variants: normal (for commit)
and with ignoring whitespaces (for review)

>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com <javascript:;>>
> Reviewed-by: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com <javascript:;>>
> ---
> v3 - suggestions/fixes:
>    - improve commit message
>      (suggested by Konrad Rzeszutek Wilk and Vladimir 'phcoder'
> Serbinenko).
> ---
>  grub-core/loader/multiboot_mbi2.c |   71
> ++++++++++++++++++-------------------
>  1 file changed, 35 insertions(+), 36 deletions(-)
>
> diff --git a/grub-core/loader/multiboot_mbi2.c
> b/grub-core/loader/multiboot_mbi2.c
> index 7591edc..ce68f48 100644
> --- a/grub-core/loader/multiboot_mbi2.c
> +++ b/grub-core/loader/multiboot_mbi2.c
> @@ -390,7 +390,7 @@ static grub_size_t
>  grub_multiboot_get_mbi_size (void)
>  {
>  #ifdef GRUB_MACHINE_EFI
> -  if (!efi_mmap_size)
> +  if (!keep_bs && !efi_mmap_size)
>      find_efi_mmap_size ();
>  #endif
>    return 2 * sizeof (grub_uint32_t) + sizeof (struct multiboot_tag)
> @@ -759,12 +759,13 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
>        }
>    }
>
> -  {
> -    struct multiboot_tag_mmap *tag = (struct multiboot_tag_mmap *)
> ptrorig;
> -    grub_fill_multiboot_mmap (tag);
> -    ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> -      / sizeof (grub_properly_aligned_t);
> -  }
> +  if (!keep_bs)
> +    {
> +      struct multiboot_tag_mmap *tag = (struct multiboot_tag_mmap *)
> ptrorig;
> +      grub_fill_multiboot_mmap (tag);
> +      ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> +       / sizeof (grub_properly_aligned_t);
> +    }
>
>    {
>      struct multiboot_tag_elf_sections *tag
> @@ -780,18 +781,19 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
>        / sizeof (grub_properly_aligned_t);
>    }
>
> -  {
> -    struct multiboot_tag_basic_meminfo *tag
> -      = (struct multiboot_tag_basic_meminfo *) ptrorig;
> -    tag->type = MULTIBOOT_TAG_TYPE_BASIC_MEMINFO;
> -    tag->size = sizeof (struct multiboot_tag_basic_meminfo);
> +  if (!keep_bs)
> +    {
> +      struct multiboot_tag_basic_meminfo *tag
> +       = (struct multiboot_tag_basic_meminfo *) ptrorig;
> +      tag->type = MULTIBOOT_TAG_TYPE_BASIC_MEMINFO;
> +      tag->size = sizeof (struct multiboot_tag_basic_meminfo);
>
> -    /* Convert from bytes to kilobytes.  */
> -    tag->mem_lower = grub_mmap_get_lower () / 1024;
> -    tag->mem_upper = grub_mmap_get_upper () / 1024;
> -    ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> -       / sizeof (grub_properly_aligned_t);
> -  }
> +      /* Convert from bytes to kilobytes.  */
> +      tag->mem_lower = grub_mmap_get_lower () / 1024;
> +      tag->mem_upper = grub_mmap_get_upper () / 1024;
> +      ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> +       / sizeof (grub_properly_aligned_t);
> +    }
>
>    {
>      struct grub_net_network_level_interface *net;
> @@ -890,27 +892,24 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
>      grub_efi_uintn_t efi_desc_size;
>      grub_efi_uint32_t efi_desc_version;
>
> -    tag->type = MULTIBOOT_TAG_TYPE_EFI_MMAP;
> -    tag->size = sizeof (*tag) + efi_mmap_size;
> -
>      if (!keep_bs)
> -      err = grub_efi_finish_boot_services (&efi_mmap_size, tag->efi_mmap,
> NULL,
> -                                          &efi_desc_size,
> &efi_desc_version);
> -    else
>        {
> -       if (grub_efi_get_memory_map (&efi_mmap_size, (void *)
> tag->efi_mmap,
> -                                    NULL,
> -                                    &efi_desc_size, &efi_desc_version) <=
> 0)
> -         err = grub_error (GRUB_ERR_IO, "couldn't retrieve memory map");
> +       tag->type = MULTIBOOT_TAG_TYPE_EFI_MMAP;
> +       tag->size = sizeof (*tag) + efi_mmap_size;
> +
> +       err = grub_efi_finish_boot_services (&efi_mmap_size,
> tag->efi_mmap, NULL,
> +                                            &efi_desc_size,
> &efi_desc_version);
> +
> +       if (err)
> +         return err;
> +
> +       tag->descr_size = efi_desc_size;
> +       tag->descr_vers = efi_desc_version;
> +       tag->size = sizeof (*tag) + efi_mmap_size;
> +
> +       ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> +         / sizeof (grub_properly_aligned_t);
>        }
> -    if (err)
> -      return err;
> -    tag->descr_size = efi_desc_size;
> -    tag->descr_vers = efi_desc_version;
> -    tag->size = sizeof (*tag) + efi_mmap_size;
> -
> -    ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> -      / sizeof (grub_properly_aligned_t);
>    }
>
>    if (keep_bs)
> --
> 1.7.10.4
>
>

-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a11c287060f77d6052db7a850
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Wednesday, March 2, 2016, Daniel Kiper &lt;<a href=3D"mailto:dan=
iel.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">Do not pass memory maps to image if it asked for EFI bo=
ot services.<br>
Main reason for not providing maps is because they will likely be<br>
invalid. We do a few allocations after filling them, e.g. for relocator<br>
needs. Usually we do not care as we would already finish boot services.<br>
If we keep boot services then it is easier to not provide maps. However,<br=
>
if image needs memory maps and they are not provided by bootloader then<br>
it should get them itself just before ExitBootServices() call.<br></blockqu=
ote><div>Patch gets too cluttered. Can you provide 2 variants: normal (for =
commit) and with ignoring whitespaces (for review)</div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
<br>
Signed-off-by: Daniel Kiper &lt;<a href=3D"javascript:;" onclick=3D"_e(even=
t, &#39;cvml&#39;, &#39;daniel.kiper@oracle.com&#39;)">daniel.kiper@oracle.=
com</a>&gt;<br>
Reviewed-by: Konrad Rzeszutek Wilk &lt;<a href=3D"javascript:;" onclick=3D"=
_e(event, &#39;cvml&#39;, &#39;konrad.wilk@oracle.com&#39;)">konrad.wilk@or=
acle.com</a>&gt;<br>
---<br>
v3 - suggestions/fixes:<br>
=C2=A0 =C2=A0- improve commit message<br>
=C2=A0 =C2=A0 =C2=A0(suggested by Konrad Rzeszutek Wilk and Vladimir &#39;p=
hcoder&#39; Serbinenko).<br>
---<br>
=C2=A0grub-core/loader/multiboot_mbi2.c |=C2=A0 =C2=A071 ++++++++++++++++++=
-------------------<br>
=C2=A01 file changed, 35 insertions(+), 36 deletions(-)<br>
<br>
diff --git a/grub-core/loader/multiboot_mbi2.c b/grub-core/loader/multiboot=
_mbi2.c<br>
index 7591edc..ce68f48 100644<br>
--- a/grub-core/loader/multiboot_mbi2.c<br>
+++ b/grub-core/loader/multiboot_mbi2.c<br>
@@ -390,7 +390,7 @@ static grub_size_t<br>
=C2=A0grub_multiboot_get_mbi_size (void)<br>
=C2=A0{<br>
=C2=A0#ifdef GRUB_MACHINE_EFI<br>
-=C2=A0 if (!efi_mmap_size)<br>
+=C2=A0 if (!keep_bs &amp;&amp; !efi_mmap_size)<br>
=C2=A0 =C2=A0 =C2=A0find_efi_mmap_size ();<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0return 2 * sizeof (grub_uint32_t) + sizeof (struct multiboot_t=
ag)<br>
@@ -759,12 +759,13 @@ grub_multiboot_make_mbi (grub_uint32_t *target)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0}<br>
<br>
-=C2=A0 {<br>
-=C2=A0 =C2=A0 struct multiboot_tag_mmap *tag =3D (struct multiboot_tag_mma=
p *) ptrorig;<br>
-=C2=A0 =C2=A0 grub_fill_multiboot_mmap (tag);<br>
-=C2=A0 =C2=A0 ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBOOT_TAG_ALIGN)<br=
>
-=C2=A0 =C2=A0 =C2=A0 / sizeof (grub_properly_aligned_t);<br>
-=C2=A0 }<br>
+=C2=A0 if (!keep_bs)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 struct multiboot_tag_mmap *tag =3D (struct multiboot_=
tag_mmap *) ptrorig;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_fill_multiboot_mmap (tag);<br>
+=C2=A0 =C2=A0 =C2=A0 ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBOOT_TAG_AL=
IGN)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<br>
+=C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0struct multiboot_tag_elf_sections *tag<br>
@@ -780,18 +781,19 @@ grub_multiboot_make_mbi (grub_uint32_t *target)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<br>
=C2=A0 =C2=A0}<br>
<br>
-=C2=A0 {<br>
-=C2=A0 =C2=A0 struct multiboot_tag_basic_meminfo *tag<br>
-=C2=A0 =C2=A0 =C2=A0 =3D (struct multiboot_tag_basic_meminfo *) ptrorig;<b=
r>
-=C2=A0 =C2=A0 tag-&gt;type =3D MULTIBOOT_TAG_TYPE_BASIC_MEMINFO;<br>
-=C2=A0 =C2=A0 tag-&gt;size =3D sizeof (struct multiboot_tag_basic_meminfo)=
;<br>
+=C2=A0 if (!keep_bs)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 struct multiboot_tag_basic_meminfo *tag<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D (struct multiboot_tag_basic_meminfo *) ptro=
rig;<br>
+=C2=A0 =C2=A0 =C2=A0 tag-&gt;type =3D MULTIBOOT_TAG_TYPE_BASIC_MEMINFO;<br=
>
+=C2=A0 =C2=A0 =C2=A0 tag-&gt;size =3D sizeof (struct multiboot_tag_basic_m=
eminfo);<br>
<br>
-=C2=A0 =C2=A0 /* Convert from bytes to kilobytes.=C2=A0 */<br>
-=C2=A0 =C2=A0 tag-&gt;mem_lower =3D grub_mmap_get_lower () / 1024;<br>
-=C2=A0 =C2=A0 tag-&gt;mem_upper =3D grub_mmap_get_upper () / 1024;<br>
-=C2=A0 =C2=A0 ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBOOT_TAG_ALIGN)<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<br>
-=C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 /* Convert from bytes to kilobytes.=C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 tag-&gt;mem_lower =3D grub_mmap_get_lower () / 1024;<=
br>
+=C2=A0 =C2=A0 =C2=A0 tag-&gt;mem_upper =3D grub_mmap_get_upper () / 1024;<=
br>
+=C2=A0 =C2=A0 =C2=A0 ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBOOT_TAG_AL=
IGN)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<br>
+=C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0struct grub_net_network_level_interface *net;<br>
@@ -890,27 +892,24 @@ grub_multiboot_make_mbi (grub_uint32_t *target)<br>
=C2=A0 =C2=A0 =C2=A0grub_efi_uintn_t efi_desc_size;<br>
=C2=A0 =C2=A0 =C2=A0grub_efi_uint32_t efi_desc_version;<br>
<br>
-=C2=A0 =C2=A0 tag-&gt;type =3D MULTIBOOT_TAG_TYPE_EFI_MMAP;<br>
-=C2=A0 =C2=A0 tag-&gt;size =3D sizeof (*tag) + efi_mmap_size;<br>
-<br>
=C2=A0 =C2=A0 =C2=A0if (!keep_bs)<br>
-=C2=A0 =C2=A0 =C2=A0 err =3D grub_efi_finish_boot_services (&amp;efi_mmap_=
size, tag-&gt;efi_mmap, NULL,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &=
amp;efi_desc_size, &amp;efi_desc_version);<br>
-=C2=A0 =C2=A0 else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_efi_get_memory_map (&amp;efi_mmap_size=
, (void *) tag-&gt;efi_mmap,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 NULL,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;efi_desc_size, &a=
mp;efi_desc_version) &lt;=3D 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_error (GRUB_ERR_IO, &quot;c=
ouldn&#39;t retrieve memory map&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;type =3D MULTIBOOT_TAG_TYPE_EFI_MMAP;<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;size =3D sizeof (*tag) + efi_mmap_size;=
<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_efi_finish_boot_services (&amp;efi=
_mmap_size, tag-&gt;efi_mmap, NULL,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 &amp;efi_desc_size, &amp;efi_desc_version);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;descr_size =3D efi_desc_size;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;descr_vers =3D efi_desc_version;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;size =3D sizeof (*tag) + efi_mmap_size;=
<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBOOT_=
TAG_ALIGN)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 if (err)<br>
-=C2=A0 =C2=A0 =C2=A0 return err;<br>
-=C2=A0 =C2=A0 tag-&gt;descr_size =3D efi_desc_size;<br>
-=C2=A0 =C2=A0 tag-&gt;descr_vers =3D efi_desc_version;<br>
-=C2=A0 =C2=A0 tag-&gt;size =3D sizeof (*tag) + efi_mmap_size;<br>
-<br>
-=C2=A0 =C2=A0 ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBOOT_TAG_ALIGN)<br=
>
-=C2=A0 =C2=A0 =C2=A0 / sizeof (grub_properly_aligned_t);<br>
=C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0if (keep_bs)<br>
--<br>
1.7.10.4<br>
<br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a11c287060f77d6052db7a850--

