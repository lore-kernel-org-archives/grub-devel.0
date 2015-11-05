Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZuHLq-0004TW-U7
	for mharc-grub-devel@gnu.org; Thu, 05 Nov 2015 05:01:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41920)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZuHLk-0004Rl-Ee
	for grub-devel@gnu.org; Thu, 05 Nov 2015 05:01:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZuHLf-0006r5-5Z
	for grub-devel@gnu.org; Thu, 05 Nov 2015 05:00:56 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:36262)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZuHLe-0006qN-Lg
	for grub-devel@gnu.org; Thu, 05 Nov 2015 05:00:51 -0500
Received: by wmww144 with SMTP id w144so3026197wmw.1
	for <grub-devel@gnu.org>; Thu, 05 Nov 2015 02:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=QNSW7RqJSy7WwRJv1i5De+8uR4IkKLaiuRygWExIwGg=;
	b=X/pQlTeleHLy7B8RJpjYMP/sbkBlbG7Xk5pS0zpSUHobobphsSPJQMJMMGeOTfMOIP
	rGsDOLCNSxh7IhraFFuKYifdTW1RT1V51WfVJ0tus1ygcUR9IpHPl5vz8VtbLws7yn5c
	SnJ1tXt4+DPYhrn7j8WqAduSMULoXq1tzpcU0f+SKVXLS3XO2oR/grYb3knef0KSjI8/
	vSdMY44EIHabD76No9g2Fvx+SPW8JlCZTEOTJW+1sHT7S9HFK+EU9bLivyLSKC/ikU+T
	CgJ+bJN8thhUrXlVZhQoYALbDvty7qmwsSy8X/EiW8Roa+DF5avmrRwYkFXsp4rJDM1F
	S+oA==
MIME-Version: 1.0
X-Received: by 10.28.23.206 with SMTP id 197mr2605881wmx.88.1446717649941;
	Thu, 05 Nov 2015 02:00:49 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Thu, 5 Nov 2015 02:00:49 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Thu, 5 Nov 2015 02:00:49 -0800 (PST)
In-Reply-To: <CADyBb7thK3=wCXahFvdbLA4yYtpULOW8qC=3progzxUjRorvgg@mail.gmail.com>
References: <1446540959-11825-1-git-send-email-fu.wei@linaro.org>
	<CAEaD8JNT8g=UAo+mQ602Y=fRZkin1j0zKcD9DUa6tYFqZhJ9Nw@mail.gmail.com>
	<CADyBb7sdb-RyyJnaFc8fx4Rstsen2ZW9QEm1MPM7s-yow7A39Q@mail.gmail.com>
	<CAEaD8JPU81H+6qDaA4LxzWpb-upCdy7S3bdxrCnWi_U7GsCrBw@mail.gmail.com>
	<CADyBb7uF8ekopnOn4XyXUmTecisLhhXqzdeX+cKKNm-S9gXGzg@mail.gmail.com>
	<CADyBb7v6XpVjntuUg2cdpbbKJR_9RuAwvrRODaees-wFE8VEXw@mail.gmail.com>
	<CAEaD8JNagktmgdSF1JYmwM7OKPUoQpgSjaEePRvdRMnCuCS3Dw@mail.gmail.com>
	<CAEaD8JPLyTRjrJwDuW1s5RkCUf8PkOQwe----30RcxJ8hZcbqw@mail.gmail.com>
	<CADyBb7sJMH--hT=xifUvsRQ8U_8ipZ3N=y98Fh=Sw2hw7gj4BQ@mail.gmail.com>
	<CAEaD8JP8LmvJWk3GSyt7GUNSF0=h+Uj-L9TQ3UGmizSzmm7eNA@mail.gmail.com>
	<CADyBb7thK3=wCXahFvdbLA4yYtpULOW8qC=3progzxUjRorvgg@mail.gmail.com>
