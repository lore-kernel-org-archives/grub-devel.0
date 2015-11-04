Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ztvzz-0005vw-65
	for mharc-grub-devel@gnu.org; Wed, 04 Nov 2015 06:13:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56368)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztvzv-0005rk-IC
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:13:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztvzt-0007Nk-UP
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:12:59 -0500
Received: from mail-wi0-x229.google.com ([2a00:1450:400c:c05::229]:37234)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztvzt-0007Ng-Jm
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:12:57 -0500
Received: by wicfv8 with SMTP id fv8so29900554wic.0
	for <grub-devel@gnu.org>; Wed, 04 Nov 2015 03:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=2ppmfRpKWbeQr0NhOH3r4pstNwy5XYFePVG/uS6oapI=;
	b=t3S7pKN9/pY2bw4s6mTkRQxIbmzIUMnMQAXlJry2ymnv+1/4DKTraOD9H0E+3WIKrk
	4bHorBtn93Y96Qz76KkJvIhos6wExlfRms4DW9Wotc610pTMgdjvQ/dh6/Tsz5xd4dAq
	DzF7zbyFwSO+cMWQ0qfhredBNFU/smjn5pfN/6Dg9e8UJy8HB6Y/HUb7pwN0VnOISiUj
	KqxlJB4xc5wWB7YV6fLDz9tvyqUXiQMAmgO4IzLpV9jkbHqu5Hvb6qS0u2u2vfeHhRbS
	Imnsd4TwECLEy0EIsocdeuVXrPRBqg9dhtOMGP+C6jA3cspCVOx22CNCDfKnHT8eZ7eh
	F/5w==
MIME-Version: 1.0
X-Received: by 10.194.22.40 with SMTP id a8mr1096639wjf.109.1446635576952;
	Wed, 04 Nov 2015 03:12:56 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 4 Nov 2015 03:12:56 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 4 Nov 2015 03:12:56 -0800 (PST)
In-Reply-To: <CADyBb7v6XpVjntuUg2cdpbbKJR_9RuAwvrRODaees-wFE8VEXw@mail.gmail.com>
References: <1446540959-11825-1-git-send-email-fu.wei@linaro.org>
	<CAEaD8JNT8g=UAo+mQ602Y=fRZkin1j0zKcD9DUa6tYFqZhJ9Nw@mail.gmail.com>
	<CADyBb7sdb-RyyJnaFc8fx4Rstsen2ZW9QEm1MPM7s-yow7A39Q@mail.gmail.com>
	<CAEaD8JPU81H+6qDaA4LxzWpb-upCdy7S3bdxrCnWi_U7GsCrBw@mail.gmail.com>
	<CADyBb7uF8ekopnOn4XyXUmTecisLhhXqzdeX+cKKNm-S9gXGzg@mail.gmail.com>
	<CADyBb7v6XpVjntuUg2cdpbbKJR_9RuAwvrRODaees-wFE8VEXw@mail.gmail.com>
Date: Wed, 4 Nov 2015 12:12:56 +0100
Message-ID: <CAEaD8JNagktmgdSF1JYmwM7OKPUoQpgSjaEePRvdRMnCuCS3Dw@mail.gmail.com>
Subject: Re: [PATCH] arm64: Fix the bug in fdt module
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Fu Wei <fu.wei@linaro.org>, The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b5d57c0af0dcb0523b51768
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::229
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
X-List-Received-Date: Wed, 04 Nov 2015 11:13:02 -0000

