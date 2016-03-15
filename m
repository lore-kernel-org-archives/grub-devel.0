Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aftQy-0003ZC-Aa
	for mharc-grub-devel@gnu.org; Tue, 15 Mar 2016 14:11:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38602)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aftQq-0003TK-Fl
	for grub-devel@gnu.org; Tue, 15 Mar 2016 14:11:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aftQo-0004gt-LD
	for grub-devel@gnu.org; Tue, 15 Mar 2016 14:11:00 -0400
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:38030)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aftQo-0004ga-8I
	for grub-devel@gnu.org; Tue, 15 Mar 2016 14:10:58 -0400
Received: by mail-wm0-x233.google.com with SMTP id l68so38654346wml.1
	for <grub-devel@gnu.org>; Tue, 15 Mar 2016 11:10:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=X0mTAJ9la7O+E28uC1I5wHr43WESHbWiZ4ETpMG0L6I=;
	b=I1i2ZnHWMi7zVxWL3vSckDqGf6bEMqWJJRY45E+7ucSrATFqkBetOA1FRCn+dMJYOX
	mAQPo1BrKD8lWkL0QXmUvu7tI+kHEgfTWAqz/Zak+v9QTz4uy0PgrC+eaXMJdnvzXMgT
	YrlLkILMfXpLTeacuKP3HSWHHoKzAr2VbrrF61MQVaZKaaLGHUjQF6CMyz6yEnGFWKZF
	9s0RJ6QtT19gop+dJPzzG+ZzOIjOmHsHMfI/JxRdJBhMwI65LpPX6GJffGGCY7heUSpA
	Yk55kphedGBdKWHnWGrx/gbNSIS6A9mLyRAYgBBMNT7uobXc6Dw3SVo3fR4/0AMkW3WV
	rLAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=X0mTAJ9la7O+E28uC1I5wHr43WESHbWiZ4ETpMG0L6I=;
	b=PwZpbF00O+EnonUdeyUFUM99CVNRne/w58syu8V8YKbn8fRzB/75LmjPDeCLIz8YeZ
	8qtje2rQMuh1Y4yxTeAb3cGebluQvSWTyldLVeXUEJ2K7bbFS09+tWAGYK8cJzKLULbN
	vcXHw+8ByX0p2iELky9wSbyhiHil3VHFNyYDGbbfbIDytDRHFNBY2OObWHrkctRHaj1L
	J7G7zkNPllxTr/NSmfyWeOPM//35OsnTnlWTMZJXphNrxM2zAAzVad0bEjNDf5NuOwwD
	ezAn7kKtpH+l5JRaPVaIjsWUHVgcDdSBGfbh1Yk2jBlOXHKcfu5iJG7Gj2RD/F5o97tg
	V9yw==
X-Gm-Message-State: AD7BkJKv4g57Z05qaifCGXVIplOAraxn8+2p6+QoMI7f/tRUxOCu/I3NZ0ftkK9bQAyGhpYJYWfuum3MYjs3yA==
X-Received: by 10.28.177.132 with SMTP id a126mr23985459wmf.86.1458065457622; 
	Tue, 15 Mar 2016 11:10:57 -0700 (PDT)
MIME-Version: 1.0
References: <1458055562-24950-1-git-send-email-daniel.kiper@oracle.com>
	<1458055562-24950-5-git-send-email-daniel.kiper@oracle.com>
	<CAEaD8JP6BJQkrLSN+GgPDqYtiXMgq=A3CnhbVHv9xZ57x4NH6Q@mail.gmail.com>
	<56E84F10.5080804@gmail.com>
In-Reply-To: <56E84F10.5080804@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 15 Mar 2016 18:10:48 +0000
Message-ID: <CAEaD8JMgHphk31781sFpZVcT5+Q+Sj1LGpNfvhr3cbT=+sU1Lg@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v4 3/4 - FOR REVIEW ONLY] multiboot2: Do not pass
	memory maps to image if EFI boot services are enabled
To: Andrei Borzenkov <arvidjaar@gmail.com>,
	Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=001a114534c6a9382a052e1a51bf
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::233
Cc: "jgross@suse.com" <jgross@suse.com>,
	"eric.snowberg@oracle.com" <eric.snowberg@oracle.com>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>,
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
X-List-Received-Date: Tue, 15 Mar 2016 18:11:06 -0000

