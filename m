Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZuLud-0002O8-Gz
	for mharc-grub-devel@gnu.org; Thu, 05 Nov 2015 09:53:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36019)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZuLuY-0002HY-VC
	for grub-devel@gnu.org; Thu, 05 Nov 2015 09:53:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZuLuV-000845-UC
	for grub-devel@gnu.org; Thu, 05 Nov 2015 09:53:10 -0500
Received: from mail-wm0-x230.google.com ([2a00:1450:400c:c09::230]:33732)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZuLuV-000841-H2
	for grub-devel@gnu.org; Thu, 05 Nov 2015 09:53:07 -0500
Received: by wmeg8 with SMTP id g8so16482760wme.0
	for <grub-devel@gnu.org>; Thu, 05 Nov 2015 06:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=i8ukAgbyBv7ozPN/em7UG7xnv9jlgIRdlDi0OHLTU5I=;
	b=jRQHyVcm19tYUuY4C/hZ21scIpG/M++gBqjrZaSWTOyYoE6wh58LD2naL+60mrrXNO
	XTKCsarppdkocJsY3ZTHq2MHFUYrkEqirRPLB+IVNlfDzg5SKzBRN0FC0PKshMad5aI5
	NlRUySAiYuuuKXHhyh7SceSNlcaz7KrV2HM+Ferr2zo3yCyDoG1luNCCSvSPHSUA5JRt
	6WjxkY7DA2j0ISXdwj3/nHiPGMxUDVQPhcFEX9C96cAouBJiD/AZT9L/IDl67sqJVoEO
	qzyj2ute2wuZOkhwW6Wh2N9GsUlwHKdEDC3kf3OGyD1utNTgdjLAwsFUd9hXu/cvM0uj
	Ieig==
MIME-Version: 1.0
X-Received: by 10.28.91.72 with SMTP id p69mr4341497wmb.49.1446735186909; Thu,
	05 Nov 2015 06:53:06 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Thu, 5 Nov 2015 06:53:06 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Thu, 5 Nov 2015 06:53:06 -0800 (PST)
In-Reply-To: <CADyBb7tz6416QE1AgqQAsTkSNp6KrYdoGJFs6jtVDgagT1yiXQ@mail.gmail.com>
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
	<CAEaD8JPJVx8W0ZU5EMhLYB87T2Ywq32_kLzqt9CPYpVd9VehXA@mail.gmail.com>
	<CADyBb7tz6416QE1AgqQAsTkSNp6KrYdoGJFs6jtVDgagT1yiXQ@mail.gmail.com>
Date: Thu, 5 Nov 2015 15:53:06 +0100
Message-ID: <CAEaD8JN8OAzmt9WPHt6mPVFOSwtOdS+kjaLkEz8GUWjS8=PXig@mail.gmail.com>
Subject: Re: [PATCH] arm64: Fix the bug in fdt module
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Fu Wei <fu.wei@linaro.org>
Content-Type: multipart/mixed; boundary=001a114435b0e662ee0523cc488d
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::230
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
X-List-Received-Date: Thu, 05 Nov 2015 14:53:13 -0000

--001a114435b0e662ee0523cc488d
Content-Type: multipart/alternative; boundary=001a114435b0e662e70523cc488b

