Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cXMTD-0004fW-Qk
	for mharc-grub-devel@gnu.org; Sat, 28 Jan 2017 01:26:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40422)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cXMTB-0004aB-7B
	for grub-devel@gnu.org; Sat, 28 Jan 2017 01:26:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cXMT8-0001ur-2M
	for grub-devel@gnu.org; Sat, 28 Jan 2017 01:26:41 -0500
Received: from mail-lf0-x234.google.com ([2a00:1450:4010:c07::234]:33523)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cXMT7-0001uF-Qi
	for grub-devel@gnu.org; Sat, 28 Jan 2017 01:26:38 -0500
Received: by mail-lf0-x234.google.com with SMTP id x1so85400491lff.0
	for <grub-devel@gnu.org>; Fri, 27 Jan 2017 22:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-transfer-encoding;
	bh=JVa9IaLtg5CEZde7vPWgerMpcPYpOZQcoYYH/p5q8m4=;
	b=dx4xCxz7yeeZ30ZUV8W+KargchYptjVMBsPwAgAppoglQZ9xdF4efDFiTah1dxM1Bz
	hq1VLF/Bsu2YEHJRvHO3Rm0kIv2HR9PggncRBZIVlSfyhwf7yy9DylVfMOA1AWZn5OHa
	osUJrcwh6wKNMoGTBwzBni9PPCT/IYR0lmr+fd5/xcNFpU5AJLp9VVThB9fOqbXUdICl
	+zfyZqlJ3K9tQs/7I1gbwD9gUBN/YNNLuyIYMRtIjSXlOTWv9S/5r6OYeSe6RiHcAqEL
	fOBZuqrNgOGc4fXsR/+nPJ7Pf99hU+IOU5SkzZ2emIoQ7xnuefuk79OCqfhA1WCoqVnr
	PmBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-transfer-encoding;
	bh=JVa9IaLtg5CEZde7vPWgerMpcPYpOZQcoYYH/p5q8m4=;
	b=snE8AfmSt212Fy7fElS6MUkY/H2RvEq0sKlb/P55pbH+MO5Ik6EjcmLBur5zUOKluY
	ZxwHKqUODk9N10czDnKbUMEhiHkB4rQFCMdJzmk6Zl+aHqXYMX5eVQpAZdoJ1u5s4Bxn
	eNADTQ57QqPnQtK2wZOaK0ggXD9h3rDxCgrF4/XJB4AcW+2CuVGzMIuEMwZe+b+GO3Zp
	mb0I0DwH1MzXGiInO+bvtCn+Yh1buwSzExO1ykmC1VBLoYSKDAZeCRX/i98D+ZSgJBvY
	mUqOj0NMPyVXRmzYIpNlV8V3anlCQ0+hcM5KfcjHVcvZvVgj0/xDOfL8ElCzieEVHgP7
	tNuQ==
X-Gm-Message-State: AIkVDXKiG//Eo6UHXRtcQEjGtx/qEvRN1ZJ5AQwui6mMeA4akH07QKGoZaPd1+eUhJycLw==
X-Received: by 10.46.84.74 with SMTP id y10mr4516684ljd.40.1485584794634;
	Fri, 27 Jan 2017 22:26:34 -0800 (PST)
Received: from [192.168.1.3] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129]) by smtp.gmail.com with ESMTPSA id
	s10sm1851659lja.18.2017.01.27.22.26.33 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 27 Jan 2017 22:26:34 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Disable movw/movt with clang
Message-ID: <b1cfb54c-3039-001e-4e3e-5c105166a5da@gmail.com>
Date: Sat, 28 Jan 2017 09:26:33 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::234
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
X-List-Received-Date: Sat, 28 Jan 2017 06:26:42 -0000

> diff --git a/configure.ac b/configure.ac
> index 4e980c5..ab7fa92 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1152,6 +1152,16 @@ if test "$target_cpu"-"$platform" = x86_64-efi; then
>  fi
>  
>  if test "x$target_cpu" = xarm; then
> +  AC_CACHE_CHECK([whether option -mllvm -arm-use-movt=0 works], grub_cv_cc_mllvm_arm_use_movt, [
> +    CPPFLAGS="$TARGET_CPPFLAGS -mllvm -arm-use-movt=0 -Werror"
> +    AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> +                     [grub_cv_cc_mllvm_arm_use_movt=yes],
> +                     [grub_cv_cc_mllvm_arm_use_movt=no])
> +  ])
> +  if test "x$grub_cv_cc_mllvm_arm_use_movt" = xyes; then
> +    # A trick so that clang doesn't see it on link stage
> +    TARGET_CPPFLAGS="$TARGET_CPPFLAGS -mllvm -arm-use-movt=0"
> +  fi
>    AC_CACHE_CHECK([whether option -mlong-calls works], grub_cv_cc_mlong_calls, [
>      CFLAGS="$TARGET_CFLAGS -mlong-calls -Werror"
>      AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],

Is this option supported by all clang versions? What should we do if
this is *not* supported? As far as I understand commit message this
leads to broken code?

Is "-mllvm -arm-use-movt=0" different from "-mno-movt" which appears to
be "official" way to disable it?

