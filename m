Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwpGo-0000jB-3u
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 09:24:14 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45689)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dann.frazier@canonical.com>) id 1gwpGl-0000g8-KA
	for grub-devel@gnu.org; Thu, 21 Feb 2019 09:24:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dann.frazier@canonical.com>) id 1gwpGk-0007k9-Ep
	for grub-devel@gnu.org; Thu, 21 Feb 2019 09:24:11 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:36961)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <dann.frazier@canonical.com>)
	id 1gwpGk-0007id-8T
	for grub-devel@gnu.org; Thu, 21 Feb 2019 09:24:10 -0500
Received: from mail-ot1-f70.google.com ([209.85.210.70])
	by youngberry.canonical.com with esmtps
	(TLS1.0:RSA_AES_128_CBC_SHA1:16) (Exim 4.76)
	(envelope-from <dann.frazier@canonical.com>) id 1gwpGi-0003gc-Gt
	for grub-devel@gnu.org; Thu, 21 Feb 2019 14:24:08 +0000
Received: by mail-ot1-f70.google.com with SMTP id l8so22830567otp.11
	for <grub-devel@gnu.org>; Thu, 21 Feb 2019 06:24:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=GKpdUZ8BjUWcTb1wnYO3sj6s07DGYX3d6I/+8TIAZdQ=;
	b=PNBRdKwMsGeM+9GThxcqOkZcoUz+GZIqjGx3nfGuACB8Our+EeARQGQo3SajiTQPqy
	p1qkWf5NcvIQ4SQ098of3rErlrVJm73lRA+jr5HvbOqZByWXJ08MElMQoOWzVz+glf/F
	7OZlP7RwO46JUSvEQe3hwn2TwgAJSOZDJidW/Byl32EuMl7yTnB/uFgPGndBdFcCg+KB
	SZUUjIqCQlt+Ns21R9qtjDsA7tzZxNNMxQEV0C9cyAo/Q7OneKHM/vq4YL7K/2zD7coK
	Jy512xbtT0qRYKauI+tlYmY7hPA2u4mGjgCSi6N2cxDQzv7FRudv6IEUh7SkT/KVeF4G
	lsJg==
X-Gm-Message-State: AHQUAuZHCMF9J0UOFzX7H06SwhoSaL+IPPCu1/Lts+N6rqq4+vmXqpsJ
	4JbT2+d+WxMvRUTH+4+DvBMjW7hmjTrOLEPnbFlT3M+qscNOnf4CnjWbmi4WJ736E9BdYXg5JnN
	4I73i2BZ3BTKE8VfJgzgvUFiLqm45aSCJUN1QdjqA2z9/
X-Received: by 2002:aca:3c83:: with SMTP id j125mr9724317oia.34.1550759047256; 
	Thu, 21 Feb 2019 06:24:07 -0800 (PST)
X-Google-Smtp-Source: AHgI3IYmVs4sVnFcA+bYiynweCOvIaCoWe5qo2V2olFKvr10Uaiy2nxqqzrguFebIaUysYZ+3Aj8B1jd4Z5jv5iRnSc=
X-Received: by 2002:aca:3c83:: with SMTP id j125mr9724294oia.34.1550759046825; 
	Thu, 21 Feb 2019 06:24:06 -0800 (PST)
MIME-Version: 1.0
References: <20190211024234.6975-1-93sam@debian.org>
	<20190221114110.z5nm5zhoyr3q5ngh@bivouac.eciton.net>
In-Reply-To: <20190221114110.z5nm5zhoyr3q5ngh@bivouac.eciton.net>
From: dann frazier <dann.frazier@canonical.com>
Date: Thu, 21 Feb 2019 15:23:55 +0100
Message-ID: <CALdTtnvcoCnkmdeK70_d4FHNWzDRshUuE+q8afUKBQwui-jfqQ@mail.gmail.com>
Subject: Re: [PATCH] grub-install: check for arm-efi as a default target
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Steve McIntyre <93sam@debian.org>, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 91.189.89.112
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
X-List-Received-Date: Thu, 21 Feb 2019 14:24:12 -0000

On Thu, Feb 21, 2019 at 12:42 PM Leif Lindholm <leif.lindholm@linaro.org> wrote:
>
> Hi Steve,
>
> On Mon, Feb 11, 2019 at 02:42:34AM +0000, Steve McIntyre wrote:
> > Much like on x86, we can work out if the system is running on top of
> > EFI firmware. If so, return "arm-efi". If not, fall back to
> > "arm-uboot" as previously.
>
> Right, this clearly needs a fix.
>
> > Heavily inspired by the existing code for x86.
>
> Mmm. I would much prefer if we could break out the efi test in a
> separate helper function. And clean it up while we're at it.

