Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUJIs-0006zH-3h
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2016 14:22:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46284)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUJIo-0006z1-T5
	for grub-devel@gnu.org; Fri, 12 Feb 2016 14:22:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUJIn-0003bK-8p
	for grub-devel@gnu.org; Fri, 12 Feb 2016 14:22:50 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:38384)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUJIm-0003ax-UR
	for grub-devel@gnu.org; Fri, 12 Feb 2016 14:22:49 -0500
Received: by mail-wm0-x235.google.com with SMTP id p63so32321984wmp.1
	for <grub-devel@gnu.org>; Fri, 12 Feb 2016 11:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:content-type; bh=vF8llG+pe+widi/G1YJkKNgQkwkVBoaScMLkgyqVqiQ=;
	b=0SRy+vZ8vNg+qHBxb3UyBI5RjwDmnjsw5cokOxeiJ4cqPr6qM8QN0dI3/z/nINKs9j
	Z6tyVDg0eo//a4wUFN3/O/LL2QgSFdrtSD0tfq2wDZeosCJxqubsblMyU/VuuHJ6c91G
	OVCMnFwdJhDl67hqVPcIuIbfw3ZMp+1vbGHQjoewfxbZ16H7ze2/9SiN/WcLZvk93gFB
	/gSS6fu4cS0Z+1nAiPj/pFuUeCOQ7uLtgzXo4yJvPrifKF/MrPv/mLMD+MSAS632zzTY
	LMc0SIJRMfKg83jChDh2cTJEVR2apMeIwdggHnhpAuu0N01cYNO9oEW7zAxBmH98pXhP
	Co1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:content-type;
	bh=vF8llG+pe+widi/G1YJkKNgQkwkVBoaScMLkgyqVqiQ=;
	b=k41F5CeTu7SKp00HzqESt3nDBCuTanw5wJn1T6l0Hi/HUJ5Gimd1iTs4uooYkzhUiU
	PYKzOhAWt5UbvsEh5JzC3exZTcNfN4YcrQOsIxIIZ8VrGRbkX542LeJWA/xnOd32LiTD
	2wT1yI3pUhWh+SS++bTEhy/Jyy+3Ivgv6Kiv1qFoL3pONDH53qYK9mLTzCy9JC5bhVfe
	GqmpQoyN1BVD97dP5zudvkTUs02vxvfMM80zB2BTunW3wXRnyxZXTCsAFH7X4s/l8Jf6
	/Q+BqDSvU14ziYNiB/5v/I5388W3sZpN/FkhRynnKbe+eThWhUC3xAmPRiPmrq6gY6BS
	j2QA==
X-Gm-Message-State: AG10YOSqrve2quzT3OyEiGfTcV88Cq2b9aIpNHGC/sTqEEIhMGiy09W5R35HdBPyyQU4/PvH4NDvzhA1Y/Es+A==
X-Received: by 10.194.84.175 with SMTP id a15mr3490773wjz.12.1455304968340;
	Fri, 12 Feb 2016 11:22:48 -0800 (PST)
MIME-Version: 1.0
References: <1454964459-28213-1-git-send-email-shea@shealevy.com>
	<1454964459-28213-3-git-send-email-shea@shealevy.com>
	<56BE1B60.5060900@gmail.com>
	<7384a36941a77cced1fde7e3d084280a@shealevy.com>
In-Reply-To: <7384a36941a77cced1fde7e3d084280a@shealevy.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 12 Feb 2016 19:22:38 +0000
Message-ID: <CAEaD8JM1y7soSVFw+Xz03Q=hoQGDf=3ghG7zw9L2CHzROHh_+Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] i386: Add support for loading from android bootimg
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bf0c4bead8e2f052b979778
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::235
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
X-List-Received-Date: Fri, 12 Feb 2016 19:22:52 -0000

--047d7bf0c4bead8e2f052b979778
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Separate command is better as it keeps interface tidy and unpoluted,
decreasing maintenance cost. Correct me if I'm wrong but it should be clear
from context of file is Android image or usual linux one?

Le ven. 12 f=C3=A9vr. 2016 20:19, Shea Levy <shea@shealevy.com> a =C3=A9cri=
t :

