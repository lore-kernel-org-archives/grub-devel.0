Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c4pnG-0006FL-AF
	for mharc-grub-devel@gnu.org; Thu, 10 Nov 2016 08:53:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54108)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c4pnD-0006D6-Kd
	for grub-devel@gnu.org; Thu, 10 Nov 2016 08:53:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c4pnC-0008CY-1I
	for grub-devel@gnu.org; Thu, 10 Nov 2016 08:53:27 -0500
Received: from mail-qt0-x235.google.com ([2607:f8b0:400d:c0d::235]:36692)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c4pnB-0008C4-Qg
	for grub-devel@gnu.org; Thu, 10 Nov 2016 08:53:25 -0500
Received: by mail-qt0-x235.google.com with SMTP id w33so146474626qtc.3
	for <grub-devel@gnu.org>; Thu, 10 Nov 2016 05:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=Rv1uRL5C5LRS0kXmdvhWFud0FEvb6muNdp0Y3f2jNr8=;
	b=hjLZJG8WipFJ/YMN1ThZ4YBOBAoISt5HJZ3JSPLawYsRE0wlJxKh3D8qVYzCKin4zN
	5iCWMR+LDEMsvX0l89qTi+Ey2xKW7U+XLc9oBWXe6kl69Lih+qZOrpM5qE/u5e+OZmJ4
	HS4nLzKCP+c5axG6U+yzU7yUks92wJNLr6M5tA7enzwGRFFAfGEv54NFLJjN2ZjWyXIv
	bLvacByw4P1bMfACMNxEQyFdTluFzmxVr19aK/W/IC5jkzKWKINedrZe02jyCU9ZRlRj
	VCcrFJExzk14urG7dGiyshDwzl24QSoNwPzr4BUksZg8xcXRK0024MdHmJUN5A8rSCy1
	h+5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=Rv1uRL5C5LRS0kXmdvhWFud0FEvb6muNdp0Y3f2jNr8=;
	b=M8l+gSAzS475dLPtd3VgOcSMVednOCBr5BLYHvsFVArQqRO8wmRu+tKRzROrUEczPq
	cZ8grbFJnH0HISE1+rRvRuTnP3ecc5+/7PxwYV/J/k2ciyLP1X20LNkChx238+uG4xjD
	u9yo1f9Ci+nhYPea7kRvlN9maYBD+TpQrE4Dfx0Gxi7UA8VvT6Cgmxp7iLSLttO6wKUL
	hldotmKsNw3OHw76jPsJpHqmXK7TF9SLWmpEVQ+5F9O13JJVfQGVSlLBAiER03ASt978
	m+E1b2wo+bq3zb59nEEeP+V0D9aW8DoP0+VZjrYxRdAM6VwUjfDw3KvPwYssRfciChTc
	lB9Q==
X-Gm-Message-State: ABUngvfvHpJtBZN2DWKSPKqzaffWWtCY6aBXSh30VdWrV4jmXI2zebY1ldaJhHE+F2qP9YBZXvWn0qidASYo1Q==
X-Received: by 10.237.55.129 with SMTP id j1mr5847209qtb.133.1478786003862;
	Thu, 10 Nov 2016 05:53:23 -0800 (PST)
MIME-Version: 1.0
Received: by 10.237.55.67 with HTTP; Thu, 10 Nov 2016 05:53:23 -0800 (PST)
In-Reply-To: <20161109215200.mjtlexywyfnctqz4@raspberrypi-2.musicnaut.iki.fi>
References: <20161108222359.mf2wanxahhajfwjh@raspberrypi-2.musicnaut.iki.fi>
	<20161109184654.GA30214@router-fw-old.local.net-space.pl>
	<20161109215200.mjtlexywyfnctqz4@raspberrypi-2.musicnaut.iki.fi>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Thu, 10 Nov 2016 16:53:23 +0300
Message-ID: <CAA91j0URv_T8k39D-Z45ZdScvrwBE35_enJvioHU43acqc28uQ@mail.gmail.com>
Subject: Re: powerpc-ieee1275 and grub-mkfont dependency
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c0d::235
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
X-List-Received-Date: Thu, 10 Nov 2016 13:53:28 -0000

I do not like it, sorry. If this platform supports framebuffer we
should build grub with framebuffer. If you do not (want to) use it -
fine, nobody forces you to do it. But on this path we get
proliferation of slightly different incompatible binaries in the wild.

