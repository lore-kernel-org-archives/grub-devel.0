Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zvn8N-0006Z9-74
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2015 09:09:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33961)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1Zvn8J-0006Yq-PK
	for grub-devel@gnu.org; Mon, 09 Nov 2015 09:09:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1Zvn8D-0004Jw-1V
	for grub-devel@gnu.org; Mon, 09 Nov 2015 09:09:19 -0500
Received: from mail-oi0-x22a.google.com ([2607:f8b0:4003:c06::22a]:35786)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1Zvn8C-0004Jj-On
	for grub-devel@gnu.org; Mon, 09 Nov 2015 09:09:12 -0500
Received: by oige206 with SMTP id e206so46085004oig.2
	for <grub-devel@gnu.org>; Mon, 09 Nov 2015 06:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linaro_org.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=ZT8d2RQDOojAWwihRoDbHWgljUNPhV/ZVaFC/OJyEGw=;
	b=g129QlTt/8vAQu5Zz6jcU0l4Rj5fst81Losqjc9I4NfcN7NhsVVgVdTFT79oj4ZBzZ
	aYOOVfKFrkg3zINZQN85sTfpq9YsEslvJILvw7/Dc4g5eKU86vONAN24WZvjtuXL/bTT
	4Q09RwulNZ4DZ2/8GMzpLqYhzwF2Kp0imOc1+m4CV4JWuM20sf5rO3PCfXP9vzAIk8f2
	mblSetynz13rpwlcrNemLKxiO5vjTDvYRGB2nNTqFzxurO2rRqrZHC/1+38E8XR9UOwL
	TJNYVz+d5Px1y8hGqENzGNQbDnL9LdZLbxLkbexsxFFFfZiPV6mxg/z5nNbjM6XCGrYm
	e6wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=ZT8d2RQDOojAWwihRoDbHWgljUNPhV/ZVaFC/OJyEGw=;
	b=AW2dexio5p1qg+29SMbstZC2TsCwj+orYywMUfZD6cswdC/F55KG4lvtheT6PA1gzP
	IMHhOILdh985LDcKkI1uaIxttrsfEHiw0lTN/+R4fzGvMIFxD5x+REasTBabG/ub6rbd
	Aw50fA2/Tq833Al4a6LuowprGNyaxRu5b0id1gLbnbFp7R5QqPwgd3fVaRyaaAaepAUs
	a6bWwNyNA6yw7YCUwkDJUYFvAGO+N6KmPBcqtlqvRXIkK5gy4Q6Uc3znttTJlAbXZAB1
	kNvcwBuGouZKtN10MCnNVcfST5ftB01HS62vyGxELzBggl22dwlavl3zdyEGg9vFgkx5
	PSsg==
X-Gm-Message-State: ALoCoQmeqgtTyzgFWwsW8AytjmtI0yX137syNEbj6iOf/0vs8nOQF9QaBzAs1fxYPnEWU6aRegnH
MIME-Version: 1.0
X-Received: by 10.202.73.146 with SMTP id w140mr15612738oia.94.1447078151997; 
	Mon, 09 Nov 2015 06:09:11 -0800 (PST)
Received: by 10.202.209.84 with HTTP; Mon, 9 Nov 2015 06:09:11 -0800 (PST)
In-Reply-To: <CADyBb7t+XtTt2Vd2eOZmjoyo8jEYJN8HBiFpiarNeigKfgp6iQ@mail.gmail.com>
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
	<CAEaD8JN8OAzmt9WPHt6mPVFOSwtOdS+kjaLkEz8GUWjS8=PXig@mail.gmail.com>
	<CADyBb7t+XtTt2Vd2eOZmjoyo8jEYJN8HBiFpiarNeigKfgp6iQ@mail.gmail.com>
Date: Mon, 9 Nov 2015 22:09:11 +0800
Message-ID: <CADyBb7uFs2oJT3-O22i9gx90N=wx76T9K6CTt6DEMQJBUmg5tQ@mail.gmail.com>
Subject: Re: [PATCH] arm64: Fix the bug in fdt module
From: Fu Wei <fu.wei@linaro.org>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::22a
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
X-List-Received-Date: Mon, 09 Nov 2015 14:09:21 -0000

Hi Vladimir,
Since you have merged a patch for Makefile problem, we just need to
fix the license problem.
I have sent the new little patch for that

