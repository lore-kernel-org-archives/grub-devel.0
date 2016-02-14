Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUwh1-0000nE-NF
	for mharc-grub-devel@gnu.org; Sun, 14 Feb 2016 08:26:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43738)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUwgy-0000mq-6Z
	for grub-devel@gnu.org; Sun, 14 Feb 2016 08:26:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUwgw-0003bj-2P
	for grub-devel@gnu.org; Sun, 14 Feb 2016 08:26:24 -0500
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:37219)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUwgv-0003be-MQ
	for grub-devel@gnu.org; Sun, 14 Feb 2016 08:26:21 -0500
Received: by mail-wm0-x233.google.com with SMTP id g62so76420613wme.0
	for <grub-devel@gnu.org>; Sun, 14 Feb 2016 05:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:content-type; bh=5o/lWViKG5F1EC8X90h5DWVhDQykGE8DpKP+XgOzDQo=;
	b=o/7XIUAlIHpr3RtrfMxKExVju2Kn3xecy0O50ORjq7WOcRklEGtICzWiUSith9p35E
	LAcl6dh+a4/P2EF6s8zGUAcY82nrTxffzRmyEquXu1Ws+vL4EXbHOOn8U3/VNfNQrOVD
	UJKUoaSyYswQBXPsIjgeJ2P2hd/Bd7JJ1Hf/Y0bgf5NqWbasTmSdqyJmQRYhaM70SYOC
	t7AqPl+oFWLg/jbD2ChpXMC5yUIJneaIhYRf2+ukgn2onnoZVZU2v8t9LFjcXl7XHeOB
	MV9n8wwqbX9XA1E7Su8nbxc5saSLLObtXS7NBOytjZ+q2hNSo3i6E5ity769psILYsAz
	8r+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:content-type;
	bh=5o/lWViKG5F1EC8X90h5DWVhDQykGE8DpKP+XgOzDQo=;
	b=BPqEBaujWgUa2Oi3XrpEgorPQ2Zp899zYs6kEdr8JQG8FB+tPbqPhTYXQAnchZFp70
	U9eLLQi+ptF1HEjMSIIQvuRPBvmohrI3dGwN5QM2RrgnN8yFcfZkBTr8ofOmS2kZaU9K
	SvAqbvJbNZ64eImvbivO55EyDUbQz6wKqNscbQxEJkvowDS3gQQCVc7mFCWKiuF/anVM
	IBUQsZw7Q36Ln2ylNAxmnrdr3GhIKSXbaTVJXs0KUnc6P2i05EVpJBtSPfk4HZ5oRbnW
	BEBsIVaNt4DEXrlyEoXn3h8fnayCMNeUMQxK/QCTytwMQ0Sldm/yjL6feDRLt+7gGy8z
	q/fQ==
X-Gm-Message-State: AG10YOS3fUxIEaAosJIodgaTRlcg0ujDLLxHJ8I8J8c5ZSIRkZ0TBxnVR0jslLIFr2jBqX2KSpvrMjsvJPs/VQ==
X-Received: by 10.28.227.134 with SMTP id a128mr8007451wmh.67.1455456380895;
	Sun, 14 Feb 2016 05:26:20 -0800 (PST)
MIME-Version: 1.0
References: <1454964459-28213-1-git-send-email-shea@shealevy.com>
	<1454964459-28213-3-git-send-email-shea@shealevy.com>
	<56BE1B60.5060900@gmail.com>
	<7384a36941a77cced1fde7e3d084280a@shealevy.com>
	<CAEaD8JM1y7soSVFw+Xz03Q=hoQGDf=3ghG7zw9L2CHzROHh_+Q@mail.gmail.com>
	<2b7ecf3a0dda2687029878e0e745bd73@shealevy.com>
	<56BE4BB7.6040203@gmail.com>
	<e312e41ddc851e948b66dcbeae9b9f40@shealevy.com>
In-Reply-To: <e312e41ddc851e948b66dcbeae9b9f40@shealevy.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 14 Feb 2016 13:26:11 +0000
Message-ID: <CAEaD8JOx+sn91V-fdE9vD_jRxtuS3byb3nbbrA=ctwdFsnaUCw@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] i386: Add support for loading from android bootimg
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114b1cd091c646052bbad85c
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::233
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
X-List-Received-Date: Sun, 14 Feb 2016 13:26:26 -0000

