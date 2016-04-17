Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1arqa9-0007ea-JD
	for mharc-grub-devel@gnu.org; Sun, 17 Apr 2016 13:34:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46796)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1arqa7-0007bv-Eg
	for grub-devel@gnu.org; Sun, 17 Apr 2016 13:34:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1arqa3-0004gz-C8
	for grub-devel@gnu.org; Sun, 17 Apr 2016 13:33:59 -0400
Received: from mail-lf0-x233.google.com ([2a00:1450:4010:c07::233]:32862)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1arqa2-0004gj-Vv
	for grub-devel@gnu.org; Sun, 17 Apr 2016 13:33:55 -0400
Received: by mail-lf0-x233.google.com with SMTP id e190so194067686lfe.0
	for <grub-devel@gnu.org>; Sun, 17 Apr 2016 10:33:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=sDe212a6upJMr4Qr3ATIkFEyApJACywY4RptEkNGe3I=;
	b=o8231Gm7hUEtOZEIhb9u7Z71ZH96x0Cnp6tVBRaA8J6zYS3WcEvOm54Jr0e40uWp/t
	yyEIYVGOUXu0NDvXGeVUMIb0xRpzRzWfI3wr2gU2KUDav3pB/ni4yMcw5+7pajqahDz4
	Jas89QKXNgGbfq5YqXciEFoGvnRSxiKTmMDXxsLpIEWWcEYn2QPT8NX/UoFKK/+jtyVi
	Tt1v4fLnaxBDEtQ0R212E0CH6GWpxDheR0z8zvgk4Wlh8aLZs76n5XBQxVGnPR33m9W7
	GjhM3VzXrWAbZQs2MZbASMHysIrTDQNKEI5ydhD/Js2u1NHVIqkyN493R2zp9Yd0E9B6
	6bzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=sDe212a6upJMr4Qr3ATIkFEyApJACywY4RptEkNGe3I=;
	b=dnRcJgCm1RslRXEoq+K5s8bEmbMBBTEaE2JHzz/v8uOjOOa99ZC+7Mj/14pNEVl6Dh
	dSC9aaSx7vQdGWg0EngbMbMJto0CpAa2ufyGYroHfaNuK9Vmhw+/CJcLNL/VzgUZEEOg
	8zgYOFt4etHnev85+HbJHFTHIMnJfeyMPURhADvs8a7LZpWIvCMYU5R5M+iSh8Zv+KuQ
	o2gSkW996Uo8EUocdoCanZ8d26nQF5HXuSrqrPewxj25eqQi+m+MHmE62s2RnMar2Q4H
	A6PJuagxBGEUVfd46wL8jpVAGCUiElSuwJZ7x0GeeF65dB9Bpwmm+hy0KvKDi3ykRtbw
	x5Ig==
X-Gm-Message-State: AOPr4FXTvAPuhhBzABUop+zYH0Fwp3Wtp/ohAcyGBGFwzWnVzHT20icigNCAvcWlkQtB6g==
X-Received: by 10.112.35.162 with SMTP id i2mr9944626lbj.13.1460914434201;
	Sun, 17 Apr 2016 10:33:54 -0700 (PDT)
Received: from [192.168.1.42] (ppp109-252-90-50.pppoe.spdop.ru.
	[109.252.90.50]) by smtp.gmail.com with ESMTPSA id
	mt4sm7658039lbc.31.2016.04.17.10.33.52 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 17 Apr 2016 10:33:52 -0700 (PDT)
Subject: Re: [PATCH] build: Use AC_HEADER_MAJOR to find device macros
To: grub-devel@gnu.org
References: <1460842498-23914-1-git-send-email-floppym@gentoo.org>
	<571324C3.7080605@gmail.com>
	<CAJ0EP42MozJ=MBOPiht_bN78AF3xaK1=X9JZUhykGZYiw_ZSeg@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <5713C900.8070007@gmail.com>
Date: Sun, 17 Apr 2016 20:33:52 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.6.0
MIME-Version: 1.0
In-Reply-To: <CAJ0EP42MozJ=MBOPiht_bN78AF3xaK1=X9JZUhykGZYiw_ZSeg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::233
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
X-List-Received-Date: Sun, 17 Apr 2016 17:34:01 -0000

17.04.2016 18:28, Mike Gilbert пишет:
> On Sun, Apr 17, 2016 at 1:53 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>> 17.04.2016 00:34, Mike Gilbert пишет:
>>> Depending on the OS/libc, device macros may be found in 3 places:
>>>
>>
>> Mentioning OS and libc versions that have problem would be helpful.
>>
> 
> I am really only familiar with glibc, though I believe BSD and Sun use
> sys/mkdev.h?
> 
>>> sys/types.h
>>> sys/mkdev.h
>>> sys/sysmacros.h
>>>
>>> glibc currenctly defines the major/minor/makedev macros in sys/sysmacros.h
>>> and includes this from sys/types.h. Based on mailing list discussion,
>>> this may be removed from sys/types.h in a future glibc release.
>>> ---
>>>  configure.ac                         | 3 ++-
>>>  grub-core/osdep/devmapper/getroot.c  | 6 ++++++
>>>  grub-core/osdep/devmapper/hostdisk.c | 5 +++++
>>>  grub-core/osdep/linux/getroot.c      | 6 ++++++
>>
>> All those files are linux only. Do you mean there are some linux flavors
>> that have these definitions in non-standard place? Could you name them?
>>
> 
> As I mentioned, in a future release, glibc may remove #include
> <sys/sysmacros.h> from sys/types.h. This would provide preventing
> naming conflicts in programs that have variables named like "major"
> and indirectly include sys/types.h. This is currently up for
> discussion upstream.
> 
> https://sourceware.org/ml/libc-alpha/2015-11/msg00253.html
> 
> https://sourceware.org/ml/libc-alpha/2015-12/msg00612.html
> 