> On 2016-02-12 12:50, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> > On 08.02.2016 21:47, Shea Levy wrote:
> >> ---
> >>  grub-core/loader/i386/linux.c | 27 +++++++++++++++++++++------
> >>  1 file changed, 21 insertions(+), 6 deletions(-)
> >>
> >> diff --git a/grub-core/loader/i386/linux.c
> >> b/grub-core/loader/i386/linux.c
> >> index fddcc46..6ab8d3c 100644
> >> --- a/grub-core/loader/i386/linux.c
> >> +++ b/grub-core/loader/i386/linux.c
> >> @@ -35,6 +35,7 @@
> >>  #include <grub/i18n.h>
> >>  #include <grub/lib/cmdline.h>
> >>  #include <grub/linux.h>
> >> +#include <grub/android_bootimg.h>
> >>
> >>  GRUB_MOD_LICENSE ("GPLv3+");
> >>
> >> @@ -695,7 +696,13 @@ grub_cmd_linux (grub_command_t cmd
> >> __attribute__ ((unused)),
> >>        goto fail;
> >>      }
> >>
> >> -  file =3D grub_file_open (argv[0]);
> >> +  char android_cmdline[BOOT_ARGS_SIZE];
> >> +  android_cmdline[0] =3D '\0';
> >> +  if (grub_memcmp (argv[0], "android_bootimg:", sizeof
> >> "android_bootimg:" - 1) =3D=3D 0)
> >> +    grub_android_bootimg_load_kernel (argv[0] + sizeof
> >> "android_bootimg:" - 1,
> >> +                                      &file, android_cmdline);
> >> +  else
> >> +      file =3D grub_file_open (argv[0]);
> > I hoped more for autodetection. This gets a bit hairy and proper
> > separation is better. Sorry for confusion. I think it's simpler with
> > commands like
> > android_bootimg [--no-cmdline] [--no-initrd] IMAGE [EXTRA_ARGUMENTS]
> > by default it will load both IMAGE, with cmdline and initrd. With
> > --no-initrd you can use initrd for custom initrd.
>
> Autodetection would be possible actually, I didn't think of that. If
> grub_file_open fails, we can try grub_android_bootimg_load_kernel on the
> same file. Would that be preferable or do we still want a separate
> command?
>
> >
> >>    if (! file)
> >>      goto fail;
> >>
> >> @@ -1008,12 +1015,20 @@ grub_cmd_linux (grub_command_t cmd
> >> __attribute__ ((unused)),
> >>    linux_cmdline =3D grub_zalloc (maximal_cmdline_size + 1);
> >>    if (!linux_cmdline)
> >>      goto fail;
> >> -  grub_memcpy (linux_cmdline, LINUX_IMAGE, sizeof (LINUX_IMAGE));
> >> +  grub_size_t cmdline_offset =3D 0;
> >> +  if (android_cmdline[0])
> >> +    {
> >> +      cmdline_offset =3D grub_strlen (android_cmdline) + 1;
> >> +      grub_memcpy (linux_cmdline, android_cmdline, cmdline_offset -
> >> 1);
> >> +      linux_cmdline[cmdline_offset - 1] =3D ' ';
> >> +    }
> >> +  grub_memcpy (linux_cmdline + cmdline_offset, LINUX_IMAGE, sizeof
> >> (LINUX_IMAGE));
> >> +  cmdline_offset +=3D sizeof LINUX_IMAGE - 1;
> > LINUX_IMAGE must be at the beginning. don't forget brackets around
> > sizeof.
> >>    grub_create_loader_cmdline (argc, argv,
> >> -                          linux_cmdline
> >> -                          + sizeof (LINUX_IMAGE) - 1,
> >> -                          maximal_cmdline_size
> >> -                          - (sizeof (LINUX_IMAGE) - 1));
> >> +                              linux_cmdline
> >> +                              + cmdline_offset,
> >> +                              maximal_cmdline_size
> >> +                              - cmdline_offset);
> >>
> >>    len =3D prot_file_size;
> >>    if (grub_file_read (file, prot_mode_mem, len) !=3D len &&
> >> !grub_errno)
> >>
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bf0c4bead8e2f052b979778
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Separate command is better as it keeps interface tidy and unpoluted, decrea=
sing maintenance cost. Correct me if I&#39;m wrong but it should be clear f=
rom context of file is Android image or usual linux one?<br><br><div class=
=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0ven. 12 f=C3=A9vr. 2016 20:19,=C2=
=A0Shea Levy &lt;<a href=3D"mailto:shea@shealevy.com">shea@shealevy.com</a>=
&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On 2016-=
02-12 12:50, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko wrote:<br>
&gt; On 08.02.2016 21:47, Shea Levy wrote:<br>
&gt;&gt; ---<br>
&gt;&gt;=C2=A0 grub-core/loader/i386/linux.c | 27 +++++++++++++++++++++----=
--<br>
&gt;&gt;=C2=A0 1 file changed, 21 insertions(+), 6 deletions(-)<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/grub-core/loader/i386/linux.c<br>
&gt;&gt; b/grub-core/loader/i386/linux.c<br>
&gt;&gt; index fddcc46..6ab8d3c 100644<br>
&gt;&gt; --- a/grub-core/loader/i386/linux.c<br>
&gt;&gt; +++ b/grub-core/loader/i386/linux.c<br>
&gt;&gt; @@ -35,6 +35,7 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/i18n.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/lib/cmdline.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/linux.h&gt;<br>
&gt;&gt; +#include &lt;grub/android_bootimg.h&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt;&gt;<br>
&gt;&gt; @@ -695,7 +696,13 @@ grub_cmd_linux (grub_command_t cmd<br>
&gt;&gt; __attribute__ ((unused)),<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 goto fail;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt; -=C2=A0 file =3D grub_file_open (argv[0]);<br>
&gt;&gt; +=C2=A0 char android_cmdline[BOOT_ARGS_SIZE];<br>
&gt;&gt; +=C2=A0 android_cmdline[0] =3D &#39;\0&#39;;<br>
&gt;&gt; +=C2=A0 if (grub_memcmp (argv[0], &quot;android_bootimg:&quot;, si=
zeof<br>
&gt;&gt; &quot;android_bootimg:&quot; - 1) =3D=3D 0)<br>
&gt;&gt; +=C2=A0 =C2=A0 grub_android_bootimg_load_kernel (argv[0] + sizeof<=
br>
&gt;&gt; &quot;android_bootimg:&quot; - 1,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;=
file, android_cmdline);<br>
&gt;&gt; +=C2=A0 else<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 file =3D grub_file_open (argv[0]);<br>
&gt; I hoped more for autodetection. This gets a bit hairy and proper<br>
&gt; separation is better. Sorry for confusion. I think it&#39;s simpler wi=
th<br>
&gt; commands like<br>
&gt; android_bootimg [--no-cmdline] [--no-initrd] IMAGE [EXTRA_ARGUMENTS]<b=
r>
&gt; by default it will load both IMAGE, with cmdline and initrd. With<br>
&gt; --no-initrd you can use initrd for custom initrd.<br>
<br>
Autodetection would be possible actually, I didn&#39;t think of that. If<br=
>
grub_file_open fails, we can try grub_android_bootimg_load_kernel on the<br=
>
same file. Would that be preferable or do we still want a separate<br>
command?<br>
<br>
&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 if (! file)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
&gt;&gt;<br>
&gt;&gt; @@ -1008,12 +1015,20 @@ grub_cmd_linux (grub_command_t cmd<br>
&gt;&gt; __attribute__ ((unused)),<br>
&gt;&gt;=C2=A0 =C2=A0 linux_cmdline =3D grub_zalloc (maximal_cmdline_size +=
 1);<br>
&gt;&gt;=C2=A0 =C2=A0 if (!linux_cmdline)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
&gt;&gt; -=C2=A0 grub_memcpy (linux_cmdline, LINUX_IMAGE, sizeof (LINUX_IMA=
GE));<br>
&gt;&gt; +=C2=A0 grub_size_t cmdline_offset =3D 0;<br>
&gt;&gt; +=C2=A0 if (android_cmdline[0])<br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 cmdline_offset =3D grub_strlen (android_cmdl=
ine) + 1;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 grub_memcpy (linux_cmdline, android_cmdline,=
 cmdline_offset -<br>
&gt;&gt; 1);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 linux_cmdline[cmdline_offset - 1] =3D &#39; =
&#39;;<br>
&gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt;&gt; +=C2=A0 grub_memcpy (linux_cmdline + cmdline_offset, LINUX_IMAGE, =
sizeof<br>
&gt;&gt; (LINUX_IMAGE));<br>
&gt;&gt; +=C2=A0 cmdline_offset +=3D sizeof LINUX_IMAGE - 1;<br>
&gt; LINUX_IMAGE must be at the beginning. don&#39;t forget brackets around=
<br>
&gt; sizeof.<br>
&gt;&gt;=C2=A0 =C2=A0 grub_create_loader_cmdline (argc, argv,<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 linux_cmdline<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 + sizeof (LINUX_IMAGE) - 1,<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 maximal_cmdline_size<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 - (sizeof (LINUX_IMAGE) - 1));<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 linux_cmdline<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + cmdline_offset,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 maximal_cmdline_size<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 - cmdline_offset);<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 len =3D prot_file_size;<br>
&gt;&gt;=C2=A0 =C2=A0 if (grub_file_read (file, prot_mode_mem, len) !=3D le=
n &amp;&amp;<br>
&gt;&gt; !grub_errno)<br>
&gt;&gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--047d7bf0c4bead8e2f052b979778--