--001a114b1cd091c646052bbad85c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le dim. 14 f=C3=A9vr. 2016 14:21, Shea Levy <shea@shealevy.com> a =C3=A9cri=
t :

> This patch uses grub_file_open, but the android bootimg is a disk, not
> a file. You mentioned something about file_offset_open, but that also
> expects an input file, not a disk. Should I modify your patch with my
> code I wrote to create a grub_file_t from an android_bootimg disk
> device, or is there another approach?
>
We already have syntax (hd0,1)+<number of sectors> that we use for i.a.
chainloader perhaps we should extend it to have (hd0,1)+ meaning whole disk
as file? Or even allow the disk to be opened with GRUB_file_open? I'd like
a second opinion on this. Andrei, what do you think?

>
> On 2016-02-12 16:16, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> > On 12.02.2016 20:34, Shea Levy wrote:
> >> OK. Do you have any thoughts on how best to extract the "load the
> >> kernel
> >> and set the command line to a specific string" functionality out of
> >> the
> >> linux command, then?
> >>
> > At first I wanted to write a short skeleton patch to show what I
> > meant
> > but once skeleton is done, there is little actual code involved.
> > Please
> > try attached patch
> >> On 2016-02-12 14:22, Vladimir 'phcoder' Serbinenko wrote:
> >>> Separate command is better as it keeps interface tidy and
> >>> unpoluted,
> >>> decreasing maintenance cost. Correct me if I'm wrong but it should
> >>> be
> >>> clear from context of file is Android image or usual linux one?
> >>>
> >>> Le ven. 12 f=C3=A9vr. 2016 20:19, Shea Levy <shea@shealevy.com> a =C3=
=A9crit
> >>> :
> >>>
> >>>> On 2016-02-12 12:50, Vladimir '=CF=86-coder/phcoder' Serbinenko wrot=
e:
> >>>> > On 08.02.2016 21:47, Shea Levy wrote:
> >>>> >> ---
> >>>> >>  grub-core/loader/i386/linux.c | 27 +++++++++++++++++++++------
> >>>> >>  1 file changed, 21 insertions(+), 6 deletions(-)
> >>>> >>
> >>>> >> diff --git a/grub-core/loader/i386/linux.c
> >>>> >> b/grub-core/loader/i386/linux.c
> >>>> >> index fddcc46..6ab8d3c 100644
> >>>> >> --- a/grub-core/loader/i386/linux.c
> >>>> >> +++ b/grub-core/loader/i386/linux.c
> >>>> >> @@ -35,6 +35,7 @@
> >>>> >>  #include <grub/i18n.h>
> >>>> >>  #include <grub/lib/cmdline.h>
> >>>> >>  #include <grub/linux.h>
> >>>> >> +#include <grub/android_bootimg.h>
> >>>> >>
> >>>> >>  GRUB_MOD_LICENSE ("GPLv3+");
> >>>> >>
> >>>> >> @@ -695,7 +696,13 @@ grub_cmd_linux (grub_command_t cmd
> >>>> >> __attribute__ ((unused)),
> >>>> >>        goto fail;
> >>>> >>      }
> >>>> >>
> >>>> >> -  file =3D grub_file_open (argv[0]);
> >>>> >> +  char android_cmdline[BOOT_ARGS_SIZE];
> >>>> >> +  android_cmdline[0] =3D '';
> >>>> >> +  if (grub_memcmp (argv[0], "android_bootimg:", sizeof
> >>>> >> "android_bootimg:" - 1) =3D=3D 0)
> >>>> >> +    grub_android_bootimg_load_kernel (argv[0] + sizeof
> >>>> >> "android_bootimg:" - 1,
> >>>> >> +                                      &file, android_cmdline);
> >>>> >> +  else
> >>>> >> +      file =3D grub_file_open (argv[0]);
> >>>> > I hoped more for autodetection. This gets a bit hairy and proper
> >>>> > separation is better. Sorry for confusion. I think it's simpler
> >>>> with
> >>>> > commands like
> >>>> > android_bootimg [--no-cmdline] [--no-initrd] IMAGE
> >>>> [EXTRA_ARGUMENTS]
> >>>> > by default it will load both IMAGE, with cmdline and initrd.
> >>>> With
> >>>> > --no-initrd you can use initrd for custom initrd.
> >>>>
> >>>> Autodetection would be possible actually, I didn't think of that.
> >>>> If
> >>>> grub_file_open fails, we can try grub_android_bootimg_load_kernel
> >>>> on the
> >>>> same file. Would that be preferable or do we still want a separate
> >>>> command?
> >>>>
> >>>> >
> >>>> >>    if (! file)
> >>>> >>      goto fail;
> >>>> >>
> >>>> >> @@ -1008,12 +1015,20 @@ grub_cmd_linux (grub_command_t cmd
> >>>> >> __attribute__ ((unused)),
> >>>> >>    linux_cmdline =3D grub_zalloc (maximal_cmdline_size + 1);
> >>>> >>    if (!linux_cmdline)
> >>>> >>      goto fail;
> >>>> >> -  grub_memcpy (linux_cmdline, LINUX_IMAGE, sizeof
> >>>> (LINUX_IMAGE));
> >>>> >> +  grub_size_t cmdline_offset =3D 0;
> >>>> >> +  if (android_cmdline[0])
> >>>> >> +    {
> >>>> >> +      cmdline_offset =3D grub_strlen (android_cmdline) + 1;
> >>>> >> +      grub_memcpy (linux_cmdline, android_cmdline,
> >>>> cmdline_offset -
> >>>> >> 1);
> >>>> >> +      linux_cmdline[cmdline_offset - 1] =3D ' ';
> >>>> >> +    }
> >>>> >> +  grub_memcpy (linux_cmdline + cmdline_offset, LINUX_IMAGE,
> >>>> sizeof
> >>>> >> (LINUX_IMAGE));
> >>>> >> +  cmdline_offset +=3D sizeof LINUX_IMAGE - 1;
> >>>> > LINUX_IMAGE must be at the beginning. don't forget brackets
> >>>> around
> >>>> > sizeof.
> >>>> >>    grub_create_loader_cmdline (argc, argv,
> >>>> >> -                          linux_cmdline
> >>>> >> -                          + sizeof (LINUX_IMAGE) - 1,
> >>>> >> -                          maximal_cmdline_size
> >>>> >> -                          - (sizeof (LINUX_IMAGE) - 1));
> >>>> >> +                              linux_cmdline
> >>>> >> +                              + cmdline_offset,
> >>>> >> +                              maximal_cmdline_size
> >>>> >> +                              - cmdline_offset);
> >>>> >>
> >>>> >>    len =3D prot_file_size;
> >>>> >>    if (grub_file_read (file, prot_mode_mem, len) !=3D len &&
> >>>> >> !grub_errno)
> >>>> >>
> >>>> >
> >>>> >
> >>>> >
> >>>> > _______________________________________________
> >>>> > Grub-devel mailing list
> >>>> > Grub-devel@gnu.org
> >>>> > https://lists.gnu.org/mailman/listinfo/grub-devel [1]
> >>>>
> >>>> _______________________________________________
> >>>> Grub-devel mailing list
> >>>> Grub-devel@gnu.org
> >>>> https://lists.gnu.org/mailman/listinfo/grub-devel [1]
> >>>
> >>>
> >>> Links:
> >>> ------
> >>> [1] https://lists.gnu.org/mailman/listinfo/grub-devel
> >>>
> >>> _______________________________________________
> >>> Grub-devel mailing list
> >>> Grub-devel@gnu.org
> >>> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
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

