Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hLSJn-0004JP-5o
	for mharc-grub-devel@gnu.org; Tue, 30 Apr 2019 08:57:07 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41734)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hLSJi-0004I1-5o
	for grub-devel@gnu.org; Tue, 30 Apr 2019 08:57:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hLSJg-00008L-7D
	for grub-devel@gnu.org; Tue, 30 Apr 2019 08:57:02 -0400
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:34869)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hLSJe-00007N-Pe
	for grub-devel@gnu.org; Tue, 30 Apr 2019 08:57:00 -0400
Received: by mail-ed1-x543.google.com with SMTP id y67so12232264ede.2
	for <grub-devel@gnu.org>; Tue, 30 Apr 2019 05:56:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=58aVFJ2YUPeHw3HwDW9Wa+ymPDn5t7gy/hPK/VbXGqs=;
	b=CGuNYGjlbGsrtxdra1VZPg1wvNEHdx1PEiHXovARFwtws906J0zkA3Mfqt/lNFSU/k
	c7rHiV6lE9/gaiPwyANdzJP3dKem2+v8DeaJ1jshp9pHBrDY9WCMe8OjnpFkHCRqIror
	6CEqoHVaeRLZ8pLMhRvWw+Al0g+SWRWbBSCc1ome1wuQhHQ2Z/kob62W1Y+lM7oFn4ap
	mB7pNbqgcClNJ2yyT9Yu6VOUpZs6p18AGIVAZcud22xsycxYS+G0SFIHk8AXz3DgVWCq
	URiqmiJdFb+/HHHtiCObbrnQmtt/Dm4c7NGnLZZI1lpPTmMFCH+SHE4r9W+2ScsKnW1L
	LaXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=58aVFJ2YUPeHw3HwDW9Wa+ymPDn5t7gy/hPK/VbXGqs=;
	b=dzuJQMZVs02lw5N8CgKDuDNIrM8ZpdtfEhJyi7in4SwTCbMvIwf5+m8uYa0YTPlo4y
	QIIqkD6RulydykkvOn779kMCdT+fPjvrnk5oulYXcZHAhSGxizA9rwLDiEjVjzgU6e8Y
	gZAFF58WHlo2w/9dRlXc3CZbNPbUu5+ljKiyhydYzNgUXnE/S6DRCUWH3Gi8rFz5QCZv
	xz5RW7KkhkRXyUY7+rr+gnYidR/M2A6v+P0yWUyIjcXg5VfwC4nrWDZOgZIINGyutFtU
	W2DySUQhczM4dzTrEiNt7Z/rHEI5V9pwwR2PLIBJGuqvfLg5raDtb6Uk5B15STOBiynl
	Ae4A==
X-Gm-Message-State: APjAAAWf5w5ousBuyjiuY6ksfcDr5zOzYwNU70ePIhiSXXfIsCNoDdT3
	h6FYFS5UJ/xg3qz9irrUkawUcd+TAs4PijdWMkudRQ==
X-Google-Smtp-Source: APXvYqwI7Nt7CSuf1jSUfFqc5tzgsYyHW8i3dYprUzQHBMQf8t9EXuIQV5vDvlxKU+9TUgR+QTOWG1/+RV2f5QXn02Y=
X-Received: by 2002:a17:906:1856:: with SMTP id
	w22mr34395550eje.130.1556629017018; 
	Tue, 30 Apr 2019 05:56:57 -0700 (PDT)
MIME-Version: 1.0
References: <20190430001217.19304-1-agraf@csgraf.de>
	<20190430121423.gxta5es2c3yjlodh@bivouac.eciton.net>
In-Reply-To: <20190430121423.gxta5es2c3yjlodh@bivouac.eciton.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 30 Apr 2019 22:56:43 +1000
Message-ID: <CAEaD8JPd0jC5m-vx+Ahuq6XVp7YDwFXpNov6RfCpwGh+uLTeHA@mail.gmail.com>
Subject: Re: [PATCH] arm: Move trampolines into code section
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000009b458a0587beefa0"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::543
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 30 Apr 2019 12:57:05 -0000

--0000000000009b458a0587beefa0
Content-Type: text/plain; charset="UTF-8"

On Tue, 30 Apr 2019, 22:15 Leif Lindholm, <leif.lindholm@linaro.org> wrote:

> On Tue, Apr 30, 2019 at 02:12:17AM +0200, Alexander Graf wrote:
> > When creating T32->A32 transition jumps, the relocation code in grub
> > will generate trampolines. These trampolines live in the .data section
> > of our PE binary which means they are not marked as executable.
>
> Which was always a bug.
>
> > This misbehavior was unmasked by commit a51f953f4ee87 ("mkimage: Align
> > efi sections on 4k boundary") which made the X/NX boundary more obvious
> > because everything became page aligned.
> >
> > To put things into proper order, let's move the arm trampolines into the
> > .text section instead. That way everyone knows they are executable.
> >
> > Fixes: a51f953f4ee87 ("mkimage: Align efi sections on 4k boundary")
> > Reported-by: Julien ROBIN <julien.robin28@free.fr>
> > Reported-by: Leif Lindholm <leif.lindholm@linaro.org>
> >
> > Signed-off-by: Alexander Graf <agraf@csgraf.de>
>
> Right, so with a brain that's actually awake:
>
> > ---
> >  util/grub-mkimagexx.c | 29 +++++++++++++----------------
> >  1 file changed, 13 insertions(+), 16 deletions(-)
> >
> > diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
> > index 2059890c3..af23fae52 100644
> > --- a/util/grub-mkimagexx.c
> > +++ b/util/grub-mkimagexx.c
> > @@ -2197,25 +2197,10 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const
> char *kernel_path,
> >         }
> >        }
> >
> > -  layout->kernel_size = ALIGN_UP (layout->kernel_size +
> image_target->vaddr_offset,
> > -                           image_target->section_align)
> > -    - image_target->vaddr_offset;
> > -  layout->exec_size = layout->kernel_size;
> > -
> > -  /* .data */
> > -  for (i = 0, s = smd->sections;
> > -       i < smd->num_sections;
> > -       i++, s = (Elf_Shdr *) ((char *) s + smd->section_entsize))
> > -    if (SUFFIX (is_data_section) (s, image_target))
> > -      layout->kernel_size = SUFFIX (put_section) (s, i,
> layout->kernel_size, smd,
> > -                                               image_target);
> > -
>
> This patch only moves the below ifdef/conditional before the above
> stanza, which remains unchanged. So this does not affect !armhf at
> all. The generated diff is less than helpful here.
>
> >  #ifdef MKIMAGE_ELF32
> >    if (image_target->elf_target == EM_ARM)
> >      {
> >        grub_size_t tramp;
> > -      layout->kernel_size = ALIGN_UP (layout->kernel_size +
> image_target->vaddr_offset,
> > -                                   image_target->section_align) -
> image_target->vaddr_offset;
>
> *boggle*, so we were double adjusting these on arm? That explains why
> things were confused/confusing.
>
> >
> >        layout->kernel_size = ALIGN_UP (layout->kernel_size, 16);
> >
> > @@ -2223,10 +2208,22 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const
> char *kernel_path,
>
> However, the line just left out of context here
> # tramp = arm_get_trampoline_size (e, smd->sections, smd->section_entsize,
>
> >                                      smd->num_sections, image_target);
>
> now looks a bit weird. We set "tramp" but never use it.
>
> >
> >        layout->tramp_off = layout->kernel_size;
> > -      layout->kernel_size += ALIGN_UP (tramp, 16);
>
> Because we delete this adjustment.
> Why is that no longer needed?
>
Because this point is no longer a section boundary.