--047d7b5d57c0af0dcb0523b51768
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 4 nov. 2015 12:09 PM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit :
>
>  Hi Vladimir,
>
> On 4 November 2015 at 19:06, Fu Wei <fu.wei@linaro.org> wrote:
> > Hi Vladimir,
> >
> > On 4 November 2015 at 18:47, Vladimir 'phcoder' Serbinenko
> > <phcoder@gmail.com> wrote:
> >>
> >> Le 4 nov. 2015 10:48 AM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit :
> >>>
> >>> Hi Vladimir,
> >>>
> >>> Great thanks for your help :-)
> >>>
> >>>
> >>> On 4 November 2015 at 02:07, Vladimir 'phcoder' Serbinenko
> >>> <phcoder@gmail.com> wrote:
> >>> >
> >>> > Le 3 nov. 2015 9:56 AM, <fu.wei@linaro.org> a =C3=A9crit :
> >>> >>
> >>> >> From: Fu Wei <fu.wei@linaro.org>
> >>> >>
> >>> >> This patch goes with commit:
> >>> >> 4d0cb755387d6f109b901386ed4d3d475df239fe
> >>> >>  arm64: Move FDT functions to separate module
> >>> >>
> >>> >> linux and xen_boot modules can't work without this patch.
> >>> >>
> >>> >> Signed-off-by: Fu Wei <fu.wei@linaro.org>
> >>> >> ---
> >>> >>  grub-core/Makefile.core.def  | 1 +
> >>> >>  grub-core/loader/arm64/fdt.c | 5 +++++
> >>> >>  2 files changed, 6 insertions(+)
> >>> >>
> >>> >> diff --git a/grub-core/Makefile.core.def
b/grub-core/Makefile.core.def
> >>> >> index 2ef10d1..3ea4e49 100644
> >>> >> --- a/grub-core/Makefile.core.def
> >>> >> +++ b/grub-core/Makefile.core.def
> >>> >> @@ -1674,6 +1674,7 @@ module =3D {
> >>> >>  module =3D {
> >>> >>    name =3D fdt;
> >>> >>    arm64 =3D loader/arm64/fdt.c;
> >>> >> +  fdt =3D lib/fdt.c;
> >>> >>    enable =3D arm64;
> >>> >>  };
> >>> >>
> >>> > Please don't add same file to 2 different modules. Remove it from
Linux
> >>> > module
> >>>
> >>> AFAIK, for now , only arm and arm64 are using lib/fdt.c
> >>> So please allow me to separate all the fdt code from
> >>> loader/arm/linux.c; just like arm64.
> >>>
> >> I don't think it's necessary at this point. Is xen_boot going to be
> >> available for 32-bit arm as well?
>
> And I would like to help to sort out the code for your new fdt module
> , If you don't mind.
>
> But according to my tests, I think we need "fdt =3D lib/fdt.c;" in
> module. If we don't separate fdt code from arm, we also need "fdt =3D
> lib/fdt.c;" in linux module.
>
> Please correct me if I misunderstand something, thanks
>
We need arm =3D lib/fdt.c in linux if we don't restructure. There is no
reason to include lib/fdt.c in 2 different modules on arm64. Fdt in first
part just mean arm and arm64 in this context
> >>> This patch may become a patchset :-)
> >>>
> >>> >> diff --git a/grub-core/loader/arm64/fdt.c
> >>> >> b/grub-core/loader/arm64/fdt.c
> >>> >> index 5202c14..d160ca0 100644
> >>> >> --- a/grub-core/loader/arm64/fdt.c
> >>> >> +++ b/grub-core/loader/arm64/fdt.c
> >>> >> @@ -25,6 +25,10 @@
> >>> >>  #include <grub/file.h>
> >>> >>  #include <grub/efi/efi.h>
> >>> >>
> >>> >> +GRUB_MOD_LICENSE ("GPLv3+");
> >>> >> +
> >>> >> +static grub_dl_t my_mod;
> >>> >> +
> >>> > What's the reason for my_mod?
> >>>
> >>> this is for grub_dl_unref and grub_dl_ref. but I forgot to check this
> >>> again for this, sorry,
> >>> will add this later
> >>>
> >> Forget dl_ref and dl_unref. Linux module having a function reference i=
s
> >> already good enough
> >>> >>  static void *loaded_fdt;
> >>> >>  static void *fdt;
> >>> >>
> >>> >> @@ -177,6 +181,7 @@ GRUB_MOD_INIT (fdt)
> >>> >>    cmd_devicetree =3D
> >>> >>      grub_register_command ("devicetree", grub_cmd_devicetree, 0,
> >>> >>                            N_("Load DTB file."));
> >>> >> +  my_mod =3D mod;
> >>> >>  }
> >>> >>
> >>> >>  GRUB_MOD_FINI (fdt)
> >>> >> --
> >>> >> 2.4.3
> >>> >>
> >>>
> >>>
> >>>
> >>> --
> >>> Best regards,
> >>>
> >>> Fu Wei
> >>> Software Engineer
> >>> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> >>> Ph: +86 21 61221326(direct)
> >>> Ph: +86 186 2020 4684 (mobile)
> >>> Room 1512, Regus One Corporate Avenue,Level 15,
> >>> One Corporate Avenue,222 Hubin Road,Huangpu District,
> >>> Shanghai,China 200021
> >
> >
> >
> > --
> > Best regards,
> >
> > Fu Wei
> > Software Engineer
> > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> > Ph: +86 21 61221326(direct)
> > Ph: +86 186 2020 4684 (mobile)
> > Room 1512, Regus One Corporate Avenue,Level 15,
> > One Corporate Avenue,222 Hubin Road,Huangpu District,
> > Shanghai,China 200021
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

