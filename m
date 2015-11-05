Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZuHAD-0000VZ-3w
	for mharc-grub-devel@gnu.org; Thu, 05 Nov 2015 04:49:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38275)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZuHAA-0000VK-Kt
	for grub-devel@gnu.org; Thu, 05 Nov 2015 04:49:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZuHA8-00039M-P5
	for grub-devel@gnu.org; Thu, 05 Nov 2015 04:48:58 -0500
Received: from mail-oi0-x22a.google.com ([2607:f8b0:4003:c06::22a]:35702)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZuHA8-00039I-Ia
	for grub-devel@gnu.org; Thu, 05 Nov 2015 04:48:56 -0500
Received: by oifu63 with SMTP id u63so44157740oif.2
	for <grub-devel@gnu.org>; Thu, 05 Nov 2015 01:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linaro_org.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=LcfDWyg8WraF5JgDSki6ekcp7YVx5O4Tf3Pi89xa/Dg=;
	b=yL6n3GS4xOqmquMduH/y0OvzwkMJ0stohAGt+ivf0bapMUygdJIxlpHQ8G6hAh8ojQ
	GeLBZh2c5DFIoP2LbEtwWFtMpchLh95HjBSGmA2ul6gHdoSH8zwA/nCHWFnk8q8bEexs
	t0ESjifZEs6Qllt2S4D8WiJ57VenzPi2JobcO51q5McI0R6x/STyxZBb0Wz80USEz1CS
	i7pvMs756ePlBe3q+MW6WfzaTHbAUtrvTEz2n7zuUGaNMp8BO5vBl/VZVHJROA87TxEI
	D4XjdPYegYRbw/qYY7R3z5oOWr3Zs4gKlCa8dpwV0kJSOC1pcFZYIHoK93c8Vm1jBt0D
	OHoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=LcfDWyg8WraF5JgDSki6ekcp7YVx5O4Tf3Pi89xa/Dg=;
	b=bC6fUIy9u8+WqqA6cAJ4dZHstH9iq/PRC+DfyBK92NIz84vd8BqpD7a5iDoIFbVg0W
	eCEhJemdjoBmyNn9ABfOQhnCetwCt05P3V1Su9St6PrLOjyceLDC53HjmKN0wWJneMq7
	Cq4ss6mCK0PGOwYPMog6OdVy3CpG4xwA0UHJ1H8Z1+k+/xQ/YYEr+wl4y1BpgM8GRNYn
	qSQNaTLZt9YZ7O+LKS+h/6ieouhujm4PR85h+vq/Y0NOC4XWe4NxeXkz4eD3jJeYKAi7
	LKcnRQYVQxyGPbZOQTHcEx9UOei8X5AjWxgSfX0YOni/M1zKofpIpmif7SoAZtUzXT1s
	rPHg==
X-Gm-Message-State: ALoCoQmhjktjlVwKPko6vf1Yg5tk5Z9kO4znD8VDNaKcpAxlqQNDFolircxkNI5PrG6aPF75avEX
MIME-Version: 1.0
X-Received: by 10.202.63.132 with SMTP id m126mr3644642oia.80.1446716936126;
	Thu, 05 Nov 2015 01:48:56 -0800 (PST)
Received: by 10.202.209.84 with HTTP; Thu, 5 Nov 2015 01:48:56 -0800 (PST)
In-Reply-To: <CAEaD8JP8LmvJWk3GSyt7GUNSF0=h+Uj-L9TQ3UGmizSzmm7eNA@mail.gmail.com>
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
Date: Thu, 5 Nov 2015 17:48:56 +0800
Message-ID: <CADyBb7thK3=wCXahFvdbLA4yYtpULOW8qC=3progzxUjRorvgg@mail.gmail.com>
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
X-List-Received-Date: Thu, 05 Nov 2015 09:49:00 -0000

Hi Vladimir

