Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1afrVd-0002tO-Bx
	for mharc-grub-devel@gnu.org; Tue, 15 Mar 2016 12:07:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56264)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrVa-0002qe-Hs
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:07:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrVY-0003ON-UA
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:07:46 -0400
Received: from mail-wm0-x242.google.com ([2a00:1450:400c:c09::242]:32842)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrVY-0003OD-Ih
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:07:44 -0400
Received: by mail-wm0-x242.google.com with SMTP id o64so2166925wme.0
	for <grub-devel@gnu.org>; Tue, 15 Mar 2016 09:07:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=9D8EKwGbKsHlpLUmbtsaLPJVfhD2oWiTqeqaJfocLiM=;
	b=MX/Tgp9pEdM3FW8WGaoh6TUeIczhji2cOvZ/5KeCUt55FiLjLCm/BOui4Djv9oZ259
	CqTT57XKOCbvwuE5epMqDNo1idjXzswd/ZOGda03aGXt6hSbuTKF1OUwbhhhLYd0re8H
	1iUBTVTvVr6ZHbrZazPWzpKNtTNtZfmlxtLlUd03lV5PNnal4FmNuPV+GAVlOAmdSFbW
	DQic0actkwAKPAMc4A62gv6uWlX1cuxmfYikaa57UbqTorxAhf2OqJH6FzHdgxRCvc8u
	DxB7Y5MczBTpeGEw3OzWWgt8nde6tVnkVUid/SgTPfcpHfOumrbeyhp1fnbF/k+lWECi
	wYiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=9D8EKwGbKsHlpLUmbtsaLPJVfhD2oWiTqeqaJfocLiM=;
	b=aYp7v+PpWYtFaxI1sOJ4ME2VVj+Nlu/ZZGeEeTMxUM9X1gffE2Crickhztr0ZIs201
	jnsvMH9NRdre5U/YrZ35Ss+UFjE+TgEJFoHrhuyrkqJCM6yGurN2QloCu5h5H1X8zbmO
	pP15Vf5YwrFlaD2aetdQfrY0Kp7UHZjROlAKTizgNR1w97Ib03DjLZULmfvp7rt2ASMU
	/HIyiw4QA88cLeYm5f9C+N0golt69hJfTeSCEM2WflnyIIxWGcmTVrcFTF65RblardDa
	wJIkrrZBMyN2flOXfFAZoRtkHuj+lo8HK6C/QIIv00Z6da7HYatjALffCeBpQ1ikCiDV
	jXTA==
X-Gm-Message-State: AD7BkJIPatGBPNpUI06hqK20WJUb56FpvPqs+fIpJZnG8P1vkHxUNmtFMxTjnsDWgE1cDltombrMY3wxuW2Pwg==
MIME-Version: 1.0
X-Received: by 10.194.121.136 with SMTP id lk8mr33926283wjb.92.1458058063958; 
	Tue, 15 Mar 2016 09:07:43 -0700 (PDT)
Received: by 10.28.22.211 with HTTP; Tue, 15 Mar 2016 09:07:43 -0700 (PDT)
In-Reply-To: <1458055562-24950-5-git-send-email-daniel.kiper@oracle.com>
References: <1458055562-24950-1-git-send-email-daniel.kiper@oracle.com>
	<1458055562-24950-5-git-send-email-daniel.kiper@oracle.com>
Date: Tue, 15 Mar 2016 17:07:43 +0100
Message-ID: <CAEaD8JP6BJQkrLSN+GgPDqYtiXMgq=A3CnhbVHv9xZ57x4NH6Q@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v4 3/4 - FOR REVIEW ONLY] multiboot2: Do not pass
	memory maps to image if EFI boot services are enabled
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=089e01227f42f6ddd6052e1898fa
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::242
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
X-List-Received-Date: Tue, 15 Mar 2016 16:07:48 -0000

--089e01227f42f6ddd6052e1898fa
Content-Type: text/plain; charset=UTF-8

Looks good. Let's give a day for others to comment. Is the second email the
version for commit?

On Tuesday, March 15, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:

> Do not pass memory maps to image if it asked for EFI boot services.
> Main reason for not providing maps is because they will likely be
> invalid. We do a few allocations after filling them, e.g. for relocator
> needs. Usually we do not care as we would already finish boot services.
> If we keep boot services then it is easier to not provide maps. However,
> if image needs memory maps and they are not provided by bootloader then
> it should get them itself just before ExitBootServices() call.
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
> index 6c04402..ad1553b 100644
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
> @@ -755,12 +755,13 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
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
> @@ -776,18 +777,19 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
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
> @@ -886,27 +888,24 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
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

--089e01227f42f6ddd6052e1898fa
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Looks good. Let&#39;s give a day for others to comment. Is the second email=
 the version for commit?<br><br>On Tuesday, March 15, 2016, Daniel Kiper &l=
t;<a href=3D"mailto:daniel.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt=
; wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex">Do not pass memory maps to image=
 if it asked for EFI boot services.<br>
Main reason for not providing maps is because they will likely be<br>
invalid. We do a few allocations after filling them, e.g. for relocator<br>
needs. Usually we do not care as we would already finish boot services.<br>
If we keep boot services then it is easier to not provide maps. However,<br=
>
if image needs memory maps and they are not provided by bootloader then<br>
it should get them itself just before ExitBootServices() call.<br>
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
index 6c04402..ad1553b 100644<br>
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
@@ -755,12 +755,13 @@ grub_multiboot_make_mbi (grub_uint32_t *target)<br>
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
@@ -776,18 +777,19 @@ grub_multiboot_make_mbi (grub_uint32_t *target)<br>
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
@@ -886,27 +888,24 @@ grub_multiboot_make_mbi (grub_uint32_t *target)<br>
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

--089e01227f42f6ddd6052e1898fa--