--001a114534c6a9382a052e1a51bf
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le mar. 15 mars 2016 19:06, Andrei Borzenkov <arvidjaar@gmail.com> a =C3=A9=
crit :

> 15.03.2016 19:07, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
> > Looks good. Let's give a day for others to comment. Is the second email
> the
> > version for commit?
> >
> > On Tuesday, March 15, 2016, Daniel Kiper <daniel.kiper@oracle.com>
> wrote:
> >
> >> Do not pass memory maps to image if it asked for EFI boot services.
> >> Main reason for not providing maps is because they will likely be
> >> invalid. We do a few allocations after filling them, e.g. for relocato=
r
> >> needs. Usually we do not care as we would already finish boot services=
.
> >> If we keep boot services then it is easier to not provide maps. Howeve=
r,
> >> if image needs memory maps and they are not provided by bootloader the=
n
> >> it should get them itself just before ExitBootServices() call.
> >>
>
> Are there any existing users of it that rely on memory map provided by
> bootloader? What if image explicitly requested non-optional memory map?
> According to multiboot specification it is valid and bootloader must
> either provide requested information or fail load.
>
I think you have a point. @Daniel, is current behavior a problem for you?
Don't you just ignore the memory map in this case?

>
> >> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com <javascript:;>>
> >> Reviewed-by: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com
> <javascript:;>>
> >> ---
> >> v3 - suggestions/fixes:
> >>    - improve commit message
> >>      (suggested by Konrad Rzeszutek Wilk and Vladimir 'phcoder'
> >> Serbinenko).
> >> ---
> >>  grub-core/loader/multiboot_mbi2.c |   71
> >> ++++++++++++++++++-------------------
> >>  1 file changed, 35 insertions(+), 36 deletions(-)
> >>
> >> diff --git a/grub-core/loader/multiboot_mbi2.c
> >> b/grub-core/loader/multiboot_mbi2.c
> >> index 6c04402..ad1553b 100644
> >> --- a/grub-core/loader/multiboot_mbi2.c
> >> +++ b/grub-core/loader/multiboot_mbi2.c
> >> @@ -390,7 +390,7 @@ static grub_size_t
> >>  grub_multiboot_get_mbi_size (void)
> >>  {
> >>  #ifdef GRUB_MACHINE_EFI
> >> -  if (!efi_mmap_size)
> >> +  if (!keep_bs && !efi_mmap_size)
> >>      find_efi_mmap_size ();
> >>  #endif
> >>    return 2 * sizeof (grub_uint32_t) + sizeof (struct multiboot_tag)
> >> @@ -755,12 +755,13 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
> >>        }
> >>    }
> >>
> >> -  {
> >> -    struct multiboot_tag_mmap *tag =3D (struct multiboot_tag_mmap *)
> >> ptrorig;
> >> -    grub_fill_multiboot_mmap (tag);
> >> -    ptrorig +=3D ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> >> -      / sizeof (grub_properly_aligned_t);
> >> -  }
> >> +  if (!keep_bs)
> >> +    {
> >> +      struct multiboot_tag_mmap *tag =3D (struct multiboot_tag_mmap *=
)
> >> ptrorig;
> >> +      grub_fill_multiboot_mmap (tag);
> >> +      ptrorig +=3D ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> >> +       / sizeof (grub_properly_aligned_t);
> >> +    }
> >>
> >>    {
> >>      struct multiboot_tag_elf_sections *tag
> >> @@ -776,18 +777,19 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
> >>        / sizeof (grub_properly_aligned_t);
> >>    }
> >>
> >> -  {
> >> -    struct multiboot_tag_basic_meminfo *tag
> >> -      =3D (struct multiboot_tag_basic_meminfo *) ptrorig;
> >> -    tag->type =3D MULTIBOOT_TAG_TYPE_BASIC_MEMINFO;
> >> -    tag->size =3D sizeof (struct multiboot_tag_basic_meminfo);
> >> +  if (!keep_bs)
> >> +    {
> >> +      struct multiboot_tag_basic_meminfo *tag
> >> +       =3D (struct multiboot_tag_basic_meminfo *) ptrorig;
> >> +      tag->type =3D MULTIBOOT_TAG_TYPE_BASIC_MEMINFO;
> >> +      tag->size =3D sizeof (struct multiboot_tag_basic_meminfo);
> >>
> >> -    /* Convert from bytes to kilobytes.  */
> >> -    tag->mem_lower =3D grub_mmap_get_lower () / 1024;
> >> -    tag->mem_upper =3D grub_mmap_get_upper () / 1024;
> >> -    ptrorig +=3D ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> >> -       / sizeof (grub_properly_aligned_t);
> >> -  }
> >> +      /* Convert from bytes to kilobytes.  */
> >> +      tag->mem_lower =3D grub_mmap_get_lower () / 1024;
> >> +      tag->mem_upper =3D grub_mmap_get_upper () / 1024;
> >> +      ptrorig +=3D ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> >> +       / sizeof (grub_properly_aligned_t);
> >> +    }
> >>
> >>    {
> >>      struct grub_net_network_level_interface *net;
> >> @@ -886,27 +888,24 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
> >>      grub_efi_uintn_t efi_desc_size;
> >>      grub_efi_uint32_t efi_desc_version;
> >>
> >> -    tag->type =3D MULTIBOOT_TAG_TYPE_EFI_MMAP;
> >> -    tag->size =3D sizeof (*tag) + efi_mmap_size;
> >> -
> >>      if (!keep_bs)
> >> -      err =3D grub_efi_finish_boot_services (&efi_mmap_size,
> tag->efi_mmap,
> >> NULL,
> >> -                                          &efi_desc_size,
> >> &efi_desc_version);
> >> -    else
> >>        {
> >> -       if (grub_efi_get_memory_map (&efi_mmap_size, (void *)
> >> tag->efi_mmap,
> >> -                                    NULL,
> >> -                                    &efi_desc_size, &efi_desc_version=
)
> <=3D
> >> 0)
> >> -         err =3D grub_error (GRUB_ERR_IO, "couldn't retrieve memory
> map");
> >> +       tag->type =3D MULTIBOOT_TAG_TYPE_EFI_MMAP;
> >> +       tag->size =3D sizeof (*tag) + efi_mmap_size;
> >> +
> >> +       err =3D grub_efi_finish_boot_services (&efi_mmap_size,
> >> tag->efi_mmap, NULL,
> >> +                                            &efi_desc_size,
> >> &efi_desc_version);
> >> +
> >> +       if (err)
> >> +         return err;
> >> +
> >> +       tag->descr_size =3D efi_desc_size;
> >> +       tag->descr_vers =3D efi_desc_version;
> >> +       tag->size =3D sizeof (*tag) + efi_mmap_size;
> >> +
> >> +       ptrorig +=3D ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> >> +         / sizeof (grub_properly_aligned_t);
> >>        }
> >> -    if (err)
> >> -      return err;
> >> -    tag->descr_size =3D efi_desc_size;
> >> -    tag->descr_vers =3D efi_desc_version;
> >> -    tag->size =3D sizeof (*tag) + efi_mmap_size;
> >> -
> >> -    ptrorig +=3D ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> >> -      / sizeof (grub_properly_aligned_t);
> >>    }
> >>
> >>    if (keep_bs)
> >> --
> >> 1.7.10.4
> >>
> >>
> >
>
>

--001a114534c6a9382a052e1a51bf
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le mar. 15 mars 2016 19=
:06, Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">15.03.2016 19:07, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=B8=D1=
=88=D0=B5=D1=82:<br>
&gt; Looks good. Let&#39;s give a day for others to comment. Is the second =
email the<br>
&gt; version for commit?<br>
&gt;<br>
&gt; On Tuesday, March 15, 2016, Daniel Kiper &lt;<a href=3D"mailto:daniel.=
kiper@oracle.com" target=3D"_blank">daniel.kiper@oracle.com</a>&gt; wrote:<=
br>
&gt;<br>
&gt;&gt; Do not pass memory maps to image if it asked for EFI boot services=
.<br>
&gt;&gt; Main reason for not providing maps is because they will likely be<=
br>
&gt;&gt; invalid. We do a few allocations after filling them, e.g. for relo=
cator<br>
&gt;&gt; needs. Usually we do not care as we would already finish boot serv=
ices.<br>
&gt;&gt; If we keep boot services then it is easier to not provide maps. Ho=
wever,<br>
&gt;&gt; if image needs memory maps and they are not provided by bootloader=
 then<br>
&gt;&gt; it should get them itself just before ExitBootServices() call.<br>
&gt;&gt;<br>
<br>
Are there any existing users of it that rely on memory map provided by<br>
bootloader? What if image explicitly requested non-optional memory map?<br>
According to multiboot specification it is valid and bootloader must<br>
either provide requested information or fail load.<br></blockquote></div><d=
iv>I think you have a point. @Daniel, is current behavior a problem for you=
? Don&#39;t you just ignore the memory map in this case?</div><div class=3D=
"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">
<br>
&gt;&gt; Signed-off-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@ora=
cle.com" target=3D"_blank">daniel.kiper@oracle.com</a> &lt;javascript:;&gt;=
&gt;<br>
&gt;&gt; Reviewed-by: Konrad Rzeszutek Wilk &lt;<a href=3D"mailto:konrad.wi=
lk@oracle.com" target=3D"_blank">konrad.wilk@oracle.com</a> &lt;javascript:=
;&gt;&gt;<br>
&gt;&gt; ---<br>
&gt;&gt; v3 - suggestions/fixes:<br>
&gt;&gt;=C2=A0 =C2=A0 - improve commit message<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 (suggested by Konrad Rzeszutek Wilk and Vladim=
ir &#39;phcoder&#39;<br>
&gt;&gt; Serbinenko).<br>
&gt;&gt; ---<br>
&gt;&gt;=C2=A0 grub-core/loader/multiboot_mbi2.c |=C2=A0 =C2=A071<br>
&gt;&gt; ++++++++++++++++++-------------------<br>
&gt;&gt;=C2=A0 1 file changed, 35 insertions(+), 36 deletions(-)<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/grub-core/loader/multiboot_mbi2.c<br>
&gt;&gt; b/grub-core/loader/multiboot_mbi2.c<br>
&gt;&gt; index 6c04402..ad1553b 100644<br>
&gt;&gt; --- a/grub-core/loader/multiboot_mbi2.c<br>
&gt;&gt; +++ b/grub-core/loader/multiboot_mbi2.c<br>
&gt;&gt; @@ -390,7 +390,7 @@ static grub_size_t<br>
&gt;&gt;=C2=A0 grub_multiboot_get_mbi_size (void)<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt;=C2=A0 #ifdef GRUB_MACHINE_EFI<br>
&gt;&gt; -=C2=A0 if (!efi_mmap_size)<br>
&gt;&gt; +=C2=A0 if (!keep_bs &amp;&amp; !efi_mmap_size)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 find_efi_mmap_size ();<br>
&gt;&gt;=C2=A0 #endif<br>
&gt;&gt;=C2=A0 =C2=A0 return 2 * sizeof (grub_uint32_t) + sizeof (struct mu=
ltiboot_tag)<br>
&gt;&gt; @@ -755,12 +755,13 @@ grub_multiboot_make_mbi (grub_uint32_t *targ=
et)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;=C2=A0 =C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt; -=C2=A0 {<br>
&gt;&gt; -=C2=A0 =C2=A0 struct multiboot_tag_mmap *tag =3D (struct multiboo=
t_tag_mmap *)<br>
&gt;&gt; ptrorig;<br>
&gt;&gt; -=C2=A0 =C2=A0 grub_fill_multiboot_mmap (tag);<br>
&gt;&gt; -=C2=A0 =C2=A0 ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBOOT_TAG_=
ALIGN)<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 / sizeof (grub_properly_aligned_t);<br>
&gt;&gt; -=C2=A0 }<br>
&gt;&gt; +=C2=A0 if (!keep_bs)<br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 struct multiboot_tag_mmap *tag =3D (struct m=
ultiboot_tag_mmap *)<br>
&gt;&gt; ptrorig;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 grub_fill_multiboot_mmap (tag);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBO=
OT_TAG_ALIGN)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<br=
>
&gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 struct multiboot_tag_elf_sections *tag<br>
&gt;&gt; @@ -776,18 +777,19 @@ grub_multiboot_make_mbi (grub_uint32_t *targ=
et)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 / sizeof (grub_properly_aligned_t);<br>
&gt;&gt;=C2=A0 =C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt; -=C2=A0 {<br>
&gt;&gt; -=C2=A0 =C2=A0 struct multiboot_tag_basic_meminfo *tag<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =3D (struct multiboot_tag_basic_meminfo *) p=
trorig;<br>
&gt;&gt; -=C2=A0 =C2=A0 tag-&gt;type =3D MULTIBOOT_TAG_TYPE_BASIC_MEMINFO;<=
br>
&gt;&gt; -=C2=A0 =C2=A0 tag-&gt;size =3D sizeof (struct multiboot_tag_basic=
_meminfo);<br>
&gt;&gt; +=C2=A0 if (!keep_bs)<br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 struct multiboot_tag_basic_meminfo *tag<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D (struct multiboot_tag_basic_meminf=
o *) ptrorig;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 tag-&gt;type =3D MULTIBOOT_TAG_TYPE_BASIC_ME=
MINFO;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 tag-&gt;size =3D sizeof (struct multiboot_ta=
g_basic_meminfo);<br>
&gt;&gt;<br>
&gt;&gt; -=C2=A0 =C2=A0 /* Convert from bytes to kilobytes.=C2=A0 */<br>
&gt;&gt; -=C2=A0 =C2=A0 tag-&gt;mem_lower =3D grub_mmap_get_lower () / 1024=
;<br>
&gt;&gt; -=C2=A0 =C2=A0 tag-&gt;mem_upper =3D grub_mmap_get_upper () / 1024=
;<br>
&gt;&gt; -=C2=A0 =C2=A0 ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBOOT_TAG_=
ALIGN)<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<br=
>
&gt;&gt; -=C2=A0 }<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 /* Convert from bytes to kilobytes.=C2=A0 */=
<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 tag-&gt;mem_lower =3D grub_mmap_get_lower ()=
 / 1024;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 tag-&gt;mem_upper =3D grub_mmap_get_upper ()=
 / 1024;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBO=