fyi, I made an attempt at this a while back:
http://lists.gnu.org/archive/html/grub-devel/2018-08/msg00082.html
http://lists.gnu.org/archive/html/grub-devel/2018-08/msg00081.html
http://lists.gnu.org/archive/html/grub-devel/2018-08/msg00083.html

  -dann

> > Signed-off-by: Steve McIntyre <93sam@debian.org>
> > ---
> >  grub-core/osdep/basic/platform.c |  6 ++++++
> >  grub-core/osdep/linux/platform.c | 24 ++++++++++++++++++++++++
> >  include/grub/util/install.h      |  3 +++
> >  util/grub-install.c              |  2 +-
> >  4 files changed, 34 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/osdep/basic/platform.c b/grub-core/osdep/basic/platform.c
> > index 4b5502aeb..a7dafd85a 100644
> > --- a/grub-core/osdep/basic/platform.c
> > +++ b/grub-core/osdep/basic/platform.c
> > @@ -19,6 +19,12 @@
> >  #include <grub/util/install.h>
> >
> >  const char *
> > +grub_install_get_default_arm_platform (void)
> > +{
> > +  return "arm-uboot";
> > +}
> > +
> > +const char *
> >  grub_install_get_default_x86_platform (void)
> >  {
> >    return "i386-pc";
> > diff --git a/grub-core/osdep/linux/platform.c b/grub-core/osdep/linux/platform.c
> > index 775b6c031..a3f9e9d28 100644
> > --- a/grub-core/osdep/linux/platform.c
> > +++ b/grub-core/osdep/linux/platform.c
> > @@ -98,6 +98,30 @@ read_platform_size (void)
> >  }
> >
> >  const char *
> > +grub_install_get_default_arm_platform (void)
> > +{
> > +  /*
> > +     On Linux, we need the efivars kernel modules.
> > +     If no EFI is available this module just does nothing
> > +     besides a small hello and if we detect efi we'll load it
> > +     anyway later. So it should be safe to
> > +     try to load it here.
> > +   */
> > +  grub_util_exec_redirect_all ((const char * []){ "modprobe", "efivars", NULL },
> > +                            NULL, NULL, "/dev/null");
>
> So, I guess this is a "safe" operation. But efivars isn't the
> interface that should be used these days - efivarfs is.
> The efivars library will always use efivarfs
> (mounted on /sys/firmware/efi/efivars) in preference to efivars
> (available through /sys/firmware/efi/vars).
>
> Since it's safe, we may leave it in for someone running bleeding edge
> grub on an ancient system, or just using a misconfigured kernel.
> But the comment is misleading. I would suggest changing it to
> something like:
>
>   /*
>       Linux uses efivarfs (mounted on /sys/firmware/efi/efivars)
>       to access the EFI variable store.
>       Some legacy systems may still use the deprecated efivars
>       interface (accessed through /sys/firmware/efi/vars).
>       Where both are present, libefivar will use the former in
>       preference, so attempting to load efivars will not interfere
>       with later operations.
>   */
>
> /
>     Leif
>
> > +  grub_util_info ("Looking for /sys/firmware/efi ..");
> > +  if (is_not_empty_directory ("/sys/firmware/efi"))
> > +    {
> > +      grub_util_info ("...found");
> > +      return "arm-efi";
> > +    }
> > +
> > +  grub_util_info ("... not found");
> > +  return "arm-uboot";
> > +}
> > +
> > +const char *
> >  grub_install_get_default_x86_platform (void)
> >  {
> >    /*
> > diff --git a/include/grub/util/install.h b/include/grub/util/install.h
> > index af2bf65d7..80a51fcb1 100644
> > --- a/include/grub/util/install.h
> > +++ b/include/grub/util/install.h
> > @@ -209,6 +209,9 @@ void
> >  grub_install_create_envblk_file (const char *name);
> >
> >  const char *
> > +grub_install_get_default_arm_platform (void);
> > +
> > +const char *
> >  grub_install_get_default_x86_platform (void);
> >
> >  int
> > diff --git a/util/grub-install.c b/util/grub-install.c
> > index 4a0a66168..1d68cc5bb 100644
> > --- a/util/grub-install.c
> > +++ b/util/grub-install.c
> > @@ -319,7 +319,7 @@ get_default_platform (void)
> >  #elif defined (__ia64__)
> >     return "ia64-efi";
> >  #elif defined (__arm__)
> > -   return "arm-uboot";
> > +   return grub_install_get_default_arm_platform ();
> >  #elif defined (__aarch64__)
> >     return "arm64-efi";
> >  #elif defined (__amd64__) || defined (__x86_64__) || defined (__i386__)
> > --
> > 2.11.0
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