Then your commit message is misleading. It is not found in 3 places, it
is found in 2 places, one of which is pulled in by default currently.

> If you would prefer to wait until a commit lands in glibc, I
> understand. We have been doing some testing in Gentoo to see how many
> things will break (it's a lot!). I just thought I would submit this
> now since the check is fairly harmless and would future-proof the code
> either way.

I'm fine with it actually (it should not break anything) but could you
please clean up commit message, mention that problem will be caused by
removal of sys/sysmacros.h default inclusion in glibc and add reference
to above discussion. Given release cycle of grub it probably make sense
to include it in 2.02.

> 
>>>  grub-core/osdep/unix/getroot.c       | 4 +++-
>>>  5 files changed, 22 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/configure.ac b/configure.ac
>>> index 57e1713..9ddfc53 100644
>>> --- a/configure.ac
>>> +++ b/configure.ac
>>> @@ -388,7 +388,8 @@ fi
>>>
>>>  # Check for functions and headers.
>>>  AC_CHECK_FUNCS(posix_memalign memalign getextmntent)
>>> -AC_CHECK_HEADERS(sys/param.h sys/mount.h sys/mnttab.h sys/mkdev.h limits.h)
>>> +AC_CHECK_HEADERS(sys/param.h sys/mount.h sys/mnttab.h limits.h)
>>> +AC_HEADER_MAJOR
>>>
>>>  AC_CHECK_MEMBERS([struct statfs.f_fstypename],,,[$ac_includes_default
>>>  #include <sys/param.h>
>>> diff --git a/grub-core/osdep/devmapper/getroot.c b/grub-core/osdep/devmapper/getroot.c
>>> index 05eda50..72e5582 100644
>>> --- a/grub-core/osdep/devmapper/getroot.c
>>> +++ b/grub-core/osdep/devmapper/getroot.c
>>> @@ -40,6 +40,12 @@
>>>  #include <limits.h>
>>>  #endif
>>>
>>> +#if defined(MAJOR_IN_MKDEV)
>>> +#include <sys/mkdev.h>
>>> +#elif defined(MAJOR_IN_SYSMACROS)
>>> +#include <sys/sysmacros.h>
>>> +#endif
>>> +
>>>  #include <libdevmapper.h>
>>>
>>>  #include <grub/types.h>
>>> diff --git a/grub-core/osdep/devmapper/hostdisk.c b/grub-core/osdep/devmapper/hostdisk.c
>>> index 19c1101..a697bcb 100644
>>> --- a/grub-core/osdep/devmapper/hostdisk.c
>>> +++ b/grub-core/osdep/devmapper/hostdisk.c
>>> @@ -24,6 +24,11 @@
>>>  #include <errno.h>
>>>  #include <limits.h>
>>>
>>> +#if defined(MAJOR_IN_MKDEV)
>>> +#include <sys/mkdev.h>
>>> +#elif defined(MAJOR_IN_SYSMACROS)
>>> +#include <sys/sysmacros.h>
>>> +#endif
>>>
>>>  #ifdef HAVE_DEVICE_MAPPER
>>>  # include <libdevmapper.h>
>>> diff --git a/grub-core/osdep/linux/getroot.c b/grub-core/osdep/linux/getroot.c
>>> index 10480b6..09e7e6e 100644
>>> --- a/grub-core/osdep/linux/getroot.c
>>> +++ b/grub-core/osdep/linux/getroot.c
>>> @@ -35,6 +35,12 @@
>>>  #include <limits.h>
>>>  #endif
>>>
>>> +#if defined(MAJOR_IN_MKDEV)
>>> +#include <sys/mkdev.h>
>>> +#elif defined(MAJOR_IN_SYSMACROS)
>>> +#include <sys/sysmacros.h>
>>> +#endif
>>> +
>>>  #include <grub/types.h>
>>>  #include <sys/ioctl.h>         /* ioctl */
>>>  #include <sys/mount.h>
>>> diff --git a/grub-core/osdep/unix/getroot.c b/grub-core/osdep/unix/getroot.c
>>> index 1079a91..4bf37b0 100644
>>> --- a/grub-core/osdep/unix/getroot.c
>>> +++ b/grub-core/osdep/unix/getroot.c
>>> @@ -51,8 +51,10 @@
>>>  #endif
>>>
>>>  #include <sys/types.h>
>>> -#if defined(HAVE_SYS_MKDEV_H)
>>> +#if defined(MAJOR_IN_MKDEV)
>>>  #include <sys/mkdev.h>
>>> +#elif defined(MAJOR_IN_SYSMACROS)
>>> +#include <sys/sysmacros.h>
>>>  #endif
>>>
>>
>> The names are really misleading. All that this macro checks for is
>> whether these headers are present, so it is entirely equivalent to
>> AC_CHECK_HEADERS([sys/mkdev.h sys/sysmacros.h]). Which returns us to the
>> question which systems have sys/sysmacros.h :)
>>
> 
> The macro has existed for over 20 years. I can't say why it was named that way.
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