OT_TAG_ALIGN)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<br=
>
&gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 struct grub_net_network_level_interface *net;<=
br>
&gt;&gt; @@ -886,27 +888,24 @@ grub_multiboot_make_mbi (grub_uint32_t *targ=
et)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 grub_efi_uintn_t efi_desc_size;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 grub_efi_uint32_t efi_desc_version;<br>
&gt;&gt;<br>
&gt;&gt; -=C2=A0 =C2=A0 tag-&gt;type =3D MULTIBOOT_TAG_TYPE_EFI_MMAP;<br>
&gt;&gt; -=C2=A0 =C2=A0 tag-&gt;size =3D sizeof (*tag) + efi_mmap_size;<br>
&gt;&gt; -<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 if (!keep_bs)<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 err =3D grub_efi_finish_boot_services (&amp;=
efi_mmap_size, tag-&gt;efi_mmap,<br>
&gt;&gt; NULL,<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &amp;efi_desc_size,<br>
&gt;&gt; &amp;efi_desc_version);<br>
&gt;&gt; -=C2=A0 =C2=A0 else<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_efi_get_memory_map (&amp;efi_=
mmap_size, (void *)<br>
&gt;&gt; tag-&gt;efi_mmap,<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 NULL,<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;efi_des=
c_size, &amp;efi_desc_version) &lt;=3D<br>
&gt;&gt; 0)<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_error (GRUB_ERR_IO=
, &quot;couldn&#39;t retrieve memory map&quot;);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;type =3D MULTIBOOT_TAG_TYPE_EF=
I_MMAP;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;size =3D sizeof (*tag) + efi_m=
map_size;<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_efi_finish_boot_services =
(&amp;efi_mmap_size,<br>
&gt;&gt; tag-&gt;efi_mmap, NULL,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 &amp;efi_desc_size,<br>
&gt;&gt; &amp;efi_desc_version);<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;descr_size =3D efi_desc_size;<=
br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;descr_vers =3D efi_desc_versio=
n;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;size =3D sizeof (*tag) + efi_m=
map_size;<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ptrorig +=3D ALIGN_UP (tag-&gt;size, M=
ULTIBOOT_TAG_ALIGN)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned=
_t);<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt; -=C2=A0 =C2=A0 if (err)<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 return err;<br>
&gt;&gt; -=C2=A0 =C2=A0 tag-&gt;descr_size =3D efi_desc_size;<br>
&gt;&gt; -=C2=A0 =C2=A0 tag-&gt;descr_vers =3D efi_desc_version;<br>
&gt;&gt; -=C2=A0 =C2=A0 tag-&gt;size =3D sizeof (*tag) + efi_mmap_size;<br>
&gt;&gt; -<br>
&gt;&gt; -=C2=A0 =C2=A0 ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBOOT_TAG_=
ALIGN)<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 / sizeof (grub_properly_aligned_t);<br>
&gt;&gt;=C2=A0 =C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 if (keep_bs)<br>
&gt;&gt; --<br>
&gt;&gt; 1.7.10.4<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;<br>
<br>
</blockquote></div>

--001a114534c6a9382a052e1a51bf--