--001a114b1cd091c646052bbad85c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0dim. 14 f=C3=A9=
vr. 2016 14:21,=C2=A0Shea Levy &lt;<a href=3D"mailto:shea@shealevy.com">she=
a@shealevy.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-le=
ft:1ex">This patch uses grub_file_open, but the android bootimg is a disk, =
not<br>
a file. You mentioned something about file_offset_open, but that also<br>
expects an input file, not a disk. Should I modify your patch with my<br>
code I wrote to create a grub_file_t from an android_bootimg disk<br>
device, or is there another approach?<br></blockquote></div><div>We already=
 have syntax (hd0,1)+&lt;number of sectors&gt; that we use for i.a. chainlo=
ader perhaps we should extend it to have (hd0,1)+ meaning whole disk as fil=
e? Or even allow the disk to be opened with GRUB_file_open? I&#39;d like a =
second opinion on this. Andrei, what do you think?</div><div class=3D"gmail=
_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex"><br>
On 2016-02-12 16:16, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko wro=
te:<br>
&gt; On 12.02.2016 20:34, Shea Levy wrote:<br>
&gt;&gt; OK. Do you have any thoughts on how best to extract the &quot;load=
 the<br>
&gt;&gt; kernel<br>
&gt;&gt; and set the command line to a specific string&quot; functionality =
out of<br>
&gt;&gt; the<br>
&gt;&gt; linux command, then?<br>
&gt;&gt;<br>
&gt; At first I wanted to write a short skeleton patch to show what I<br>
&gt; meant<br>
&gt; but once skeleton is done, there is little actual code involved.<br>
&gt; Please<br>
&gt; try attached patch<br>
&gt;&gt; On 2016-02-12 14:22, Vladimir &#39;phcoder&#39; Serbinenko wrote:<=
br>
&gt;&gt;&gt; Separate command is better as it keeps interface tidy and<br>
&gt;&gt;&gt; unpoluted,<br>
&gt;&gt;&gt; decreasing maintenance cost. Correct me if I&#39;m wrong but i=
t should<br>
&gt;&gt;&gt; be<br>
&gt;&gt;&gt; clear from context of file is Android image or usual linux one=
?<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Le ven. 12 f=C3=A9vr. 2016 20:19, Shea Levy &lt;<a href=3D"mai=
lto:shea@shealevy.com" target=3D"_blank">shea@shealevy.com</a>&gt; a =C3=A9=
crit<br>
&gt;&gt;&gt; :<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; On 2016-02-12 12:50, Vladimir &#39;=CF=86-coder/phcoder&#3=
9; Serbinenko wrote:<br>
&gt;&gt;&gt;&gt; &gt; On 08.02.2016 21:47, Shea Levy wrote:<br>
&gt;&gt;&gt;&gt; &gt;&gt; ---<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 grub-core/loader/i386/linux.c | 27 ++++++++=
+++++++++++++------<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 1 file changed, 21 insertions(+), 6 deletio=
ns(-)<br>
&gt;&gt;&gt;&gt; &gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt; diff --git a/grub-core/loader/i386/linux.c<br>
&gt;&gt;&gt;&gt; &gt;&gt; b/grub-core/loader/i386/linux.c<br>
&gt;&gt;&gt;&gt; &gt;&gt; index fddcc46..6ab8d3c 100644<br>
&gt;&gt;&gt;&gt; &gt;&gt; --- a/grub-core/loader/i386/linux.c<br>
&gt;&gt;&gt;&gt; &gt;&gt; +++ b/grub-core/loader/i386/linux.c<br>
&gt;&gt;&gt;&gt; &gt;&gt; @@ -35,6 +35,7 @@<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 #include &lt;grub/i18n.h&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 #include &lt;grub/lib/cmdline.h&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 #include &lt;grub/linux.h&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt; +#include &lt;grub/android_bootimg.h&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt;&gt;&gt;&gt; &gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt; @@ -695,7 +696,13 @@ grub_cmd_linux (grub_command=
_t cmd<br>
&gt;&gt;&gt;&gt; &gt;&gt; __attribute__ ((unused)),<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 goto fail;<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;&gt;&gt; &gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt; -=C2=A0 file =3D grub_file_open (argv[0]);<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 char android_cmdline[BOOT_ARGS_SIZE];<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 android_cmdline[0] =3D &#39;&#39;;<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 if (grub_memcmp (argv[0], &quot;android_b=
ootimg:&quot;, sizeof<br>
&gt;&gt;&gt;&gt; &gt;&gt; &quot;android_bootimg:&quot; - 1) =3D=3D 0)<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 grub_android_bootimg_load_kernel (=
argv[0] + sizeof<br>
&gt;&gt;&gt;&gt; &gt;&gt; &quot;android_bootimg:&quot; - 1,<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &amp;file, android_cmdline);<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 else<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 file =3D grub_file_open (ar=
gv[0]);<br>
&gt;&gt;&gt;&gt; &gt; I hoped more for autodetection. This gets a bit hairy=
 and proper<br>