--001a114435b0e662e70523cc488b
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 5 nov. 2015 2:39 PM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit :
>
> Hi Vladimir,
>
>
> On 5 November 2015 at 18:00, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> >
> > Le 5 nov. 2015 10:48 AM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit :
> >>
> >> Hi Vladimir
> >>
> >> On 5 November 2015 at 17:45, Vladimir 'phcoder' Serbinenko
> >> <phcoder@gmail.com> wrote:
> >> >
> >> > Le 5 nov. 2015 9:51 AM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit :
> >> >>
> >> >> Hi Vladimir
> >> >>
> >> >> Please correct me :-)
> >> >> Can I do this :
> >> >>
> >> >> diff --git a/grub-core/Makefile.core.def
b/grub-core/Makefile.core.def
> >> >> index 2ef10d1..ea5831f 100644
> >> >> --- a/grub-core/Makefile.core.def
> >> >> +++ b/grub-core/Makefile.core.def
> >> >> @@ -1665,7 +1665,6 @@ module =3D {
> >> >>    ia64_efi =3D loader/ia64/efi/linux.c;
> >> >>    arm =3D loader/arm/linux.c;
> >> >>    arm64 =3D loader/arm64/linux.c;
> >> >> -  fdt =3D lib/fdt.c;
> >> >>    common =3D loader/linux.c;
> >> >>    common =3D lib/cmdline.c;
> >> >>    enable =3D noemu;
> >> >> @@ -1674,7 +1673,9 @@ module =3D {
> >> >>  module =3D {
> >> >>    name =3D fdt;
> >> >>    arm64 =3D loader/arm64/fdt.c;
> >> >> -  enable =3D arm64;
> >> >> +  arm =3D loader/arm/fdt.c;
> >> > Where does this file come from?
> >> >
> >>
> >> that is the file I am working on
> >>
> >> i just tried to let you know my thought.
> >>
> >> Is this way Ok for you? Please correct me if I misunderstand you
> >>
> > What is the reason to reshuffle fdt code for 32-bit arm?
>
> reason:
> we can delete fdt =3D lib/fdt.c; in linux module,
> make this only in fdt module.
>
You don't need to actually shuffle any code. Just see the attached patch
>
> > Does it merge any code with arm64?
>
> No, because arm64 uses uefi runtime service, but arm doesn't
>
> > Will this code be used by anything besides linux module?
>
> For arm64, as you know, yes, by xen_boot,
> but for arm, NO
>
> So maybe we can do this:
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 3ea4e49..db36a68 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1664,8 +1664,8 @@ module =3D {
>    sparc64_ieee1275 =3D loader/sparc64/ieee1275/linux.c;
>    ia64_efi =3D loader/ia64/efi/linux.c;
>    arm =3D loader/arm/linux.c;
> +  arm =3D lib/fdt.c;
>    arm64 =3D loader/arm64/linux.c;
> -  fdt =3D lib/fdt.c;
>    common =3D loader/linux.c;
>    common =3D lib/cmdline.c;
>    enable =3D noemu;
> @@ -1674,7 +1674,7 @@ module =3D {
>  module =3D {
>    name =3D fdt;
>    arm64 =3D loader/arm64/fdt.c;
> -  fdt =3D lib/fdt.c;
> +  common =3D lib/fdt.c;
>    enable =3D arm64;
>  };
>
>
> >
> >>
> >> >
> >> >> +  common =3D lib/fdt.c;
> >> >> +  enable =3D fdt;
> >> >>  };
> >> >>
> >> >>  module =3D {
> >> >>
> >> >> On 4 November 2015 at 19:16, Vladimir 'phcoder' Serbinenko
> >> >> <phcoder@gmail.com> wrote:
> >> >> >
> >> >> > Le 4 nov. 2015 12:12 PM, "Vladimir 'phcoder' Serbinenko"
> >> >> > <phcoder@gmail.com>
> >> >> > a =C3=A9crit :
> >> >> >>
> >> >> >>
> >> >> >> Le 4 nov. 2015 12:09 PM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9cr=
it :
> >> >> >> >
> >> >> >> >  Hi Vladimir,
> >> >> >> >
> >> >> >> > On 4 November 2015 at 19:06, Fu Wei <fu.wei@linaro.org> wrote:
> >> >> >> > > Hi Vladimir,
> >> >> >> > >
> >> >> >> > > On 4 November 2015 at 18:47, Vladimir 'phcoder' Serbinenko
> >> >> >> > > <phcoder@gmail.com> wrote:
> >> >> >> > >>
> >> >> >> > >> Le 4 nov. 2015 10:48 AM, "Fu Wei" <fu.wei@linaro.org> a
=C3=A9crit :
> >> >> >> > >>>
> >> >> >> > >>> Hi Vladimir,
> >> >> >> > >>>
> >> >> >> > >>> Great thanks for your help :-)
> >> >> >> > >>>
> >> >> >> > >>>
> >> >> >> > >>> On 4 November 2015 at 02:07, Vladimir 'phcoder' Serbinenko
> >> >> >> > >>> <phcoder@gmail.com> wrote:
> >> >> >> > >>> >
> >> >> >> > >>> > Le 3 nov. 2015 9:56 AM, <fu.wei@linaro.org> a =C3=A9crit=
 :
> >> >> >> > >>> >>
> >> >> >> > >>> >> From: Fu Wei <fu.wei@linaro.org>
> >> >> >> > >>> >>
> >> >> >> > >>> >> This patch goes with commit:
> >> >> >> > >>> >> 4d0cb755387d6f109b901386ed4d3d475df239fe
> >> >> >> > >>> >>  arm64: Move FDT functions to separate module
> >> >> >> > >>> >>
> >> >> >> > >>> >> linux and xen_boot modules can't work without this
patch.
> >> >> >> > >>> >>
> >> >> >> > >>> >> Signed-off-by: Fu Wei <fu.wei@linaro.org>
> >> >> >> > >>> >> ---
> >> >> >> > >>> >>  grub-core/Makefile.core.def  | 1 +
> >> >> >> > >>> >>  grub-core/loader/arm64/fdt.c | 5 +++++
> >> >> >> > >>> >>  2 files changed, 6 insertions(+)
> >> >> >> > >>> >>
> >> >> >> > >>> >> diff --git a/grub-core/Makefile.core.def
> >> >> >> > >>> >> b/grub-core/Makefile.core.def
> >> >> >> > >>> >> index 2ef10d1..3ea4e49 100644
> >> >> >> > >>> >> --- a/grub-core/Makefile.core.def
> >> >> >> > >>> >> +++ b/grub-core/Makefile.core.def
> >> >> >> > >>> >> @@ -1674,6 +1674,7 @@ module =3D {
> >> >> >> > >>> >>  module =3D {
> >> >> >> > >>> >>    name =3D fdt;
> >> >> >> > >>> >>    arm64 =3D loader/arm64/fdt.c;
> >> >> >> > >>> >> +  fdt =3D lib/fdt.c;
> >> >> >> > >>> >>    enable =3D arm64;
> >> >> >> > >>> >>  };
> >> >> >> > >>> >>
> >> >> >> > >>> > Please don't add same file to 2 different modules.
Remove it
> >> >> >> > >>> > from
> >> >> >> > >>> > Linux
> >> >> >> > >>> > module
> >> >> >> > >>>
> >> >> >> > >>> AFAIK, for now , only arm and arm64 are using lib/fdt.c
> >> >> >> > >>> So please allow me to separate all the fdt code from
> >> >> >> > >>> loader/arm/linux.c; just like arm64.
> >> >> >> > >>>
> >> >> >> > >> I don't think it's necessary at this point. Is xen_boot
going
> >> >> >> > >> to
> >> >> >> > >> be
> >> >> >> > >> available for 32-bit arm as well?
> >> >> >> >
> >> >> >> > And I would like to help to sort out the code for your new fdt
> >> >> >> > module
> >> >> >> > , If you don't mind.
> >> >> >> >
> >> >> >> > But according to my tests, I think we need "fdt =3D lib/fdt.c;=
"
in
> >> >> >> > module. If we don't separate fdt code from arm, we also need
"fdt
> >> >> >> > =3D
> >> >> >> > lib/fdt.c;" in linux module.
> >> >> >> >
> >> >> >> > Please correct me if I misunderstand something, thanks
> >> >> >> >
> >> >> >> We need arm =3D lib/fdt.c in linux if we don't restructure. Ther=
e
is
> >> >> >> no
> >> >> >> reason to include lib/fdt.c in 2 different modules on arm64. Fdt
in
> >> >> >> first
> >> >> >> part just mean arm and arm64 in this context
> >> >> >>
> >> >> > As an alternative: enable fdt module on all fdt platforms (enable
=3D
> >> >> > fdt)
> >> >> > and
> >> >> > put lib/fdt.c
> >> >> >
> >> >> >> > >>> This patch may become a patchset :-)
> >> >> >> > >>>
> >> >> >> > >>> >> diff --git a/grub-core/loader/arm64/fdt.c
> >> >> >> > >>> >> b/grub-core/loader/arm64/fdt.c
> >> >> >> > >>> >> index 5202c14..d160ca0 100644
> >> >> >> > >>> >> --- a/grub-core/loader/arm64/fdt.c
> >> >> >> > >>> >> +++ b/grub-core/loader/arm64/fdt.c
> >> >> >> > >>> >> @@ -25,6 +25,10 @@
> >> >> >> > >>> >>  #include <grub/file.h>
> >> >> >> > >>> >>  #include <grub/efi/efi.h>
> >> >> >> > >>> >>
> >> >> >> > >>> >> +GRUB_MOD_LICENSE ("GPLv3+");
> >> >> >> > >>> >> +
> >> >> >> > >>> >> +static grub_dl_t my_mod;
> >> >> >> > >>> >> +
> >> >> >> > >>> > What's the reason for my_mod?
> >> >> >> > >>>
> >> >> >> > >>> this is for grub_dl_unref and grub_dl_ref. but I forgot to
> >> >> >> > >>> check
> >> >> >> > >>> this
> >> >> >> > >>> again for this, sorry,
> >> >> >> > >>> will add this later
> >> >> >> > >>>
> >> >> >> > >> Forget dl_ref and dl_unref. Linux module having a function
> >> >> >> > >> reference
> >> >> >> > >> is
> >> >> >> > >> already good enough
> >> >> >> > >>> >>  static void *loaded_fdt;
> >> >> >> > >>> >>  static void *fdt;
> >> >> >> > >>> >>
> >> >> >> > >>> >> @@ -177,6 +181,7 @@ GRUB_MOD_INIT (fdt)
> >> >> >> > >>> >>    cmd_devicetree =3D
> >> >> >> > >>> >>      grub_register_command ("devicetree",
> >> >> >> > >>> >> grub_cmd_devicetree,
> >> >> >> > >>> >> 0,
> >> >> >> > >>> >>                            N_("Load DTB file."));
> >> >> >> > >>> >> +  my_mod =3D mod;
> >> >> >> > >>> >>  }
> >> >> >> > >>> >>
> >> >> >> > >>> >>  GRUB_MOD_FINI (fdt)
> >> >> >> > >>> >> --
> >> >> >> > >>> >> 2.4.3
> >> >> >> > >>> >>
> >> >> >> > >>>
> >> >> >> > >>>
> >> >> >> > >>>
> >> >> >> > >>> --
> >> >> >> > >>> Best regards,
> >> >> >> > >>>
> >> >> >> > >>> Fu Wei
> >> >> >> > >>> Software Engineer
> >> >> >> > >>> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> >> >> >> > >>> Ph: +86 21 61221326(direct)
> >> >> >> > >>> Ph: +86 186 2020 4684 (mobile)
> >> >> >> > >>> Room 1512, Regus One Corporate Avenue,Level 15,
> >> >> >> > >>> One Corporate Avenue,222 Hubin Road,Huangpu District,
> >> >> >> > >>> Shanghai,China 200021
> >> >> >> > >
> >> >> >> > >
> >> >> >> > >
> >> >> >> > > --
> >> >> >> > > Best regards,
> >> >> >> > >
> >> >> >> > > Fu Wei
> >> >> >> > > Software Engineer
> >> >> >> > > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> >> >> >> > > Ph: +86 21 61221326(direct)
> >> >> >> > > Ph: +86 186 2020 4684 (mobile)
> >> >> >> > > Room 1512, Regus One Corporate Avenue,Level 15,
> >> >> >> > > One Corporate Avenue,222 Hubin Road,Huangpu District,
> >> >> >> > > Shanghai,China 200021
> >> >> >> >
> >> >> >> >
> >> >> >> >
> >> >> >> > --
> >> >> >> > Best regards,
> >> >> >> >
> >> >> >> > Fu Wei
> >> >> >> > Software Engineer
> >> >> >> > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> >> >> >> > Ph: +86 21 61221326(direct)
> >> >> >> > Ph: +86 186 2020 4684 (mobile)
> >> >> >> > Room 1512, Regus One Corporate Avenue,Level 15,
> >> >> >> > One Corporate Avenue,222 Hubin Road,Huangpu District,
> >> >> >> > Shanghai,China 200021
> >> >>
> >> >>
> >> >>
> >> >> --
> >> >> Best regards,
> >> >>
> >> >> Fu Wei
> >> >> Software Engineer
> >> >> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> >> >> Ph: +86 21 61221326(direct)
> >> >> Ph: +86 186 2020 4684 (mobile)
> >> >> Room 1512, Regus One Corporate Avenue,Level 15,
> >> >> One Corporate Avenue,222 Hubin Road,Huangpu District,
> >> >> Shanghai,China 200021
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

--001a114435b0e662e70523cc488b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A05 nov. 2015 2:39 PM, &quot;Fu Wei&quot; &lt;<a href=3D"mailto:fu.we=
i@linaro.org">fu.wei@linaro.org</a>&gt; a =C3=A9crit=C2=A0:<br>
&gt;<br>
&gt; Hi Vladimir,<br>
&gt;<br>
&gt;<br>
&gt; On 5 November 2015 at 18:00, Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wro=
te:<br>
&gt; &gt;<br>
&gt; &gt; Le 5 nov. 2015 10:48 AM, &quot;Fu Wei&quot; &lt;<a href=3D"mailto=
:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt; a =C3=A9crit :<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Hi Vladimir<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; On 5 November 2015 at 17:45, Vladimir &#39;phcoder&#39; Serbi=
nenko<br>
&gt; &gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a=
>&gt; wrote:<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt; Le 5 nov. 2015 9:51 AM, &quot;Fu Wei&quot; &lt;<a href=
=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt; a =C3=A9crit :<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; Hi Vladimir<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; Please correct me :-)<br>
&gt; &gt;&gt; &gt;&gt; Can I do this :<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; diff --git a/grub-core/Makefile.core.def b/grub-core=
/Makefile.core.def<br>
&gt; &gt;&gt; &gt;&gt; index 2ef10d1..ea5831f 100644<br>
&gt; &gt;&gt; &gt;&gt; --- a/grub-core/Makefile.core.def<br>
&gt; &gt;&gt; &gt;&gt; +++ b/grub-core/Makefile.core.def<br>
&gt; &gt;&gt; &gt;&gt; @@ -1665,7 +1665,6 @@ module =3D {<br>
&gt; &gt;&gt; &gt;&gt;=C2=A0 =C2=A0 ia64_efi =3D loader/ia64/efi/linux.c;<b=
r>
&gt; &gt;&gt; &gt;&gt;=C2=A0 =C2=A0 arm =3D loader/arm/linux.c;<br>
&gt; &gt;&gt; &gt;&gt;=C2=A0 =C2=A0 arm64 =3D loader/arm64/linux.c;<br>
&gt; &gt;&gt; &gt;&gt; -=C2=A0 fdt =3D lib/fdt.c;<br>
&gt; &gt;&gt; &gt;&gt;=C2=A0 =C2=A0 common =3D loader/linux.c;<br>
&gt; &gt;&gt; &gt;&gt;=C2=A0 =C2=A0 common =3D lib/cmdline.c;<br>
&gt; &gt;&gt; &gt;&gt;=C2=A0 =C2=A0 enable =3D noemu;<br>
&gt; &gt;&gt; &gt;&gt; @@ -1674,7 +1673,9 @@ module =3D {<br>
&gt; &gt;&gt; &gt;&gt;=C2=A0 module =3D {<br>
&gt; &gt;&gt; &gt;&gt;=C2=A0 =C2=A0 name =3D fdt;<br>
&gt; &gt;&gt; &gt;&gt;=C2=A0 =C2=A0 arm64 =3D loader/arm64/fdt.c;<br>
&gt; &gt;&gt; &gt;&gt; -=C2=A0 enable =3D arm64;<br>
&gt; &gt;&gt; &gt;&gt; +=C2=A0 arm =3D loader/arm/fdt.c;<br>
&gt; &gt;&gt; &gt; Where does this file come from?<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; that is the file I am working on<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; i just tried to let you know my thought.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Is this way Ok for you? Please correct me if I misunderstand =
you<br>
&gt; &gt;&gt;<br>
&gt; &gt; What is the reason to reshuffle fdt code for 32-bit arm?<br>
&gt;<br>
&gt; reason:<br>
&gt; we can delete fdt =3D lib/fdt.c; in linux module,<br>
&gt; make this only in fdt module.<br>
&gt;<br>
You don&#39;t need to actually shuffle any code. Just see the attached patc=
h<br>
&gt;<br>
&gt; &gt; Does it merge any code with arm64?<br>
&gt;<br>
&gt; No, because arm64 uses uefi runtime service, but arm doesn&#39;t<br>
&gt;<br>
&gt; &gt; Will this code be used by anything besides linux module?<br>
&gt;<br>
&gt; For arm64, as you know, yes, by xen_boot,<br>
&gt; but for arm, NO<br>
&gt;<br>
&gt; So maybe we can do this:<br>
&gt;<br>
&gt; diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def=
<br>
&gt; index 3ea4e49..db36a68 100644<br>
&gt; --- a/grub-core/Makefile.core.def<br>
&gt; +++ b/grub-core/Makefile.core.def<br>
&gt; @@ -1664,8 +1664,8 @@ module =3D {<br>
&gt; =C2=A0 =C2=A0sparc64_ieee1275 =3D loader/sparc64/ieee1275/linux.c;<br>
&gt; =C2=A0 =C2=A0ia64_efi =3D loader/ia64/efi/linux.c;<br>
&gt; =C2=A0 =C2=A0arm =3D loader/arm/linux.c;<br>
&gt; +=C2=A0 arm =3D lib/fdt.c;<br>
&gt; =C2=A0 =C2=A0arm64 =3D loader/arm64/linux.c;<br>
&gt; -=C2=A0 fdt =3D lib/fdt.c;<br>
&gt; =C2=A0 =C2=A0common =3D loader/linux.c;<br>
&gt; =C2=A0 =C2=A0common =3D lib/cmdline.c;<br>
&gt; =C2=A0 =C2=A0enable =3D noemu;<br>
&gt; @@ -1674,7 +1674,7 @@ module =3D {<br>
&gt; =C2=A0module =3D {<br>
&gt; =C2=A0 =C2=A0name =3D fdt;<br>
&gt; =C2=A0 =C2=A0arm64 =3D loader/arm64/fdt.c;<br>
&gt; -=C2=A0 fdt =3D lib/fdt.c;<br>
&gt; +=C2=A0 common =3D lib/fdt.c;<br>
&gt; =C2=A0 =C2=A0enable =3D arm64;<br>
&gt; =C2=A0};<br>
&gt;<br>
&gt;<br>
&gt; &gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; +=C2=A0 common =3D lib/fdt.c;<br>
&gt; &gt;&gt; &gt;&gt; +=C2=A0 enable =3D fdt;<br>
&gt; &gt;&gt; &gt;&gt;=C2=A0 };<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt;=C2=A0 module =3D {<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; On 4 November 2015 at 19:16, Vladimir &#39;phcoder&#=
39; Serbinenko<br>
&gt; &gt;&gt; &gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gma=
il.com</a>&gt; wrote:<br>
&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; Le 4 nov. 2015 12:12 PM, &quot;Vladimir &#39;ph=
coder&#39; Serbinenko&quot;<br>
&gt; &gt;&gt; &gt;&gt; &gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcode=
r@gmail.com</a>&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; a =C3=A9crit :<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; Le 4 nov. 2015 12:09 PM, &quot;Fu Wei&quot;=
 &lt;<a href=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt; a =C3=
=A9crit :<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt;=C2=A0 Hi Vladimir,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; On 4 November 2015 at 19:06, Fu Wei &l=
t;<a href=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt; wrote:<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt; Hi Vladimir,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt; On 4 November 2015 at 18:47, Vlad=
imir &#39;phcoder&#39; Serbinenko<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt; &lt;<a href=3D"mailto:phcoder@gma=
il.com">phcoder@gmail.com</a>&gt; wrote:<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; Le 4 nov. 2015 10:48 AM, &quo=
t;Fu Wei&quot; &lt;<a href=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</=
a>&gt; a =C3=A9crit :<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Hi Vladimir,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Great thanks for your hel=
p :-)<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; On 4 November 2015 at 02:=
07, Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &lt;<a href=3D"mailto:phc=
oder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt; Le 3 nov. 2015 9:56 =
AM, &lt;<a href=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt; a =
=C3=A9crit :<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; From: Fu Wei &lt=
;<a href=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; This patch goes =
with commit:<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; 4d0cb755387d6f10=
9b901386ed4d3d475df239fe<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 arm64: Mov=
e FDT functions to separate module<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; linux and xen_bo=
ot modules can&#39;t work without this patch.<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; Signed-off-by: F=
u Wei &lt;<a href=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt;<br=
>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; ---<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 grub-core/=
Makefile.core.def=C2=A0 | 1 +<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 grub-core/=
loader/arm64/fdt.c | 5 +++++<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 2 files ch=
anged, 6 insertions(+)<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; diff --git a/gru=
b-core/Makefile.core.def<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; b/grub-core/Make=
file.core.def<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; index 2ef10d1..3=
ea4e49 100644<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; --- a/grub-core/=
Makefile.core.def<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +++ b/grub-core/=
Makefile.core.def<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; @@ -1674,6 +1674=
,7 @@ module =3D {<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 module =3D=
 {<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 nam=
e =3D fdt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 arm=
64 =3D loader/arm64/fdt.c;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +=C2=A0 fdt =3D =
lib/fdt.c;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 ena=
ble =3D arm64;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 };<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt; Please don&#39;t add=
 same file to 2 different modules. Remove it<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt; from<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt; Linux<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt; module<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; AFAIK, for now , only arm=
 and arm64 are using lib/fdt.c<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; So please allow me to sep=
arate all the fdt code from<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; loader/arm/linux.c; just =
like arm64.<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; I don&#39;t think it&#39;s ne=
cessary at this point. Is xen_boot going<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; to<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; be<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; available for 32-bit arm as w=
ell?<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; And I would like to help to sort out t=
he code for your new fdt<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; module<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; , If you don&#39;t mind.<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; But according to my tests, I think we =
need &quot;fdt =3D lib/fdt.c;&quot; in<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; module. If we don&#39;t separate fdt c=
ode from arm, we also need &quot;fdt<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; =3D<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; lib/fdt.c;&quot; in linux module.<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; Please correct me if I misunderstand s=
omething, thanks<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; We need arm =3D lib/fdt.c in linux if we do=
n&#39;t restructure. There is<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; no<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; reason to include lib/fdt.c in 2 different =
modules on arm64. Fdt in<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; first<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; part just mean arm and arm64 in this contex=
t<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt; As an alternative: enable fdt module on all fdt=
 platforms (enable =3D<br>
&gt; &gt;&gt; &gt;&gt; &gt; fdt)<br>
&gt; &gt;&gt; &gt;&gt; &gt; and<br>
&gt; &gt;&gt; &gt;&gt; &gt; put lib/fdt.c<br>
&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; This patch may become a p=
atchset :-)<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; diff --git a/gru=
b-core/loader/arm64/fdt.c<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; b/grub-core/load=
er/arm64/fdt.c<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; index 5202c14..d=
160ca0 100644<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; --- a/grub-core/=
loader/arm64/fdt.c<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +++ b/grub-core/=
loader/arm64/fdt.c<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; @@ -25,6 +25,10 =
@@<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 #include &=
lt;grub/file.h&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 #include &=
lt;grub/efi/efi.h&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +GRUB_MOD_LICENS=
E (&quot;GPLv3+&quot;);<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +static grub_dl_=
t my_mod;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt; What&#39;s the reaso=
n for my_mod?<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; this is for grub_dl_unref=
 and grub_dl_ref. but I forgot to<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; check<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; this<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; again for this, sorry,<br=
>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; will add this later<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; Forget dl_ref and dl_unref. L=
inux module having a function<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; reference<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; is<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt; already good enough<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 static voi=
d *loaded_fdt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 static voi=
d *fdt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; @@ -177,6 +181,7=
 @@ GRUB_MOD_INIT (fdt)<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 cmd=
_devicetree =3D<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=
=A0 grub_register_command (&quot;devicetree&quot;,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; grub_cmd_devicet=
ree,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; 0,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 N_(&quot;Load DTB file.&quot;));<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; +=C2=A0 my_mod =
=3D mod;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 }<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 GRUB_MOD_F=
INI (fdt)<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; --<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt; 2.4.3<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; --<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Best regards,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Fu Wei<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Software Engineer<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Red Hat Software (Beijing=
) Co.,Ltd.Shanghai Branch<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Ph: +86 21 61221326(direc=
t)<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Ph: +86 186 2020 4684 (mo=
bile)<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Room 1512, Regus One Corp=
orate Avenue,Level 15,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; One Corporate Avenue,222 =
Hubin Road,Huangpu District,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;&gt;&gt; Shanghai,China 200021<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt; --<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt; Best regards,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt; Fu Wei<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt; Software Engineer<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt; Red Hat Software (Beijing) Co.,Lt=
d.Shanghai Branch<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt; Ph: +86 21 61221326(direct)<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt; Ph: +86 186 2020 4684 (mobile)<br=
>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt; Room 1512, Regus One Corporate Av=
enue,Level 15,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt; One Corporate Avenue,222 Hubin Ro=
ad,Huangpu District,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; &gt; Shanghai,China 200021<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; --<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; Best regards,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; Fu Wei<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; Software Engineer<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; Red Hat Software (Beijing) Co.,Ltd.Sha=
nghai Branch<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; Ph: +86 21 61221326(direct)<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; Ph: +86 186 2020 4684 (mobile)<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; Room 1512, Regus One Corporate Avenue,=
Level 15,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; One Corporate Avenue,222 Hubin Road,Hu=
angpu District,<br>
&gt; &gt;&gt; &gt;&gt; &gt;&gt; &gt; Shanghai,China 200021<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; --<br>
&gt; &gt;&gt; &gt;&gt; Best regards,<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; Fu Wei<br>
&gt; &gt;&gt; &gt;&gt; Software Engineer<br>
&gt; &gt;&gt; &gt;&gt; Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch<b=
r>
&gt; &gt;&gt; &gt;&gt; Ph: +86 21 61221326(direct)<br>
&gt; &gt;&gt; &gt;&gt; Ph: +86 186 2020 4684 (mobile)<br>
&gt; &gt;&gt; &gt;&gt; Room 1512, Regus One Corporate Avenue,Level 15,<br>
&gt; &gt;&gt; &gt;&gt; One Corporate Avenue,222 Hubin Road,Huangpu District=
,<br>
&gt; &gt;&gt; &gt;&gt; Shanghai,China 200021<br>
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

--001a114435b0e662e70523cc488b--
--001a114435b0e662ee0523cc488d
Content-Type: text/plain; charset=US-ASCII; name="fdt.diff"
Content-Disposition: attachment; filename="fdt.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: 1517011484733359929-local0

ZGlmZiAtLWdpdCBhL2F1dG9nZW4uc2ggYi9hdXRvZ2VuLnNoCmluZGV4IDUwMjA0NTYuLjUyMjBl
NjYgMTAwNzU1Ci0tLSBhL2F1dG9nZW4uc2gKKysrIGIvYXV0b2dlbi5zaApAQCAtMjMsMTQgKzIz
LDE0IEBAIGZpCiBpZiBbIC1kIGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpL2dlbmVy
aWMgXTsgdGhlbiAKICAgICBybSAtcmYgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGkv
Z2VuZXJpYwogZmkKLWxuIC1zIC4uLy4uLy4uL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIv
c3JjL2cxMGxpYi5oIGluY2x1ZGUvZ3J1Yi9nY3J5cHQvZzEwbGliLmgKK2NwIGdydWItY29yZS9s
aWIvbGliZ2NyeXB0LWdydWIvc3JjL2cxMGxpYi5oIGluY2x1ZGUvZ3J1Yi9nY3J5cHQvZzEwbGli
LmgKIGNwIC1SIGdydWItY29yZS9saWIvbGliZ2NyeXB0L21waS9nZW5lcmljIGdydWItY29yZS9s
aWIvbGliZ2NyeXB0LWdydWIvbXBpL2dlbmVyaWMKIAogZm9yIHggaW4gbXBpLWFzbS1kZWZzLmgg
bXBpaC1hZGQxLmMgbXBpaC1zdWIxLmMgbXBpaC1tdWwxLmMgbXBpaC1tdWwyLmMgbXBpaC1tdWwz
LmMgbXBpaC1sc2hpZnQuYyBtcGloLXJzaGlmdC5jOyBkbwogICAgIGlmIFsgLWggZ3J1Yi1jb3Jl
L2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGkvIiR4IiBdIHx8IFsgLWYgZ3J1Yi1jb3JlL2xpYi9saWJn
Y3J5cHQtZ3J1Yi9tcGkvIiR4IiBdOyB0aGVuCiAJcm0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
Z3J1Yi9tcGkvIiR4IgogICAgIGZpCi0gICAgbG4gLXMgZ2VuZXJpYy8iJHgiIGdydWItY29yZS9s
aWIvbGliZ2NyeXB0LWdydWIvbXBpLyIkeCIKKyAgICBjcCBncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1ncnViL21waS9nZW5lcmljLyIkeCIgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGkv
IiR4IgogZG9uZQogCiBlY2hvICJHZW5lcmF0aW5nIEF1dG9tYWtlIGlucHV0Li4uIgpAQCAtODQs
NCArODQsNCBAQCBlY2hvIHRpbWVzdGFtcCA+IHN0YW1wLWguaW4KIAogZWNobyAiUnVubmluZyBh
dXRvcmVjb25mLi4uIgogYXV0b3JlY29uZiAtdmkKLWV4aXQgMAorZXhpdCAwClwgTm8gbmV3bGlu
ZSBhdCBlbmQgb2YgZmlsZQpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVm
IGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCmluZGV4IDJlZjEwZDEuLjAzZTA0YWIgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgorKysgYi9ncnViLWNvcmUvTWFr
ZWZpbGUuY29yZS5kZWYKQEAgLTE2NjUsNyArMTY2NSw2IEBAIG1vZHVsZSA9IHsKICAgaWE2NF9l
ZmkgPSBsb2FkZXIvaWE2NC9lZmkvbGludXguYzsKICAgYXJtID0gbG9hZGVyL2FybS9saW51eC5j
OwogICBhcm02NCA9IGxvYWRlci9hcm02NC9saW51eC5jOwotICBmZHQgPSBsaWIvZmR0LmM7CiAg
IGNvbW1vbiA9IGxvYWRlci9saW51eC5jOwogICBjb21tb24gPSBsaWIvY21kbGluZS5jOwogICBl
bmFibGUgPSBub2VtdTsKQEAgLTE2NzQsNyArMTY3Myw4IEBAIG1vZHVsZSA9IHsKIG1vZHVsZSA9
IHsKICAgbmFtZSA9IGZkdDsKICAgYXJtNjQgPSBsb2FkZXIvYXJtNjQvZmR0LmM7Ci0gIGVuYWJs
ZSA9IGFybTY0OworICBjb21tb24gPSBsaWIvZmR0LmM7CisgIGVuYWJsZSA9IGZkdDsKIH07CiAK
IG1vZHVsZSA9IHsK
--001a114435b0e662ee0523cc488d--