On 5 November 2015 at 17:45, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
> Le 5 nov. 2015 9:51 AM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit :
>>
>> Hi Vladimir
>>
>> Please correct me :-)
>> Can I do this :
>>
>> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
>> index 2ef10d1..ea5831f 100644
>> --- a/grub-core/Makefile.core.def
>> +++ b/grub-core/Makefile.core.def
>> @@ -1665,7 +1665,6 @@ module =3D {
>>    ia64_efi =3D loader/ia64/efi/linux.c;
>>    arm =3D loader/arm/linux.c;
>>    arm64 =3D loader/arm64/linux.c;
>> -  fdt =3D lib/fdt.c;
>>    common =3D loader/linux.c;
>>    common =3D lib/cmdline.c;
>>    enable =3D noemu;
>> @@ -1674,7 +1673,9 @@ module =3D {
>>  module =3D {
>>    name =3D fdt;
>>    arm64 =3D loader/arm64/fdt.c;
>> -  enable =3D arm64;
>> +  arm =3D loader/arm/fdt.c;
> Where does this file come from?
>

that is the file I am working on

i just tried to let you know my thought.

Is this way Ok for you? Please correct me if I misunderstand you


>
>> +  common =3D lib/fdt.c;
>> +  enable =3D fdt;
>>  };
>>
>>  module =3D {
>>
>> On 4 November 2015 at 19:16, Vladimir 'phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>> >
>> > Le 4 nov. 2015 12:12 PM, "Vladimir 'phcoder' Serbinenko"
>> > <phcoder@gmail.com>
>> > a =C3=A9crit :
>> >>
>> >>
>> >> Le 4 nov. 2015 12:09 PM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9crit :
>> >> >
>> >> >  Hi Vladimir,
>> >> >
>> >> > On 4 November 2015 at 19:06, Fu Wei <fu.wei@linaro.org> wrote:
>> >> > > Hi Vladimir,
>> >> > >
>> >> > > On 4 November 2015 at 18:47, Vladimir 'phcoder' Serbinenko
>> >> > > <phcoder@gmail.com> wrote:
>> >> > >>
>> >> > >> Le 4 nov. 2015 10:48 AM, "Fu Wei" <fu.wei@linaro.org> a =C3=A9cr=
it :
>> >> > >>>
>> >> > >>> Hi Vladimir,
>> >> > >>>
>> >> > >>> Great thanks for your help :-)
>> >> > >>>
>> >> > >>>
>> >> > >>> On 4 November 2015 at 02:07, Vladimir 'phcoder' Serbinenko
>> >> > >>> <phcoder@gmail.com> wrote:
>> >> > >>> >
>> >> > >>> > Le 3 nov. 2015 9:56 AM, <fu.wei@linaro.org> a =C3=A9crit :
>> >> > >>> >>
>> >> > >>> >> From: Fu Wei <fu.wei@linaro.org>
>> >> > >>> >>
>> >> > >>> >> This patch goes with commit:
>> >> > >>> >> 4d0cb755387d6f109b901386ed4d3d475df239fe
>> >> > >>> >>  arm64: Move FDT functions to separate module
>> >> > >>> >>
>> >> > >>> >> linux and xen_boot modules can't work without this patch.
>> >> > >>> >>
>> >> > >>> >> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>> >> > >>> >> ---
>> >> > >>> >>  grub-core/Makefile.core.def  | 1 +
>> >> > >>> >>  grub-core/loader/arm64/fdt.c | 5 +++++
>> >> > >>> >>  2 files changed, 6 insertions(+)
>> >> > >>> >>
>> >> > >>> >> diff --git a/grub-core/Makefile.core.def
>> >> > >>> >> b/grub-core/Makefile.core.def
>> >> > >>> >> index 2ef10d1..3ea4e49 100644
>> >> > >>> >> --- a/grub-core/Makefile.core.def
>> >> > >>> >> +++ b/grub-core/Makefile.core.def
>> >> > >>> >> @@ -1674,6 +1674,7 @@ module =3D {
>> >> > >>> >>  module =3D {
>> >> > >>> >>    name =3D fdt;
>> >> > >>> >>    arm64 =3D loader/arm64/fdt.c;
>> >> > >>> >> +  fdt =3D lib/fdt.c;
>> >> > >>> >>    enable =3D arm64;
>> >> > >>> >>  };
>> >> > >>> >>
>> >> > >>> > Please don't add same file to 2 different modules. Remove it
>> >> > >>> > from
>> >> > >>> > Linux
>> >> > >>> > module
>> >> > >>>
>> >> > >>> AFAIK, for now , only arm and arm64 are using lib/fdt.c
>> >> > >>> So please allow me to separate all the fdt code from
>> >> > >>> loader/arm/linux.c; just like arm64.
>> >> > >>>
>> >> > >> I don't think it's necessary at this point. Is xen_boot going to
>> >> > >> be
>> >> > >> available for 32-bit arm as well?
>> >> >
>> >> > And I would like to help to sort out the code for your new fdt modu=
le
>> >> > , If you don't mind.
>> >> >
>> >> > But according to my tests, I think we need "fdt =3D lib/fdt.c;" in
>> >> > module. If we don't separate fdt code from arm, we also need "fdt =
=3D
>> >> > lib/fdt.c;" in linux module.
>> >> >
>> >> > Please correct me if I misunderstand something, thanks
>> >> >
>> >> We need arm =3D lib/fdt.c in linux if we don't restructure. There is =
no
>> >> reason to include lib/fdt.c in 2 different modules on arm64. Fdt in
>> >> first
>> >> part just mean arm and arm64 in this context
>> >>
>> > As an alternative: enable fdt module on all fdt platforms (enable =3D =
fdt)
>> > and
>> > put lib/fdt.c
>> >
>> >> > >>> This patch may become a patchset :-)
>> >> > >>>
>> >> > >>> >> diff --git a/grub-core/loader/arm64/fdt.c
>> >> > >>> >> b/grub-core/loader/arm64/fdt.c
>> >> > >>> >> index 5202c14..d160ca0 100644
>> >> > >>> >> --- a/grub-core/loader/arm64/fdt.c
>> >> > >>> >> +++ b/grub-core/loader/arm64/fdt.c
>> >> > >>> >> @@ -25,6 +25,10 @@
>> >> > >>> >>  #include <grub/file.h>
>> >> > >>> >>  #include <grub/efi/efi.h>
>> >> > >>> >>
>> >> > >>> >> +GRUB_MOD_LICENSE ("GPLv3+");
>> >> > >>> >> +
>> >> > >>> >> +static grub_dl_t my_mod;
>> >> > >>> >> +
>> >> > >>> > What's the reason for my_mod?
>> >> > >>>
>> >> > >>> this is for grub_dl_unref and grub_dl_ref. but I forgot to chec=
k
>> >> > >>> this
>> >> > >>> again for this, sorry,
>> >> > >>> will add this later
>> >> > >>>
>> >> > >> Forget dl_ref and dl_unref. Linux module having a function
>> >> > >> reference
>> >> > >> is
>> >> > >> already good enough
>> >> > >>> >>  static void *loaded_fdt;
>> >> > >>> >>  static void *fdt;
>> >> > >>> >>
>> >> > >>> >> @@ -177,6 +181,7 @@ GRUB_MOD_INIT (fdt)
>> >> > >>> >>    cmd_devicetree =3D
>> >> > >>> >>      grub_register_command ("devicetree", grub_cmd_devicetre=
e,
>> >> > >>> >> 0,
>> >> > >>> >>                            N_("Load DTB file."));
>> >> > >>> >> +  my_mod =3D mod;
>> >> > >>> >>  }
>> >> > >>> >>
>> >> > >>> >>  GRUB_MOD_FINI (fdt)
>> >> > >>> >> --
>> >> > >>> >> 2.4.3
>> >> > >>> >>
>> >> > >>>
>> >> > >>>
>> >> > >>>
>> >> > >>> --
>> >> > >>> Best regards,
>> >> > >>>
>> >> > >>> Fu Wei
>> >> > >>> Software Engineer
>> >> > >>> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>> >> > >>> Ph: +86 21 61221326(direct)
>> >> > >>> Ph: +86 186 2020 4684 (mobile)
>> >> > >>> Room 1512, Regus One Corporate Avenue,Level 15,
>> >> > >>> One Corporate Avenue,222 Hubin Road,Huangpu District,
>> >> > >>> Shanghai,China 200021
>> >> > >
>> >> > >
>> >> > >
>> >> > > --
>> >> > > Best regards,
>> >> > >
>> >> > > Fu Wei
>> >> > > Software Engineer
>> >> > > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>> >> > > Ph: +86 21 61221326(direct)
>> >> > > Ph: +86 186 2020 4684 (mobile)
>> >> > > Room 1512, Regus One Corporate Avenue,Level 15,
>> >> > > One Corporate Avenue,222 Hubin Road,Huangpu District,
>> >> > > Shanghai,China 200021
>> >> >
>> >> >
>> >> >
>> >> > --
>> >> > Best regards,
>> >> >
>> >> > Fu Wei
>> >> > Software Engineer
>> >> > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>> >> > Ph: +86 21 61221326(direct)
>> >> > Ph: +86 186 2020 4684 (mobile)
>> >> > Room 1512, Regus One Corporate Avenue,Level 15,
>> >> > One Corporate Avenue,222 Hubin Road,Huangpu District,
>> >> > Shanghai,China 200021
>>
>>
>>
>> --
>> Best regards,
>>
>> Fu Wei
>> Software Engineer
>> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>> Ph: +86 21 61221326(direct)
>> Ph: +86 186 2020 4684 (mobile)
>> Room 1512, Regus One Corporate Avenue,Level 15,
>> One Corporate Avenue,222 Hubin Road,Huangpu District,
>> Shanghai,China 200021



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

