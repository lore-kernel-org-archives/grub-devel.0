Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZuGGC-0005v5-Tf
	for mharc-grub-devel@gnu.org; Thu, 05 Nov 2015 03:51:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49879)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZuGG9-0005ui-O2
	for grub-devel@gnu.org; Thu, 05 Nov 2015 03:51:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZuGG8-0003UI-Fv
	for grub-devel@gnu.org; Thu, 05 Nov 2015 03:51:05 -0500
Received: from mail-ob0-x231.google.com ([2607:f8b0:4003:c01::231]:33773)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZuGG8-0003U3-99
	for grub-devel@gnu.org; Thu, 05 Nov 2015 03:51:04 -0500
Received: by obbww6 with SMTP id ww6so34564348obb.0
	for <grub-devel@gnu.org>; Thu, 05 Nov 2015 00:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linaro_org.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=9IQ580lb9+Vtpj4+oCFX3U3tSW1l40chBe0jsTgg9CI=;
	b=ENNXUm4RKfEhAXQF7HDVRyXkpQAB0f3wfjbnHWAA4+vpnjzJ9deqXoXhlMb5iYMQKi
	OtpHzMxHDA56QvlBKc2f2RR4C3j4ZbXibRkocLl61QMzrYBQEDcgeUZMiPyOr4+ZBwMQ
	1imAAzfls/k8cUZc9+qQigMnITpRcgG039YKw7tXOAHj2191rS0dlRo2h51CkiiP98Ik
	O8NxDNg8wx2IToBosxueB+ueP+1SWiPGjbUMaN7jg5oEFTmNV+y33gce51WIveNcm8Fm
	XkoVo7QKZDawDlXLkt8jhLtNo5LSw7z8p4yP0WU1UCHAgPdhiLnRU3o4EWDECCXXzRP5
	NIRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=9IQ580lb9+Vtpj4+oCFX3U3tSW1l40chBe0jsTgg9CI=;
	b=YGj2m4UiqI/WvsIsd8k6RxinAZPvTkYAVOUf6QhRXfmskjNWhfzCFfVoHh99UENvOk
	UmF0qLA9fztvDODgCSwlhMDA9aUg42GImB1KYHCV2vndTmUE5MK1uaYm6DaEkVWfqJws
	f5tJcnqtmIesXCFrwhHBVP9oBoeaEcrMDya1xlfa7mLOfvXzc2cF/AJQItCE6eR6dnHV
	oZZS3bP1WqFx5AtPjKUvO4nf8YqU7FDd+hNt8q0QbO4JitUY3wCkKHcmW8jP3F+s4Rq9
	XLme6eAfoq+PGLALXIHpBCvrHrUapIvkjPOaxGDgjtbGAxPrJKUeVgxn+20R+Ci8PZA4
	d7Sw==
X-Gm-Message-State: ALoCoQn0wXd+6SDM22FPkmBG3QzmypCpnKQy7cHhrlDanRTfvwuJhmhkecDLMfzXUVFG6XdlEyjs
MIME-Version: 1.0
X-Received: by 10.182.131.228 with SMTP id op4mr3607084obb.3.1446713463451;
	Thu, 05 Nov 2015 00:51:03 -0800 (PST)
Received: by 10.202.209.84 with HTTP; Thu, 5 Nov 2015 00:51:03 -0800 (PST)
In-Reply-To: <CAEaD8JPLyTRjrJwDuW1s5RkCUf8PkOQwe----30RcxJ8hZcbqw@mail.gmail.com>
References: <1446540959-11825-1-git-send-email-fu.wei@linaro.org>
	<CAEaD8JNT8g=UAo+mQ602Y=fRZkin1j0zKcD9DUa6tYFqZhJ9Nw@mail.gmail.com>
	<CADyBb7sdb-RyyJnaFc8fx4Rstsen2ZW9QEm1MPM7s-yow7A39Q@mail.gmail.com>
	<CAEaD8JPU81H+6qDaA4LxzWpb-upCdy7S3bdxrCnWi_U7GsCrBw@mail.gmail.com>
	<CADyBb7uF8ekopnOn4XyXUmTecisLhhXqzdeX+cKKNm-S9gXGzg@mail.gmail.com>
	<CADyBb7v6XpVjntuUg2cdpbbKJR_9RuAwvrRODaees-wFE8VEXw@mail.gmail.com>
	<CAEaD8JNagktmgdSF1JYmwM7OKPUoQpgSjaEePRvdRMnCuCS3Dw@mail.gmail.com>
	<CAEaD8JPLyTRjrJwDuW1s5RkCUf8PkOQwe----30RcxJ8hZcbqw@mail.gmail.com>