Date: Thu, 5 Nov 2015 11:00:49 +0100
Message-ID: <CAEaD8JPJVx8W0ZU5EMhLYB87T2Ywq32_kLzqt9CPYpVd9VehXA@mail.gmail.com>
Subject: Re: [PATCH] arm64: Fix the bug in fdt module
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Fu Wei <fu.wei@linaro.org>
Content-Type: multipart/alternative; boundary=001a1146e1249d7bbc0523c83335
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::235
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 05 Nov 2015 10:01:01 -0000

--001a1146e1249d7bbc0523c83335
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 5 nov. 2015 10:48 AM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit :
>
> Hi Vladimir
>
> On 5 November 2015 at 17:45, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> >
> > Le 5 nov. 2015 9:51 AM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit :
> >>
> >> Hi Vladimir
> >>
> >> Please correct me :-)
> >> Can I do this :
> >>
> >> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> >> index 2ef10d1..ea5831f 100644
> >> --- a/grub-core/Makefile.core.def
> >> +++ b/grub-core/Makefile.core.def
> >> @@ -1665,7 +1665,6 @@ module =3D {
> >>    ia64_efi =3D loader/ia64/efi/linux.c;
> >>    arm =3D loader/arm/linux.c;
> >>    arm64 =3D loader/arm64/linux.c;
> >> -  fdt =3D lib/fdt.c;
> >>    common =3D loader/linux.c;
> >>    common =3D lib/cmdline.c;
> >>    enable =3D noemu;
> >> @@ -1674,7 +1673,9 @@ module =3D {
> >>  module =3D {
> >>    name =3D fdt;
> >>    arm64 =3D loader/arm64/fdt.c;
> >> -  enable =3D arm64;
> >> +  arm =3D loader/arm/fdt.c;
> > Where does this file come from?
> >
>
> that is the file I am working on
>
> i just tried to let you know my thought.
>
> Is this way Ok for you? Please correct me if I misunderstand you
>
What is the reason to reshuffle fdt code for 32-bit arm? Does it merge any
code with arm64? Will this code be used by anything besides linux module?
>
> >
> >> +  common =3D lib/fdt.c;
> >> +  enable =3D fdt;
> >>  };
> >>
> >>  module =3D {
> >>
> >> On 4 November 2015 at 19:16, Vladimir 'phcoder' Serbinenko
> >> <phcoder@gmail.com> wrote:
> >> >
> >> > Le 4 nov. 2015 12:12 PM, "Vladimir 'phcoder' Serbinenko"
> >> > <phcoder@gmail.com>
> >> > a =C3=A9crit :
> >> >>
> >> >>
> >> >> Le 4 nov. 2015 12:09 PM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit =
:
> >> >> >
> >> >> >  Hi Vladimir,
> >> >> >
> >> >> > On 4 November 2015 at 19:06, Fu Wei <fu.wei@linaro.org> wrote:
> >> >> > > Hi Vladimir,
> >> >> > >
> >> >> > > On 4 November 2015 at 18:47, Vladimir 'phcoder' Serbinenko
> >> >> > > <phcoder@gmail.com> wrote:
> >> >> > >>
> >> >> > >> Le 4 nov. 2015 10:48 AM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9=
crit :
> >> >> > >>>
> >> >> > >>> Hi Vladimir,
> >> >> > >>>
> >> >> > >>> Great thanks for your help :-)
> >> >> > >>>
> >> >> > >>>
> >> >> > >>> On 4 November 2015 at 02:07, Vladimir 'phcoder' Serbinenko
> >> >> > >>> <phcoder@gmail.com> wrote:
> >> >> > >>> >
> >> >> > >>> > Le 3 nov. 2015 9:56 AM, <fu.wei@linaro.org> a =C3=A9crit :
> >> >> > >>> >>
> >> >> > >>> >> From: Fu Wei <fu.wei@linaro.org>
> >> >> > >>> >>
> >> >> > >>> >> This patch goes with commit:
> >> >> > >>> >> 4d0cb755387d6f109b901386ed4d3d475df239fe
> >> >> > >>> >>  arm64: Move FDT functions to separate module
> >> >> > >>> >>
> >> >> > >>> >> linux and xen_boot modules can't work without this patch.
> >> >> > >>> >>
> >> >> > >>> >> Signed-off-by: Fu Wei <fu.wei@linaro.org>
> >> >> > >>> >> ---
> >> >> > >>> >>  grub-core/Makefile.core.def  | 1 +
> >> >> > >>> >>  grub-core/loader/arm64/fdt.c | 5 +++++
> >> >> > >>> >>  2 files changed, 6 insertions(+)
> >> >> > >>> >>
> >> >> > >>> >> diff --git a/grub-core/Makefile.core.def
> >> >> > >>> >> b/grub-core/Makefile.core.def
> >> >> > >>> >> index 2ef10d1..3ea4e49 100644
> >> >> > >>> >> --- a/grub-core/Makefile.core.def
> >> >> > >>> >> +++ b/grub-core/Makefile.core.def
> >> >> > >>> >> @@ -1674,6 +1674,7 @@ module =3D {
> >> >> > >>> >>  module =3D {
> >> >> > >>> >>    name =3D fdt;
> >> >> > >>> >>    arm64 =3D loader/arm64/fdt.c;
> >> >> > >>> >> +  fdt =3D lib/fdt.c;
> >> >> > >>> >>    enable =3D arm64;
> >> >> > >>> >>  };
> >> >> > >>> >>
> >> >> > >>> > Please don't add same file to 2 different modules. Remove i=
t
> >> >> > >>> > from
> >> >> > >>> > Linux
> >> >> > >>> > module
> >> >> > >>>
> >> >> > >>> AFAIK, for now , only arm and arm64 are using lib/fdt.c
> >> >> > >>> So please allow me to separate all the fdt code from
> >> >> > >>> loader/arm/linux.c; just like arm64.
> >> >> > >>>
> >> >> > >> I don't think it's necessary at this point. Is xen_boot going
to
> >> >> > >> be
> >> >> > >> available for 32-bit arm as well?
> >> >> >
> >> >> > And I would like to help to sort out the code for your new fdt
module
> >> >> > , If you don't mind.
> >> >> >
> >> >> > But according to my tests, I think we need "fdt =3D lib/fdt.c;" i=
n
> >> >> > module. If we don't separate fdt code from arm, we also need "fdt
=3D
> >> >> > lib/fdt.c;" in linux module.
> >> >> >
> >> >> > Please correct me if I misunderstand something, thanks
> >> >> >
> >> >> We need arm =3D lib/fdt.c in linux if we don't restructure. There i=
s
no
> >> >> reason to include lib/fdt.c in 2 different modules on arm64. Fdt in
> >> >> first
> >> >> part just mean arm and arm64 in this context
> >> >>
> >> > As an alternative: enable fdt module on all fdt platforms (enable =
=3D
fdt)
> >> > and
> >> > put lib/fdt.c
> >> >
> >> >> > >>> This patch may become a patchset :-)
> >> >> > >>>
> >> >> > >>> >> diff --git a/grub-core/loader/arm64/fdt.c
> >> >> > >>> >> b/grub-core/loader/arm64/fdt.c
> >> >> > >>> >> index 5202c14..d160ca0 100644
> >> >> > >>> >> --- a/grub-core/loader/arm64/fdt.c
> >> >> > >>> >> +++ b/grub-core/loader/arm64/fdt.c
> >> >> > >>> >> @@ -25,6 +25,10 @@
> >> >> > >>> >>  #include <grub/file.h>
> >> >> > >>> >>  #include <grub/efi/efi.h>
> >> >> > >>> >>
> >> >> > >>> >> +GRUB_MOD_LICENSE ("GPLv3+");
> >> >> > >>> >> +
> >> >> > >>> >> +static grub_dl_t my_mod;
> >> >> > >>> >> +
> >> >> > >>> > What's the reason for my_mod?
> >> >> > >>>
> >> >> > >>> this is for grub_dl_unref and grub_dl_ref. but I forgot to
check
> >> >> > >>> this
> >> >> > >>> again for this, sorry,
> >> >> > >>> will add this later
> >> >> > >>>
> >> >> > >> Forget dl_ref and dl_unref. Linux module having a function
> >> >> > >> reference
> >> >> > >> is
> >> >> > >> already good enough
> >> >> > >>> >>  static void *loaded_fdt;
> >> >> > >>> >>  static void *fdt;
> >> >> > >>> >>
> >> >> > >>> >> @@ -177,6 +181,7 @@ GRUB_MOD_INIT (fdt)
> >> >> > >>> >>    cmd_devicetree =3D
> >> >> > >>> >>      grub_register_command ("devicetree",
grub_cmd_devicetree,
> >> >> > >>> >> 0,
> >> >> > >>> >>                            N_("Load DTB file."));
> >> >> > >>> >> +  my_mod =3D mod;
> >> >> > >>> >>  }
> >> >> > >>> >>
> >> >> > >>> >>  GRUB_MOD_FINI (fdt)
> >> >> > >>> >> --
> >> >> > >>> >> 2.4.3
> >> >> > >>> >>
> >> >> > >>>
> >> >> > >>>
> >> >> > >>>
> >> >> > >>> --
> >> >> > >>> Best regards,
> >> >> > >>>
> >> >> > >>> Fu Wei
> >> >> > >>> Software Engineer
> >> >> > >>> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> >> >> > >>> Ph: +86 21 61221326(direct)
> >> >> > >>> Ph: +86 186 2020 4684 (mobile)
> >> >> > >>> Room 1512, Regus One Corporate Avenue,Level 15,
> >> >> > >>> One Corporate Avenue,222 Hubin Road,Huangpu District,
> >> >> > >>> Shanghai,China 200021
> >> >> > >
> >> >> > >
> >> >> > >
> >> >> > > --
> >> >> > > Best regards,
> >> >> > >
> >> >> > > Fu Wei
> >> >> > > Software Engineer
> >> >> > > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> >> >> > > Ph: +86 21 61221326(direct)
> >> >> > > Ph: +86 186 2020 4684 (mobile)
> >> >> > > Room 1512, Regus One Corporate Avenue,Level 15,
> >> >> > > One Corporate Avenue,222 Hubin Road,Huangpu District,
> >> >> > > Shanghai,China 200021
> >> >> >
> >> >> >
> >> >> >
> >> >> > --
> >> >> > Best regards,
> >> >> >
> >> >> > Fu Wei
> >> >> > Software Engineer
> >> >> > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> >> >> > Ph: +86 21 61221326(direct)
> >> >> > Ph: +86 186 2020 4684 (mobile)
> >> >> > Room 1512, Regus One Corporate Avenue,Level 15,
> >> >> > One Corporate Avenue,222 Hubin Road,Huangpu District,
> >> >> > Shanghai,China 200021
> >>
> >>
> >>
> >> --
> >> Best regards,
> >>
> >> Fu Wei
> >> Software Engineer
> >> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> >> Ph: +86 21 61221326(direct)
> >> Ph: +86 186 2020 4684 (mobile)
> >> Room 1512, Regus One Corporate Avenue,Level 15,
> >> One Corporate Avenue,222 Hubin Road,Huangpu District,
> >> Shanghai,China 200021
>
>
>
> --
> Best regards,
>
> Fu Wei
> Software Engineer
> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> Ph: +86 21 61221326(direct)
> Ph: +86 186 2020 4684 (mobile)
> Room 1512, Regus One Corporate Avenue,Level 15,
> One Corporate Avenue,222 Hubin Road,Huangpu District,
> Shanghai,China 200021

--001a1146e1249d7bbc0523c83335
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A05 nov. 2015 10:48 AM, &quot;Fu Wei&quot; &lt;<a href=3D"mailto:fu.w=
ei@linaro.org">fu.wei@linaro.org</a>&gt; a =C3=A9crit=C2=A0:<br>
&gt;<br>
&gt; Hi Vladimir<br>
&gt;<br>
&gt; On 5 November 2015 at 17:45, Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wro=
te:<br>
&gt; &gt;<br>
&gt; &gt; Le 5 nov. 2015 9:51 AM, &quot;Fu Wei&quot; &lt;<a href=3D"mailto:=
fu.wei@linaro.org">fu.wei@linaro.org</a>&gt; a =C3=A9crit :<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Hi Vladimir<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Please correct me :-)<br>
&gt; &gt;&gt; Can I do this :<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile=
.core.def<br>
&gt; &gt;&gt; index 2ef10d1..ea5831f 100644<br>
&gt; &gt;&gt; --- a/grub-core/Makefile.core.def<br>
&gt; &gt;&gt; +++ b/grub-core/Makefile.core.def<br>
&gt; &gt;&gt; @@ -1665,7 +1665,6 @@ module =3D {<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 ia64_efi =3D loader/ia64/efi/linux.c;<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 arm =3D loader/arm/linux.c;<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 arm64 =3D loader/arm64/linux.c;<br>
&gt; &gt;&gt; -=C2=A0 fdt =3D lib/fdt.c;<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 common =3D loader/linux.c;<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 common =3D lib/cmdline.c;<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 enable =3D noemu;<br>
&gt; &gt;&gt; @@ -1674,7 +1673,9 @@ module =3D {<br>
&gt; &gt;&gt;=C2=A0 module =3D {<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 name =3D fdt;<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 arm64 =3D loader/arm64/fdt.c;<br>
&gt; &gt;&gt; -=C2=A0 enable =3D arm64;<br>
&gt; &gt;&gt; +=C2=A0 arm =3D loader/arm/fdt.c;<br>
&gt; &gt; Where does this file come from?<br>
&gt; &gt;<br>
&gt;<br>
&gt; that is the file I am working on<br>
&gt;<br>
&gt; i just tried to let you know my thought.<br>
&gt;<br>
&gt; Is this way Ok for you? Please correct me if I misunderstand you<br>
&gt;<br>
What is the reason to reshuffle fdt code for 32-bit arm? Does it merge any =
code with arm64? Will this code be used by anything besides linux module?<b=
r>
&gt;<br>
&gt; &gt;<br>
&gt; &gt;&gt; +=C2=A0 common =3D lib/fdt.c;<br>
&gt; &gt;&gt; +=C2=A0 enable =3D fdt;<br>
&gt; &gt;&gt;=C2=A0 };<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;=C2=A0 module =3D {<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; On 4 November 2015 at 19:16, Vladimir &#39;phcoder&#39; Serbi=
nenko<br>
&gt; &gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a=
>&gt; wrote:<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt; Le 4 nov. 2015 12:12 PM, &quot;Vladimir &#39;phcoder&#39=
; Serbinenko&quot;<br>
&gt; &gt;&gt; &gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.c=
om</a>&gt;<br>
&gt; &gt;&gt; &gt; a =C3=A9crit :<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; Le 4 nov. 2015 12:09 PM, &quot;Fu Wei&quot; &lt;<a h=
ref=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt; a =C3=A9crit :<b=
r>
&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;=C2=A0 Hi Vladimir,<br>
&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; On 4 November 2015 at 19:06, Fu Wei &lt;<a href=
=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt; wrote:<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt; Hi Vladimir,<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt; On 4 November 2015 at 18:47, Vladimir &#39=
;phcoder&#39; Serbinenko<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt; &lt;<a href=3D"mailto:phcoder@gmail.com">p=
hcoder@gmail.com</a>&gt; wrote:<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; Le 4 nov. 2015 10:48 AM, &quot;Fu Wei&=
quot; &lt;<a href=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt; a =
=C3=A9crit :<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Hi Vladimir,<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Great thanks for your help :-)<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; On 4 November 2015 at 02:07, Vladi=
mir &#39;phcoder&#39; Serbinenko<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmai=
l.com">phcoder@gmail.com</a>&gt; wrote:<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt; Le 3 nov. 2015 9:56 AM, &lt;<=
a href=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt; a =C3=A9crit =
:<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; From: Fu Wei &lt;<a href=
=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; This patch goes with comm=
it:<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; 4d0cb755387d6f109b901386e=
d4d3d475df239fe<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 arm64: Move FDT fun=
ctions to separate module<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; linux and xen_boot module=
s can&#39;t work without this patch.<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; Signed-off-by: Fu Wei &lt=
;<a href=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; ---<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 grub-core/Makefile.=
core.def=C2=A0 | 1 +<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 grub-core/loader/ar=
m64/fdt.c | 5 +++++<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 2 files changed, 6 =
insertions(+)<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; diff --git a/grub-core/Ma=
kefile.core.def<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; b/grub-core/Makefile.core=
.def<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; index 2ef10d1..3ea4e49 10=
0644<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; --- a/grub-core/Makefile.=
core.def<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +++ b/grub-core/Makefile.=
core.def<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; @@ -1674,6 +1674,7 @@ mod=
ule =3D {<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 module =3D {<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 name =3D fdt=
;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 arm64 =3D lo=
ader/arm64/fdt.c;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +=C2=A0 fdt =3D lib/fdt.c=
;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 enable =3D a=
rm64;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 };<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt; Please don&#39;t add same fil=
e to 2 different modules. Remove it<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt; from<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt; Linux<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt; module<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; AFAIK, for now , only arm and arm6=
4 are using lib/fdt.c<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; So please allow me to separate all=
 the fdt code from<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; loader/arm/linux.c; just like arm6=
4.<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; I don&#39;t think it&#39;s necessary a=
t this point. Is xen_boot going to<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; be<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; available for 32-bit arm as well?<br>
&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; And I would like to help to sort out the code f=
or your new fdt module<br>
&gt; &gt;&gt; &gt;&gt; &gt; , If you don&#39;t mind.<br>
&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; But according to my tests, I think we need &quo=
t;fdt =3D lib/fdt.c;&quot; in<br>
&gt; &gt;&gt; &gt;&gt; &gt; module. If we don&#39;t separate fdt code from =
arm, we also need &quot;fdt =3D<br>
&gt; &gt;&gt; &gt;&gt; &gt; lib/fdt.c;&quot; in linux module.<br>
&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; Please correct me if I misunderstand something,=
 thanks<br>
&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; We need arm =3D lib/fdt.c in linux if we don&#39;t r=
estructure. There is no<br>
&gt; &gt;&gt; &gt;&gt; reason to include lib/fdt.c in 2 different modules o=
n arm64. Fdt in<br>
&gt; &gt;&gt; &gt;&gt; first<br>
&gt; &gt;&gt; &gt;&gt; part just mean arm and arm64 in this context<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt; As an alternative: enable fdt module on all fdt platform=
s (enable =3D fdt)<br>
&gt; &gt;&gt; &gt; and<br>
&gt; &gt;&gt; &gt; put lib/fdt.c<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; This patch may become a patchset :=
-)<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; diff --git a/grub-core/lo=
ader/arm64/fdt.c<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; b/grub-core/loader/arm64/=
fdt.c<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; index 5202c14..d160ca0 10=
0644<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; --- a/grub-core/loader/ar=
m64/fdt.c<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +++ b/grub-core/loader/ar=
m64/fdt.c<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; @@ -25,6 +25,10 @@<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 #include &lt;grub/f=
ile.h&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 #include &lt;grub/e=
fi/efi.h&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +GRUB_MOD_LICENSE (&quot;=
GPLv3+&quot;);<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +static grub_dl_t my_mod;=
<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt; What&#39;s the reason for my_=
mod?<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; this is for grub_dl_unref and grub=
_dl_ref. but I forgot to check<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; this<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; again for this, sorry,<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; will add this later<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; Forget dl_ref and dl_unref. Linux modu=
le having a function<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; reference<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; is<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; already good enough<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 static void *loaded=
_fdt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 static void *fdt;<b=
r>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; @@ -177,6 +181,7 @@ GRUB_=
MOD_INIT (fdt)<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 cmd_devicetr=
ee =3D<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 grub_=
register_command (&quot;devicetree&quot;, grub_cmd_devicetree,<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; 0,<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N=
_(&quot;Load DTB file.&quot;));<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +=C2=A0 my_mod =3D mod;<b=
r>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 }<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 GRUB_MOD_FINI (fdt)=
<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; --<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; 2.4.3<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; --<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Best regards,<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Fu Wei<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Software Engineer<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Red Hat Software (Beijing) Co.,Ltd=
.Shanghai Branch<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Ph: +86 21 61221326(direct)<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Ph: +86 186 2020 4684 (mobile)<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Room 1512, Regus One Corporate Ave=
nue,Level 15,<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; One Corporate Avenue,222 Hubin Roa=
d,Huangpu District,<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Shanghai,China 200021<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt; --<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt; Best regards,<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt; Fu Wei<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt; Software Engineer<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt; Red Hat Software (Beijing) Co.,Ltd.Shangha=
i Branch<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt; Ph: +86 21 61221326(direct)<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt; Ph: +86 186 2020 4684 (mobile)<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt; Room 1512, Regus One Corporate Avenue,Leve=
l 15,<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt; One Corporate Avenue,222 Hubin Road,Huangp=
u District,<br>
&gt; &gt;&gt; &gt;&gt; &gt; &gt; Shanghai,China 200021<br>
&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; --<br>
&gt; &gt;&gt; &gt;&gt; &gt; Best regards,<br>
&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; Fu Wei<br>
&gt; &gt;&gt; &gt;&gt; &gt; Software Engineer<br>
&gt; &gt;&gt; &gt;&gt; &gt; Red Hat Software (Beijing) Co.,Ltd.Shanghai Bra=
nch<br>
&gt; &gt;&gt; &gt;&gt; &gt; Ph: +86 21 61221326(direct)<br>
&gt; &gt;&gt; &gt;&gt; &gt; Ph: +86 186 2020 4684 (mobile)<br>
&gt; &gt;&gt; &gt;&gt; &gt; Room 1512, Regus One Corporate Avenue,Level 15,=
<br>
&gt; &gt;&gt; &gt;&gt; &gt; One Corporate Avenue,222 Hubin Road,Huangpu Dis=
trict,<br>
&gt; &gt;&gt; &gt;&gt; &gt; Shanghai,China 200021<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; --<br>
&gt; &gt;&gt; Best regards,<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Fu Wei<br>
&gt; &gt;&gt; Software Engineer<br>
&gt; &gt;&gt; Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch<br>
&gt; &gt;&gt; Ph: +86 21 61221326(direct)<br>
&gt; &gt;&gt; Ph: +86 186 2020 4684 (mobile)<br>
&gt; &gt;&gt; Room 1512, Regus One Corporate Avenue,Level 15,<br>
&gt; &gt;&gt; One Corporate Avenue,222 Hubin Road,Huangpu District,<br>
&gt; &gt;&gt; Shanghai,China 200021<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; --<br>
&gt; Best regards,<br>
&gt;<br>
&gt; Fu Wei<br>
&gt; Software Engineer<br>
&gt; Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch<br>
&gt; Ph: +86 21 61221326(direct)<br>
&gt; Ph: +86 186 2020 4684 (mobile)<br>
&gt; Room 1512, Regus One Corporate Avenue,Level 15,<br>
&gt; One Corporate Avenue,222 Hubin Road,Huangpu District,<br>
&gt; Shanghai,China 200021<br>
</p>

--001a1146e1249d7bbc0523c83335--