>
> /
>     Leif
>
> >      }
> >  #endif
> >
> > +  layout->kernel_size = ALIGN_UP (layout->kernel_size +
> image_target->vaddr_offset,
> > +                           image_target->section_align)
> > +    - image_target->vaddr_offset;
> > +  layout->exec_size = layout->kernel_size;
> > +
> > +  /* .data */
> > +  for (i = 0, s = smd->sections;
> > +       i < smd->num_sections;
> > +       i++, s = (Elf_Shdr *) ((char *) s + smd->section_entsize))
> > +    if (SUFFIX (is_data_section) (s, image_target))
> > +      layout->kernel_size = SUFFIX (put_section) (s, i,
> layout->kernel_size, smd,
> > +                                               image_target);
> > +
> >    layout->bss_start = layout->kernel_size;
> >    layout->end = layout->kernel_size;
> >
> > --
> > 2.16.4
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000009b458a0587beefa0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Tue, 30 Apr 2019, 22:15 Leif Lindholm, &lt;<a href=
=3D"mailto:leif.lindholm@linaro.org">leif.lindholm@linaro.org</a>&gt; wrote=
:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bor=
der-left:1px #ccc solid;padding-left:1ex">On Tue, Apr 30, 2019 at 02:12:17A=
M +0200, Alexander Graf wrote:<br>
&gt; When creating T32-&gt;A32 transition jumps, the relocation code in gru=
b<br>
&gt; will generate trampolines. These trampolines live in the .data section=
<br>
&gt; of our PE binary which means they are not marked as executable.<br>
<br>
Which was always a bug.<br>
<br>
&gt; This misbehavior was unmasked by commit a51f953f4ee87 (&quot;mkimage: =
Align<br>
&gt; efi sections on 4k boundary&quot;) which made the X/NX boundary more o=
bvious<br>
&gt; because everything became page aligned.<br>
&gt; <br>
&gt; To put things into proper order, let&#39;s move the arm trampolines in=
to the<br>
&gt; .text section instead. That way everyone knows they are executable.<br=
>
&gt; <br>
&gt; Fixes: a51f953f4ee87 (&quot;mkimage: Align efi sections on 4k boundary=
&quot;)<br>
&gt; Reported-by: Julien ROBIN &lt;<a href=3D"mailto:julien.robin28@free.fr=
" target=3D"_blank" rel=3D"noreferrer">julien.robin28@free.fr</a>&gt;<br>
&gt; Reported-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.=
org" target=3D"_blank" rel=3D"noreferrer">leif.lindholm@linaro.org</a>&gt;<=
br>
&gt; <br>
&gt; Signed-off-by: Alexander Graf &lt;<a href=3D"mailto:agraf@csgraf.de" t=
arget=3D"_blank" rel=3D"noreferrer">agraf@csgraf.de</a>&gt;<br>
<br>
Right, so with a brain that&#39;s actually awake:<br>
<br>
&gt; ---<br>
&gt;=C2=A0 util/grub-mkimagexx.c | 29 +++++++++++++----------------<br>
&gt;=C2=A0 1 file changed, 13 insertions(+), 16 deletions(-)<br>
&gt; <br>
&gt; diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c<br>
&gt; index 2059890c3..af23fae52 100644<br>
&gt; --- a/util/grub-mkimagexx.c<br>
&gt; +++ b/util/grub-mkimagexx.c<br>
&gt; @@ -2197,25 +2197,10 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const c=
har *kernel_path,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 layout-&gt;kernel_size =3D ALIGN_UP (layout-&gt;kernel_size + =
image_target-&gt;vaddr_offset,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0image_target-&gt;section_align)<br>
&gt; -=C2=A0 =C2=A0 - image_target-&gt;vaddr_offset;<br>
&gt; -=C2=A0 layout-&gt;exec_size =3D layout-&gt;kernel_size;<br>
&gt; -<br>
&gt; -=C2=A0 /* .data */<br>
&gt; -=C2=A0 for (i =3D 0, s =3D smd-&gt;sections;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0i &lt; smd-&gt;num_sections;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0i++, s =3D (Elf_Shdr *) ((char *) s + smd-=
&gt;section_entsize))<br>
&gt; -=C2=A0 =C2=A0 if (SUFFIX (is_data_section) (s, image_target))<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 layout-&gt;kernel_size =3D SUFFIX (put_section) =
(s, i, layout-&gt;kernel_size, smd,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0image_target);<br>
&gt; -<br>
<br>
This patch only moves the below ifdef/conditional before the above<br>
stanza, which remains unchanged. So this does not affect !armhf at<br>
all. The generated diff is less than helpful here.<br>
<br>
&gt;=C2=A0 #ifdef MKIMAGE_ELF32<br>
&gt;=C2=A0 =C2=A0 if (image_target-&gt;elf_target =3D=3D EM_ARM)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_size_t tramp;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 layout-&gt;kernel_size =3D ALIGN_UP (layout-&gt;=
kernel_size + image_target-&gt;vaddr_offset,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0image_target-&gt;se=
ction_align) - image_target-&gt;vaddr_offset;<br>
<br>
*boggle*, so we were double adjusting these on arm? That explains why<br>
things were confused/confusing.<br>
<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 layout-&gt;kernel_size =3D ALIGN_UP (layout=
-&gt;kernel_size, 16);<br>
&gt;=C2=A0 <br>
&gt; @@ -2223,10 +2208,22 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const c=
har *kernel_path,<br>
<br>
However, the line just left out of context here<br>
# tramp =3D arm_get_trampoline_size (e, smd-&gt;sections, smd-&gt;section_e=
ntsize,<br>
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 smd-&gt;num_=
sections, image_target);<br>
<br>
now looks a bit weird. We set &quot;tramp&quot; but never use it.<br>
<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 layout-&gt;tramp_off =3D layout-&gt;kernel_=
size;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 layout-&gt;kernel_size +=3D ALIGN_UP (tramp, 16)=
;<br>
<br>
Because we delete this adjustment.<br>
Why is that no longer needed?<br></blockquote></div></div><div dir=3D"auto"=
>Because this point is no longer a section boundary.</div><div dir=3D"auto"=
><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
/<br>
=C2=A0 =C2=A0 Leif<br>
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 #endif<br>
&gt;=C2=A0 <br>
&gt; +=C2=A0 layout-&gt;kernel_size =3D ALIGN_UP (layout-&gt;kernel_size + =
image_target-&gt;vaddr_offset,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0image_target-&gt;section_align)<br>
&gt; +=C2=A0 =C2=A0 - image_target-&gt;vaddr_offset;<br>
&gt; +=C2=A0 layout-&gt;exec_size =3D layout-&gt;kernel_size;<br>
&gt; +<br>
&gt; +=C2=A0 /* .data */<br>
&gt; +=C2=A0 for (i =3D 0, s =3D smd-&gt;sections;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0i &lt; smd-&gt;num_sections;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0i++, s =3D (Elf_Shdr *) ((char *) s + smd-=
&gt;section_entsize))<br>
&gt; +=C2=A0 =C2=A0 if (SUFFIX (is_data_section) (s, image_target))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 layout-&gt;kernel_size =3D SUFFIX (put_section) =
(s, i, layout-&gt;kernel_size, smd,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0image_target);<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 layout-&gt;bss_start =3D layout-&gt;kernel_size;<br>
&gt;=C2=A0 =C2=A0 layout-&gt;end =3D layout-&gt;kernel_size;<br>
&gt;=C2=A0 =C2=A0 <br>
&gt; -- <br>
&gt; 2.16.4<br>
&gt; <br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000009b458a0587beefa0--