Date: Thu, 5 Nov 2015 16:51:03 +0800
Message-ID: <CADyBb7sJMH--hT=xifUvsRQ8U_8ipZ3N=y98Fh=Sw2hw7gj4BQ@mail.gmail.com>
Subject: Re: [PATCH] arm64: Fix the bug in fdt module
From: Fu Wei <fu.wei@linaro.org>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::231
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
X-List-Received-Date: Thu, 05 Nov 2015 08:51:07 -0000

Hi Vladimir

Please correct me :-)
Can I do this :

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 2ef10d1..ea5831f 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1665,7 +1665,6 @@ module =3D {
   ia64_efi =3D loader/ia64/efi/linux.c;
   arm =3D loader/arm/linux.c;
   arm64 =3D loader/arm64/linux.c;
-  fdt =3D lib/fdt.c;
   common =3D loader/linux.c;
   common =3D lib/cmdline.c;
   enable =3D noemu;
@@ -1674,7 +1673,9 @@ module =3D {
 module =3D {
   name =3D fdt;
   arm64 =3D loader/arm64/fdt.c;
-  enable =3D arm64;
+  arm =3D loader/arm/fdt.c;
+  common =3D lib/fdt.c;
+  enable =3D fdt;
 };

 module =3D {

On 4 November 2015 at 19:16, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
> Le 4 nov. 2015 12:12 PM, "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.c=
om>
> a =C3=A9crit :
>>
>>
>> Le 4 nov. 2015 12:09 PM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit :
>> >
>> >  Hi Vladimir,
>> >
>> > On 4 November 2015 at 19:06, Fu Wei <fu.wei@linaro.org> wrote:
>> > > Hi Vladimir,
>> > >
>> > > On 4 November 2015 at 18:47, Vladimir 'phcoder' Serbinenko
>> > > <phcoder@gmail.com> wrote:
>> > >>
>> > >> Le 4 nov. 2015 10:48 AM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit =
:
>> > >>>
>> > >>> Hi Vladimir,
>> > >>>
>> > >>> Great thanks for your help :-)
>> > >>>
>> > >>>
>> > >>> On 4 November 2015 at 02:07, Vladimir 'phcoder' Serbinenko
>> > >>> <phcoder@gmail.com> wrote:
>> > >>> >
>> > >>> > Le 3 nov. 2015 9:56 AM, <fu.wei@linaro.org> a =C3=A9crit :
>> > >>> >>
>> > >>> >> From: Fu Wei <fu.wei@linaro.org>
>> > >>> >>
>> > >>> >> This patch goes with commit:
>> > >>> >> 4d0cb755387d6f109b901386ed4d3d475df239fe
>> > >>> >>  arm64: Move FDT functions to separate module
>> > >>> >>
>> > >>> >> linux and xen_boot modules can't work without this patch.
>> > >>> >>
>> > >>> >> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>> > >>> >> ---
>> > >>> >>  grub-core/Makefile.core.def  | 1 +
>> > >>> >>  grub-core/loader/arm64/fdt.c | 5 +++++
>> > >>> >>  2 files changed, 6 insertions(+)
>> > >>> >>
>> > >>> >> diff --git a/grub-core/Makefile.core.def
>> > >>> >> b/grub-core/Makefile.core.def
>> > >>> >> index 2ef10d1..3ea4e49 100644
>> > >>> >> --- a/grub-core/Makefile.core.def
>> > >>> >> +++ b/grub-core/Makefile.core.def
>> > >>> >> @@ -1674,6 +1674,7 @@ module =3D {
>> > >>> >>  module =3D {
>> > >>> >>    name =3D fdt;
>> > >>> >>    arm64 =3D loader/arm64/fdt.c;
>> > >>> >> +  fdt =3D lib/fdt.c;
>> > >>> >>    enable =3D arm64;
>> > >>> >>  };
>> > >>> >>
>> > >>> > Please don't add same file to 2 different modules. Remove it fro=
m
>> > >>> > Linux
>> > >>> > module
>> > >>>
>> > >>> AFAIK, for now , only arm and arm64 are using lib/fdt.c
>> > >>> So please allow me to separate all the fdt code from
>> > >>> loader/arm/linux.c; just like arm64.
>> > >>>
>> > >> I don't think it's necessary at this point. Is xen_boot going to be
>> > >> available for 32-bit arm as well?
>> >
>> > And I would like to help to sort out the code for your new fdt module
>> > , If you don't mind.
>> >
>> > But according to my tests, I think we need "fdt =3D lib/fdt.c;" in
>> > module. If we don't separate fdt code from arm, we also need "fdt =3D
>> > lib/fdt.c;" in linux module.
>> >
>> > Please correct me if I misunderstand something, thanks
>> >
>> We need arm =3D lib/fdt.c in linux if we don't restructure. There is no
>> reason to include lib/fdt.c in 2 different modules on arm64. Fdt in firs=
t
>> part just mean arm and arm64 in this context
>>
> As an alternative: enable fdt module on all fdt platforms (enable =3D fdt=
) and
> put lib/fdt.c
>
>> > >>> This patch may become a patchset :-)
>> > >>>
>> > >>> >> diff --git a/grub-core/loader/arm64/fdt.c
>> > >>> >> b/grub-core/loader/arm64/fdt.c
>> > >>> >> index 5202c14..d160ca0 100644
>> > >>> >> --- a/grub-core/loader/arm64/fdt.c
>> > >>> >> +++ b/grub-core/loader/arm64/fdt.c
>> > >>> >> @@ -25,6 +25,10 @@
>> > >>> >>  #include <grub/file.h>
>> > >>> >>  #include <grub/efi/efi.h>
>> > >>> >>
>> > >>> >> +GRUB_MOD_LICENSE ("GPLv3+");
>> > >>> >> +
>> > >>> >> +static grub_dl_t my_mod;
>> > >>> >> +
>> > >>> > What's the reason for my_mod?
>> > >>>
>> > >>> this is for grub_dl_unref and grub_dl_ref. but I forgot to check
>> > >>> this
>> > >>> again for this, sorry,
>> > >>> will add this later
>> > >>>
>> > >> Forget dl_ref and dl_unref. Linux module having a function referenc=
e
>> > >> is
>> > >> already good enough
>> > >>> >>  static void *loaded_fdt;
>> > >>> >>  static void *fdt;
>> > >>> >>
>> > >>> >> @@ -177,6 +181,7 @@ GRUB_MOD_INIT (fdt)
>> > >>> >>    cmd_devicetree =3D
>> > >>> >>      grub_register_command ("devicetree", grub_cmd_devicetree, =
0,
>> > >>> >>                            N_("Load DTB file."));
>> > >>> >> +  my_mod =3D mod;
>> > >>> >>  }
>> > >>> >>
>> > >>> >>  GRUB_MOD_FINI (fdt)
>> > >>> >> --
>> > >>> >> 2.4.3
>> > >>> >>
>> > >>>
>> > >>>
>> > >>>
>> > >>> --
>> > >>> Best regards,
>> > >>>
>> > >>> Fu Wei
>> > >>> Software Engineer
>> > >>> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>> > >>> Ph: +86 21 61221326(direct)
>> > >>> Ph: +86 186 2020 4684 (mobile)
>> > >>> Room 1512, Regus One Corporate Avenue,Level 15,
>> > >>> One Corporate Avenue,222 Hubin Road,Huangpu District,
>> > >>> Shanghai,China 200021
>> > >
>> > >
>> > >
>> > > --
>> > > Best regards,
>> > >
>> > > Fu Wei
>> > > Software Engineer
>> > > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>> > > Ph: +86 21 61221326(direct)
>> > > Ph: +86 186 2020 4684 (mobile)
>> > > Room 1512, Regus One Corporate Avenue,Level 15,
>> > > One Corporate Avenue,222 Hubin Road,Huangpu District,
>> > > Shanghai,China 200021
>> >
>> >
>> >
>> > --
>> > Best regards,
>> >
>> > Fu Wei
>> > Software Engineer
>> > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>> > Ph: +86 21 61221326(direct)
>> > Ph: +86 186 2020 4684 (mobile)
>> > Room 1512, Regus One Corporate Avenue,Level 15,
>> > One Corporate Avenue,222 Hubin Road,Huangpu District,
>> > Shanghai,China 200021



--=20
Best regards,

Fu Wei
Software Engineer
Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
Ph: +86 21 61221326(direct)
Ph: +86 186 2020 4684 (mobile)
Room 1512, Regus One Corporate Avenue,Level 15,
One Corporate Avenue,222 Hubin Road,Huangpu District,
Shanghai,China 200021