--047d7b5d57c0af0dcb0523b51768
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A04 nov. 2015 12:09 PM, &quot;Fu Wei&quot; &lt;<a href=3D"mailto:fu.w=
ei@linaro.org">fu.wei@linaro.org</a>&gt; a =C3=A9crit=C2=A0:<br>
&gt;<br>
&gt; =C2=A0Hi Vladimir,<br>
&gt;<br>
&gt; On 4 November 2015 at 19:06, Fu Wei &lt;<a href=3D"mailto:fu.wei@linar=
o.org">fu.wei@linaro.org</a>&gt; wrote:<br>
&gt; &gt; Hi Vladimir,<br>
&gt; &gt;<br>
&gt; &gt; On 4 November 2015 at 18:47, Vladimir &#39;phcoder&#39; Serbinenk=
o<br>
&gt; &gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt=
; wrote:<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Le 4 nov. 2015 10:48 AM, &quot;Fu Wei&quot; &lt;<a href=3D"ma=
ilto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt; a =C3=A9crit :<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; Hi Vladimir,<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; Great thanks for your help :-)<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; On 4 November 2015 at 02:07, Vladimir &#39;phcoder&#39; S=
erbinenko<br>
&gt; &gt;&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.co=
m</a>&gt; wrote:<br>
&gt; &gt;&gt;&gt; &gt;<br>
&gt; &gt;&gt;&gt; &gt; Le 3 nov. 2015 9:56 AM, &lt;<a href=3D"mailto:fu.wei=
@linaro.org">fu.wei@linaro.org</a>&gt; a =C3=A9crit :<br>
&gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; &gt;&gt; From: Fu Wei &lt;<a href=3D"mailto:fu.wei@linaro=
.org">fu.wei@linaro.org</a>&gt;<br>
&gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; &gt;&gt; This patch goes with commit:<br>
&gt; &gt;&gt;&gt; &gt;&gt; 4d0cb755387d6f109b901386ed4d3d475df239fe<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 arm64: Move FDT functions to separate modu=
le<br>
&gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; &gt;&gt; linux and xen_boot modules can&#39;t work withou=
t this patch.<br>
&gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; &gt;&gt; Signed-off-by: Fu Wei &lt;<a href=3D"mailto:fu.w=
ei@linaro.org">fu.wei@linaro.org</a>&gt;<br>
&gt; &gt;&gt;&gt; &gt;&gt; ---<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 grub-core/Makefile.core.def=C2=A0 | 1 +<br=
>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 grub-core/loader/arm64/fdt.c | 5 +++++<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 2 files changed, 6 insertions(+)<br>
&gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; &gt;&gt; diff --git a/grub-core/Makefile.core.def b/grub-=
core/Makefile.core.def<br>
&gt; &gt;&gt;&gt; &gt;&gt; index 2ef10d1..3ea4e49 100644<br>
&gt; &gt;&gt;&gt; &gt;&gt; --- a/grub-core/Makefile.core.def<br>
&gt; &gt;&gt;&gt; &gt;&gt; +++ b/grub-core/Makefile.core.def<br>
&gt; &gt;&gt;&gt; &gt;&gt; @@ -1674,6 +1674,7 @@ module =3D {<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 module =3D {<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 name =3D fdt;<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 arm64 =3D loader/arm64/fdt.c;<br>
&gt; &gt;&gt;&gt; &gt;&gt; +=C2=A0 fdt =3D lib/fdt.c;<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 enable =3D arm64;<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 };<br>
&gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; &gt; Please don&#39;t add same file to 2 different module=
s. Remove it from Linux<br>
&gt; &gt;&gt;&gt; &gt; module<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; AFAIK, for now , only arm and arm64 are using lib/fdt.c<b=
r>
&gt; &gt;&gt;&gt; So please allow me to separate all the fdt code from<br>
&gt; &gt;&gt;&gt; loader/arm/linux.c; just like arm64.<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; I don&#39;t think it&#39;s necessary at this point. Is xen_bo=
ot going to be<br>
&gt; &gt;&gt; available for 32-bit arm as well?<br>
&gt;<br>
&gt; And I would like to help to sort out the code for your new fdt module<=
br>
&gt; , If you don&#39;t mind.<br>
&gt;<br>
&gt; But according to my tests, I think we need &quot;fdt =3D lib/fdt.c;&qu=
ot; in<br>
&gt; module. If we don&#39;t separate fdt code from arm, we also need &quot=
;fdt =3D<br>
&gt; lib/fdt.c;&quot; in linux module.<br>
&gt;<br>
&gt; Please correct me if I misunderstand something, thanks<br>
&gt;<br>
We need arm =3D lib/fdt.c in linux if we don&#39;t restructure. There is no=
 reason to include lib/fdt.c in 2 different modules on arm64. Fdt in first =
part just mean arm and arm64 in this context<br>
&gt; &gt;&gt;&gt; This patch may become a patchset :-)<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; &gt;&gt; diff --git a/grub-core/loader/arm64/fdt.c<br>
&gt; &gt;&gt;&gt; &gt;&gt; b/grub-core/loader/arm64/fdt.c<br>
&gt; &gt;&gt;&gt; &gt;&gt; index 5202c14..d160ca0 100644<br>
&gt; &gt;&gt;&gt; &gt;&gt; --- a/grub-core/loader/arm64/fdt.c<br>
&gt; &gt;&gt;&gt; &gt;&gt; +++ b/grub-core/loader/arm64/fdt.c<br>
&gt; &gt;&gt;&gt; &gt;&gt; @@ -25,6 +25,10 @@<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 #include &lt;grub/file.h&gt;<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 #include &lt;grub/efi/efi.h&gt;<br>
&gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; &gt;&gt; +GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt; &gt;&gt;&gt; &gt;&gt; +<br>
&gt; &gt;&gt;&gt; &gt;&gt; +static grub_dl_t my_mod;<br>
&gt; &gt;&gt;&gt; &gt;&gt; +<br>
&gt; &gt;&gt;&gt; &gt; What&#39;s the reason for my_mod?<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; this is for grub_dl_unref and grub_dl_ref. but I forgot t=
o check this<br>
&gt; &gt;&gt;&gt; again for this, sorry,<br>
&gt; &gt;&gt;&gt; will add this later<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; Forget dl_ref and dl_unref. Linux module having a function re=
ference is<br>
&gt; &gt;&gt; already good enough<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 static void *loaded_fdt;<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 static void *fdt;<br>
&gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; &gt;&gt; @@ -177,6 +181,7 @@ GRUB_MOD_INIT (fdt)<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 cmd_devicetree =3D<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 grub_register_command (&quot=
;devicetree&quot;, grub_cmd_devicetree, 0,<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;Load DTB file.&qu=
ot;));<br>
&gt; &gt;&gt;&gt; &gt;&gt; +=C2=A0 my_mod =3D mod;<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 }<br>
&gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; &gt;&gt;=C2=A0 GRUB_MOD_FINI (fdt)<br>
&gt; &gt;&gt;&gt; &gt;&gt; --<br>
&gt; &gt;&gt;&gt; &gt;&gt; 2.4.3<br>
&gt; &gt;&gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; --<br>
&gt; &gt;&gt;&gt; Best regards,<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; Fu Wei<br>
&gt; &gt;&gt;&gt; Software Engineer<br>
&gt; &gt;&gt;&gt; Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch<br>
&gt; &gt;&gt;&gt; Ph: +86 21 61221326(direct)<br>
&gt; &gt;&gt;&gt; Ph: +86 186 2020 4684 (mobile)<br>
&gt; &gt;&gt;&gt; Room 1512, Regus One Corporate Avenue,Level 15,<br>
&gt; &gt;&gt;&gt; One Corporate Avenue,222 Hubin Road,Huangpu District,<br>
&gt; &gt;&gt;&gt; Shanghai,China 200021<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; --<br>
&gt; &gt; Best regards,<br>
&gt; &gt;<br>
&gt; &gt; Fu Wei<br>
&gt; &gt; Software Engineer<br>
&gt; &gt; Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch<br>
&gt; &gt; Ph: +86 21 61221326(direct)<br>
&gt; &gt; Ph: +86 186 2020 4684 (mobile)<br>
&gt; &gt; Room 1512, Regus One Corporate Avenue,Level 15,<br>
&gt; &gt; One Corporate Avenue,222 Hubin Road,Huangpu District,<br>
&gt; &gt; Shanghai,China 200021<br>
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

--047d7b5d57c0af0dcb0523b51768--