&gt;&gt;&gt;&gt; &gt; separation is better. Sorry for confusion. I think it=
&#39;s simpler<br>
&gt;&gt;&gt;&gt; with<br>
&gt;&gt;&gt;&gt; &gt; commands like<br>
&gt;&gt;&gt;&gt; &gt; android_bootimg [--no-cmdline] [--no-initrd] IMAGE<br=
>
&gt;&gt;&gt;&gt; [EXTRA_ARGUMENTS]<br>
&gt;&gt;&gt;&gt; &gt; by default it will load both IMAGE, with cmdline and =
initrd.<br>
&gt;&gt;&gt;&gt; With<br>
&gt;&gt;&gt;&gt; &gt; --no-initrd you can use initrd for custom initrd.<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; Autodetection would be possible actually, I didn&#39;t thi=
nk of that.<br>
&gt;&gt;&gt;&gt; If<br>
&gt;&gt;&gt;&gt; grub_file_open fails, we can try grub_android_bootimg_load=
_kernel<br>
&gt;&gt;&gt;&gt; on the<br>
&gt;&gt;&gt;&gt; same file. Would that be preferable or do we still want a =
separate<br>
&gt;&gt;&gt;&gt; command?<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 if (! file)<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
&gt;&gt;&gt;&gt; &gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt; @@ -1008,12 +1015,20 @@ grub_cmd_linux (grub_comm=
and_t cmd<br>
&gt;&gt;&gt;&gt; &gt;&gt; __attribute__ ((unused)),<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 linux_cmdline =3D grub_zalloc (maxim=
al_cmdline_size + 1);<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 if (!linux_cmdline)<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
&gt;&gt;&gt;&gt; &gt;&gt; -=C2=A0 grub_memcpy (linux_cmdline, LINUX_IMAGE, =
sizeof<br>
&gt;&gt;&gt;&gt; (LINUX_IMAGE));<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 grub_size_t cmdline_offset =3D 0;<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 if (android_cmdline[0])<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 cmdline_offset =3D grub_str=
len (android_cmdline) + 1;<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 grub_memcpy (linux_cmdline,=
 android_cmdline,<br>
&gt;&gt;&gt;&gt; cmdline_offset -<br>
&gt;&gt;&gt;&gt; &gt;&gt; 1);<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 linux_cmdline[cmdline_offse=
t - 1] =3D &#39; &#39;;<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 grub_memcpy (linux_cmdline + cmdline_offs=
et, LINUX_IMAGE,<br>
&gt;&gt;&gt;&gt; sizeof<br>
&gt;&gt;&gt;&gt; &gt;&gt; (LINUX_IMAGE));<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 cmdline_offset +=3D sizeof LINUX_IMAGE - =
1;<br>
&gt;&gt;&gt;&gt; &gt; LINUX_IMAGE must be at the beginning. don&#39;t forge=
t brackets<br>
&gt;&gt;&gt;&gt; around<br>
&gt;&gt;&gt;&gt; &gt; sizeof.<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 grub_create_loader_cmdline (argc, ar=
gv,<br>
&gt;&gt;&gt;&gt; &gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 linux_cmdline<br>
&gt;&gt;&gt;&gt; &gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + sizeof (LINUX_IMAGE) - 1,<br>
&gt;&gt;&gt;&gt; &gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 maximal_cmdline_size<br>
&gt;&gt;&gt;&gt; &gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 - (sizeof (LINUX_IMAGE) - 1));<b=
r>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 linux_cmdline<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + cmdline_offset,<=
br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 maximal_cmdline_si=
ze<br>
&gt;&gt;&gt;&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 - cmdline_offset);=
<br>
&gt;&gt;&gt;&gt; &gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 len =3D prot_file_size;<br>
&gt;&gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 if (grub_file_read (file, prot_mode_=
mem, len) !=3D len &amp;&amp;<br>
&gt;&gt;&gt;&gt; &gt;&gt; !grub_errno)<br>
&gt;&gt;&gt;&gt; &gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt;&gt; &gt; _______________________________________________<br>
&gt;&gt;&gt;&gt; &gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blan=
k">Grub-devel@gnu.org</a><br>
&gt;&gt;&gt;&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/gru=
b-devel" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a> [1]<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; _______________________________________________<br>
&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Gr=
ub-devel@gnu.org</a><br>
&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-dev=
el" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/list=
info/grub-devel</a> [1]<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Links:<br>
&gt;&gt;&gt; ------<br>
&gt;&gt;&gt; [1] <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-dev=
el" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/list=
info/grub-devel</a><br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; _______________________________________________<br>
&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-d=
evel@gnu.org</a><br>
&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" =
rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo=
/grub-devel</a><br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel=
@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/gr=
ub-devel</a><br>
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

--001a114b1cd091c646052bbad85c--