Great thanks! :-) .

On 5 November 2015 at 23:03, Fu Wei <fu.wei@linaro.org> wrote:
> Hi Vladimir,
>
> Thanks for your help, I will test it on arm and arm64, then make a new pa=
tch
>
>
> On 5 November 2015 at 22:53, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>>
>> Le 5 nov. 2015 2:39 PM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit :
>>>
>>> Hi Vladimir,
>>>
>>>
>>
>>> On 5 November 2015 at 18:00, Vladimir 'phcoder' Serbinenko
>>> <phcoder@gmail.com> wrote:
>>> >
>>> > Le 5 nov. 2015 10:48 AM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit :
>>> >>
>>> >> Hi Vladimir
>>> >>
>>> >> On 5 November 2015 at 17:45, Vladimir 'phcoder' Serbinenko
>>> >> <phcoder@gmail.com> wrote:
>>> >> >
>>> >> > Le 5 nov. 2015 9:51 AM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit =
:
>>> >> >>
>>> >> >> Hi Vladimir
>>> >> >>
>>> >> >> Please correct me :-)
>>> >> >> Can I do this :
>>> >> >>
>>> >> >> diff --git a/grub-core/Makefile.core.def
>>> >> >> b/grub-core/Makefile.core.def
>>> >> >> index 2ef10d1..ea5831f 100644
>>> >> >> --- a/grub-core/Makefile.core.def
>>> >> >> +++ b/grub-core/Makefile.core.def
>>> >> >> @@ -1665,7 +1665,6 @@ module =3D {
>>> >> >>    ia64_efi =3D loader/ia64/efi/linux.c;
>>> >> >>    arm =3D loader/arm/linux.c;
>>> >> >>    arm64 =3D loader/arm64/linux.c;
>>> >> >> -  fdt =3D lib/fdt.c;
>>> >> >>    common =3D loader/linux.c;
>>> >> >>    common =3D lib/cmdline.c;
>>> >> >>    enable =3D noemu;
>>> >> >> @@ -1674,7 +1673,9 @@ module =3D {
>>> >> >>  module =3D {
>>> >> >>    name =3D fdt;
>>> >> >>    arm64 =3D loader/arm64/fdt.c;
>>> >> >> -  enable =3D arm64;
>>> >> >> +  arm =3D loader/arm/fdt.c;
>>> >> > Where does this file come from?
>>> >> >
>>> >>
>>> >> that is the file I am working on
>>> >>
>>> >> i just tried to let you know my thought.
>>> >>
>>> >> Is this way Ok for you? Please correct me if I misunderstand you
>>> >>
>>> > What is the reason to reshuffle fdt code for 32-bit arm?
>>>
>>> reason:
>>> we can delete fdt =3D lib/fdt.c; in linux module,
>>> make this only in fdt module.
>>>
>> You don't need to actually shuffle any code. Just see the attached patch
>>
>>>
>>> > Does it merge any code with arm64?
>>>
>>> No, because arm64 uses uefi runtime service, but arm doesn't
>>>
>>> > Will this code be used by anything besides linux module?
>>>
>>> For arm64, as you know, yes, by xen_boot,
>>> but for arm, NO
>>>
>>> So maybe we can do this:
>>>
>>> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
>>> index 3ea4e49..db36a68 100644
>>> --- a/grub-core/Makefile.core.def
>>> +++ b/grub-core/Makefile.core.def
>>> @@ -1664,8 +1664,8 @@ module =3D {
>>>    sparc64_ieee1275 =3D loader/sparc64/ieee1275/linux.c;
>>>    ia64_efi =3D loader/ia64/efi/linux.c;
>>>    arm =3D loader/arm/linux.c;
>>> +  arm =3D lib/fdt.c;
>>>    arm64 =3D loader/arm64/linux.c;
>>> -  fdt =3D lib/fdt.c;
>>>    common =3D loader/linux.c;
>>>    common =3D lib/cmdline.c;
>>>    enable =3D noemu;
>>> @@ -1674,7 +1674,7 @@ module =3D {
>>>  module =3D {
>>>    name =3D fdt;
>>>    arm64 =3D loader/arm64/fdt.c;
>>> -  fdt =3D lib/fdt.c;
>>> +  common =3D lib/fdt.c;
>>>    enable =3D arm64;
>>>  };
>>>
>>>
>>> >
>>> >>
>>> >> >
>>> >> >> +  common =3D lib/fdt.c;
>>> >> >> +  enable =3D fdt;
>>> >> >>  };
>>> >> >>
>>> >> >>  module =3D {
>>> >> >>
>>> >> >> On 4 November 2015 at 19:16, Vladimir 'phcoder' Serbinenko
>>> >> >> <phcoder@gmail.com> wrote:
>>> >> >> >
>>> >> >> > Le 4 nov. 2015 12:12 PM, "Vladimir 'phcoder' Serbinenko"
>>> >> >> > <phcoder@gmail.com>
>>> >> >> > a =C3=A9crit :
>>> >> >> >>
>>> >> >> >>
>>> >> >> >> Le 4 nov. 2015 12:09 PM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9=
crit :
>>> >> >> >> >
>>> >> >> >> >  Hi Vladimir,
>>> >> >> >> >
>>> >> >> >> > On 4 November 2015 at 19:06, Fu Wei <fu.wei@linaro.org> wrot=
e:
>>> >> >> >> > > Hi Vladimir,
>>> >> >> >> > >
>>> >> >> >> > > On 4 November 2015 at 18:47, Vladimir 'phcoder' Serbinenko
>>> >> >> >> > > <phcoder@gmail.com> wrote:
>>> >> >> >> > >>
>>> >> >> >> > >> Le 4 nov. 2015 10:48 AM, "Fu Wei" <fu.wei@linaro.org> a
>>> >> >> >> > >> =C3=A9crit :
>>> >> >> >> > >>>
>>> >> >> >> > >>> Hi Vladimir,
>>> >> >> >> > >>>
>>> >> >> >> > >>> Great thanks for your help :-)
>>> >> >> >> > >>>
>>> >> >> >> > >>>
>>> >> >> >> > >>> On 4 November 2015 at 02:07, Vladimir 'phcoder' Serbinen=
ko
>>> >> >> >> > >>> <phcoder@gmail.com> wrote:
>>> >> >> >> > >>> >
>>> >> >> >> > >>> > Le 3 nov. 2015 9:56 AM, <fu.wei@linaro.org> a =C3=A9cr=
it :
>>> >> >> >> > >>> >>
>>> >> >> >> > >>> >> From: Fu Wei <fu.wei@linaro.org>
>>> >> >> >> > >>> >>
>>> >> >> >> > >>> >> This patch goes with commit:
>>> >> >> >> > >>> >> 4d0cb755387d6f109b901386ed4d3d475df239fe
>>> >> >> >> > >>> >>  arm64: Move FDT functions to separate module
>>> >> >> >> > >>> >>
>>> >> >> >> > >>> >> linux and xen_boot modules can't work without this
>>> >> >> >> > >>> >> patch.
>>> >> >> >> > >>> >>
>>> >> >> >> > >>> >> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>>> >> >> >> > >>> >> ---
>>> >> >> >> > >>> >>  grub-core/Makefile.core.def  | 1 +
>>> >> >> >> > >>> >>  grub-core/loader/arm64/fdt.c | 5 +++++
>>> >> >> >> > >>> >>  2 files changed, 6 insertions(+)
>>> >> >> >> > >>> >>
>>> >> >> >> > >>> >> diff --git a/grub-core/Makefile.core.def
>>> >> >> >> > >>> >> b/grub-core/Makefile.core.def
>>> >> >> >> > >>> >> index 2ef10d1..3ea4e49 100644
>>> >> >> >> > >>> >> --- a/grub-core/Makefile.core.def
>>> >> >> >> > >>> >> +++ b/grub-core/Makefile.core.def
>>> >> >> >> > >>> >> @@ -1674,6 +1674,7 @@ module =3D {
>>> >> >> >> > >>> >>  module =3D {
>>> >> >> >> > >>> >>    name =3D fdt;
>>> >> >> >> > >>> >>    arm64 =3D loader/arm64/fdt.c;
>>> >> >> >> > >>> >> +  fdt =3D lib/fdt.c;
>>> >> >> >> > >>> >>    enable =3D arm64;
>>> >> >> >> > >>> >>  };
>>> >> >> >> > >>> >>
>>> >> >> >> > >>> > Please don't add same file to 2 different modules. Rem=
ove
>>> >> >> >> > >>> > it
>>> >> >> >> > >>> > from
>>> >> >> >> > >>> > Linux
>>> >> >> >> > >>> > module
>>> >> >> >> > >>>
>>> >> >> >> > >>> AFAIK, for now , only arm and arm64 are using lib/fdt.c
>>> >> >> >> > >>> So please allow me to separate all the fdt code from
>>> >> >> >> > >>> loader/arm/linux.c; just like arm64.
>>> >> >> >> > >>>
>>> >> >> >> > >> I don't think it's necessary at this point. Is xen_boot
>>> >> >> >> > >> going
>>> >> >> >> > >> to
>>> >> >> >> > >> be
>>> >> >> >> > >> available for 32-bit arm as well?
>>> >> >> >> >
>>> >> >> >> > And I would like to help to sort out the code for your new f=
dt
>>> >> >> >> > module
>>> >> >> >> > , If you don't mind.
>>> >> >> >> >
>>> >> >> >> > But according to my tests, I think we need "fdt =3D lib/fdt.=
c;"
>>> >> >> >> > in
>>> >> >> >> > module. If we don't separate fdt code from arm, we also need
>>> >> >> >> > "fdt
>>> >> >> >> > =3D
>>> >> >> >> > lib/fdt.c;" in linux module.
>>> >> >> >> >
>>> >> >> >> > Please correct me if I misunderstand something, thanks
>>> >> >> >> >
>>> >> >> >> We need arm =3D lib/fdt.c in linux if we don't restructure. Th=
ere
>>> >> >> >> is
>>> >> >> >> no
>>> >> >> >> reason to include lib/fdt.c in 2 different modules on arm64. F=
dt
>>> >> >> >> in
>>> >> >> >> first
>>> >> >> >> part just mean arm and arm64 in this context
>>> >> >> >>
>>> >> >> > As an alternative: enable fdt module on all fdt platforms (enab=
le
>>> >> >> > =3D
>>> >> >> > fdt)
>>> >> >> > and
>>> >> >> > put lib/fdt.c
>>> >> >> >
>>> >> >> >> > >>> This patch may become a patchset :-)
>>> >> >> >> > >>>
>>> >> >> >> > >>> >> diff --git a/grub-core/loader/arm64/fdt.c
>>> >> >> >> > >>> >> b/grub-core/loader/arm64/fdt.c
>>> >> >> >> > >>> >> index 5202c14..d160ca0 100644
>>> >> >> >> > >>> >> --- a/grub-core/loader/arm64/fdt.c
>>> >> >> >> > >>> >> +++ b/grub-core/loader/arm64/fdt.c
>>> >> >> >> > >>> >> @@ -25,6 +25,10 @@
>>> >> >> >> > >>> >>  #include <grub/file.h>
>>> >> >> >> > >>> >>  #include <grub/efi/efi.h>
>>> >> >> >> > >>> >>
>>> >> >> >> > >>> >> +GRUB_MOD_LICENSE ("GPLv3+");
>>> >> >> >> > >>> >> +
>>> >> >> >> > >>> >> +static grub_dl_t my_mod;
>>> >> >> >> > >>> >> +
>>> >> >> >> > >>> > What's the reason for my_mod?
>>> >> >> >> > >>>
>>> >> >> >> > >>> this is for grub_dl_unref and grub_dl_ref. but I forgot =
to
>>> >> >> >> > >>> check
>>> >> >> >> > >>> this
>>> >> >> >> > >>> again for this, sorry,
>>> >> >> >> > >>> will add this later
>>> >> >> >> > >>>
>>> >> >> >> > >> Forget dl_ref and dl_unref. Linux module having a functio=
n
>>> >> >> >> > >> reference
>>> >> >> >> > >> is
>>> >> >> >> > >> already good enough
>>> >> >> >> > >>> >>  static void *loaded_fdt;
>>> >> >> >> > >>> >>  static void *fdt;
>>> >> >> >> > >>> >>
>>> >> >> >> > >>> >> @@ -177,6 +181,7 @@ GRUB_MOD_INIT (fdt)
>>> >> >> >> > >>> >>    cmd_devicetree =3D
>>> >> >> >> > >>> >>      grub_register_command ("devicetree",
>>> >> >> >> > >>> >> grub_cmd_devicetree,
>>> >> >> >> > >>> >> 0,
>>> >> >> >> > >>> >>                            N_("Load DTB file."));
>>> >> >> >> > >>> >> +  my_mod =3D mod;
>>> >> >> >> > >>> >>  }
>>> >> >> >> > >>> >>
>>> >> >> >> > >>> >>  GRUB_MOD_FINI (fdt)
>>> >> >> >> > >>> >> --
>>> >> >> >> > >>> >> 2.4.3
>>> >> >> >> > >>> >>
>>> >> >> >> > >>>
>>> >> >> >> > >>>
>>> >> >> >> > >>>
>>> >> >> >> > >>> --
>>> >> >> >> > >>> Best regards,
>>> >> >> >> > >>>
>>> >> >> >> > >>> Fu Wei
>>> >> >> >> > >>> Software Engineer
>>> >> >> >> > >>> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>>> >> >> >> > >>> Ph: +86 21 61221326(direct)
>>> >> >> >> > >>> Ph: +86 186 2020 4684 (mobile)
>>> >> >> >> > >>> Room 1512, Regus One Corporate Avenue,Level 15,
>>> >> >> >> > >>> One Corporate Avenue,222 Hubin Road,Huangpu District,
>>> >> >> >> > >>> Shanghai,China 200021
>>> >> >> >> > >
>>> >> >> >> > >
>>> >> >> >> > >
>>> >> >> >> > > --
>>> >> >> >> > > Best regards,
>>> >> >> >> > >
>>> >> >> >> > > Fu Wei
>>> >> >> >> > > Software Engineer
>>> >> >> >> > > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>>> >> >> >> > > Ph: +86 21 61221326(direct)
>>> >> >> >> > > Ph: +86 186 2020 4684 (mobile)
>>> >> >> >> > > Room 1512, Regus One Corporate Avenue,Level 15,
>>> >> >> >> > > One Corporate Avenue,222 Hubin Road,Huangpu District,
>>> >> >> >> > > Shanghai,China 200021
>>> >> >> >> >
>>> >> >> >> >
>>> >> >> >> >
>>> >> >> >> > --
>>> >> >> >> > Best regards,
>>> >> >> >> >
>>> >> >> >> > Fu Wei
>>> >> >> >> > Software Engineer
>>> >> >> >> > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>>> >> >> >> > Ph: +86 21 61221326(direct)
>>> >> >> >> > Ph: +86 186 2020 4684 (mobile)
>>> >> >> >> > Room 1512, Regus One Corporate Avenue,Level 15,
>>> >> >> >> > One Corporate Avenue,222 Hubin Road,Huangpu District,
>>> >> >> >> > Shanghai,China 200021
>>> >> >>
>>> >> >>
>>> >> >>
>>> >> >> --
>>> >> >> Best regards,
>>> >> >>
>>> >> >> Fu Wei
>>> >> >> Software Engineer
>>> >> >> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>>> >> >> Ph: +86 21 61221326(direct)
>>> >> >> Ph: +86 186 2020 4684 (mobile)
>>> >> >> Room 1512, Regus One Corporate Avenue,Level 15,
>>> >> >> One Corporate Avenue,222 Hubin Road,Huangpu District,
>>> >> >> Shanghai,China 200021
>>> >>
>>> >>
>>> >>
>>> >> --
>>> >> Best regards,
>>> >>
>>> >> Fu Wei
>>> >> Software Engineer
>>> >> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>>> >> Ph: +86 21 61221326(direct)
>>> >> Ph: +86 186 2020 4684 (mobile)
>>> >> Room 1512, Regus One Corporate Avenue,Level 15,
>>> >> One Corporate Avenue,222 Hubin Road,Huangpu District,
>>> >> Shanghai,China 200021
>>>
>>>
>>>
>>> --
>>> Best regards,
>>>
>>> Fu Wei
>>> Software Engineer
>>> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>>> Ph: +86 21 61221326(direct)
>>> Ph: +86 186 2020 4684 (mobile)
>>> Room 1512, Regus One Corporate Avenue,Level 15,
>>> One Corporate Avenue,222 Hubin Road,Huangpu District,
>>> Shanghai,China 200021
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