On Thu, Nov 10, 2016 at 12:52 AM, Aaro Koskinen <aaro.koskinen@iki.fi> wrote:
> Hi,
>
> On Wed, Nov 09, 2016 at 07:46:54PM +0100, Daniel Kiper wrote:
>> On Wed, Nov 09, 2016 at 12:23:59AM +0200, Aaro Koskinen wrote:
>> > When upgrading from 2.00 to 2.02~beta3, I noticed that on powerpc it's
>> > no longer possible to build with --disable-grub-mkfont: ./configure
>> > forces it and complains about missing fontconfig etc.
>> >
>> > However, when I delete those checks from the configure script, I'm able
>> > to build and install a working bootloader for my G4 & G5 Macs (with the
>> > same functionality as with 2.00, using either OF console or serial).
>> >
>> > So I think those configure checks should be relaxed. I think it's overkill
>> > to require fontconfig etc. stuff just to build a serial console bootloader
>> > for G5 server.
>>
>> No problem. Could you send us a fix for this issue?
>
> I'm using the below patch.
>
> A.
>
> ---8<---
>
> From beb8ca2c32e1720686a476b61d492ad2b5ed2c3a Mon Sep 17 00:00:00 2001
> From: Aaro Koskinen <aaro.koskinen@iki.fi>
> Date: Wed, 9 Nov 2016 23:26:43 +0200
> Subject: [PATCH] configure.ac: don't require build time grub-mkfont on
>  powerpc-ieee1275
>
> Don't require build time grub-mkfont on powerpc-ieee1275.
>
> Signed-off-by: Aaro Koskinen <aaro.koskinen@iki.fi>
> ---
>  configure.ac | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/configure.ac b/configure.ac
> index 9ddfc53..3d25510 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1555,11 +1555,11 @@ if test x"$grub_build_mkfont_excuse" = x ; then
>  else
>    enable_build_grub_mkfont=no
>  fi
> -if test x"$enable_build_grub_mkfont" = xno && ( test "x$platform" = xqemu || test "x$platform" = xloongson || test "x$platform" = xqemu_mips || test "x$target_cpu"-"$platform" = xpowerpc-ieee1275 || test "x$platform" = xcoreboot ); then
> +if test x"$enable_build_grub_mkfont" = xno && ( test "x$platform" = xqemu || test "x$platform" = xloongson || test "x$platform" = xqemu_mips || test "x$platform" = xcoreboot ); then
>    if test x"$grub_build_mkfont_excuse" = x ; then
> -    AC_MSG_ERROR([qemu, powerpc-ieee1275, coreboot and loongson ports needs build-time grub-mkfont])
> +    AC_MSG_ERROR([qemu, coreboot and loongson ports need build-time grub-mkfont])
>    else
> -    AC_MSG_ERROR([qemu, powerpc-ieee1275, coreboot and loongson ports needs build-time grub-mkfont ($grub_build_mkfont_excuse)])
> +    AC_MSG_ERROR([qemu, coreboot and loongson ports need build-time grub-mkfont ($grub_build_mkfont_excuse)])
>    fi
>  fi
>
> @@ -1629,11 +1629,11 @@ if test x"$enable_build_grub_mkfont" = xno ; then
>    FONT_SOURCE=
>  fi
>
> -if test "x$FONT_SOURCE" = x && ( test "x$platform" = xqemu || test "x$platform" = xloongson || test "x$platform" = xqemu_mips || test "x$target_cpu"-"$platform" = xpowerpc-ieee1275 || test "x$platform" = xcoreboot ); then
> +if test "x$FONT_SOURCE" = x && ( test "x$platform" = xqemu || test "x$platform" = xloongson || test "x$platform" = xqemu_mips || test "x$platform" = xcoreboot ); then
>    if test x"$grub_build_mkfont_excuse" = x ; then
> -    AC_MSG_ERROR([qemu, powerpc-ieee1275, coreboot and loongson ports need unifont])
> +    AC_MSG_ERROR([qemu, coreboot and loongson ports need unifont])
>    else
> -    AC_MSG_ERROR([qemu, powerpc-ieee1275, coreboot and loongson ports need unifont ($grub_build_mkfont_excuse)])
> +    AC_MSG_ERROR([qemu, coreboot and loongson ports need unifont ($grub_build_mkfont_excuse)])
>    fi
>  fi
>
> --
> 2.9.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

