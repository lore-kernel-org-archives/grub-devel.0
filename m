Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8RCj-0005t2-MH
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 11:08:01 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50909)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8RCh-0005su-7A
	for grub-devel@gnu.org; Mon, 25 Mar 2019 11:08:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8RCf-0001LA-9Z
	for grub-devel@gnu.org; Mon, 25 Mar 2019 11:07:58 -0400
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:34847)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h8RCc-0001H8-IG
	for grub-devel@gnu.org; Mon, 25 Mar 2019 11:07:56 -0400
Received: by mail-ed1-x543.google.com with SMTP id s39so2341193edb.2
	for <grub-devel@gnu.org>; Mon, 25 Mar 2019 08:07:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=dzvv4qkgzwI5P3HMb9CyTpYZmMjWY0PsfJ4w3CDfLzI=;
	b=NDDC7UEut6iP8CPdQ8SGjtTbChjpDJKvf4f6hKZGsXQwc4cR6PizHbedddmcogAfK5
	LpIzSkYzAZd+9AB0uPjB2e+FIP21fsrGIhyES4JCnuUelJIZi5k3jmWYI4dW1955Pnj9
	gZG6FWIdCZz9NcKzxJVdIcCp4h/9HBikApXDiHBi7EV3Vrk7ieHq3tqFF5uy7wVC5rnt
	C0WpAY//b4h+kIvU5+DAuW2doPIdVxJpywVzPspDPOXJ9FlHBiDWK22HFzu33BY3sXDV
	903UGwisaEwuNoLS7/cYPA3xFPMlkdCQhAEjOmvtMeZz94LBsU8UDgYDI5lalv8lj8IX
	eyyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=dzvv4qkgzwI5P3HMb9CyTpYZmMjWY0PsfJ4w3CDfLzI=;
	b=jT4sgNu8pdknAxGDKB931dZJyscUvYK25HIfiACVVMbD0A4EaF7BVSYRxqXjiXXfMm
	afhdwTOrqshsTMCgTZ7fzH485lxmVQHtgtK9pMJD+KIB3d7QNgIFTRvq9GbDkjPVXb4r
	uhZi76soIXxucegEBqj/nsAn1R9ziUjdd5TDt5M7EK1k1GuoMoLhVLyaG3xYOu1F7djU
	2rKehrSU0/beJb8QH/AosKckDJ0AKVyK7ws4ZVBRL2otlibLftDGIeoG9Mf8G54xHp9l
	Yiy3UekO31Ecd1WkNUlgiYNIZIwDlbom6DgMEMmMLSnwaRCmAI7D3RwO4IDeQ2A45icD
	LlHA==
X-Gm-Message-State: APjAAAXeUjSjDiCjVjfnlR3xPX3LN8+NwkS+ODjG3TcK45rNo87JtT8S
	CzS4G//QHq15NwKbtLHcydWScvMCgqbaFbVbSS82rhII
X-Google-Smtp-Source: APXvYqwM3N2XzQaw12R2TUWAo6tCqaC3ThDESwZITQeg03DMlURPpqhoUSJOlhX86KQKictKxXvAGnuNcE4ngt6rsSg=
X-Received: by 2002:a50:a8a4:: with SMTP id k33mr16695485edc.261.1553526464038;
	Mon, 25 Mar 2019 08:07:44 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JM1TPctyjhdtFXC1ojOq4w30KmehdBJUetrFZSrh1HOsA@mail.gmail.com>
	<20190325122423.72ltpzxvjf44fu32@tomti.i.net-space.pl>
In-Reply-To: <20190325122423.72ltpzxvjf44fu32@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 25 Mar 2019 16:07:32 +0100
Message-ID: <CAEaD8JNzTH5YdMbCa_fJSNFoQgd47cUo+okZzcDXeLOsLpe7SQ@mail.gmail.com>
Subject: Re: [PATCH] Propagate GNU_PRINTF from gnulib vfprintf
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::543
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
X-List-Received-Date: Mon, 25 Mar 2019 15:08:00 -0000

On Mon, Mar 25, 2019 at 1:24 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Fri, Mar 22, 2019 at 04:15:35PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> > From ce156e3274e53089b7a9ba432262b8aab75d8ad0 Mon Sep 17 00:00:00 2001
> > From: Vladimir Serbinenko <phcoder@gmail.com>
> > Date: Fri, 22 Mar 2019 16:13:11 +0100
> > Subject: [PATCH] Propagate GNU_PRINTF from gnulib vfprintf
> >
> > gnulib now replaces vfprintf and hence it becomes GNU_PRINTF
>
> Missing SOB.
>
> > ---
> >  include/grub/emu/misc.h | 14 +++++---------
> >  include/grub/err.h      |  3 ++-
> >  2 files changed, 7 insertions(+), 10 deletions(-)
> >
> > diff --git a/include/grub/emu/misc.h b/include/grub/emu/misc.h
> > index 59b8b35fc..ce464cfd0 100644
> > --- a/include/grub/emu/misc.h
> > +++ b/include/grub/emu/misc.h
> > @@ -24,6 +24,7 @@
> >
> >  #include <stdio.h>
> >
> > +#include <grub/compiler.h>
> >  #include <grub/symbol.h>
> >  #include <grub/types.h>
> >  #include <grub/misc.h>
> > @@ -43,22 +44,17 @@ char *grub_make_system_path_relative_to_its_root (const char *path)
> >  int
> >  grub_util_device_is_mapped (const char *dev);
> >
> > -#ifdef __MINGW32__
> > -#define GRUB_HOST_PRIuLONG_LONG "I64u"
> > -#define GRUB_HOST_PRIxLONG_LONG "I64x"
> > -#else
> >  #define GRUB_HOST_PRIuLONG_LONG "llu"
> >  #define GRUB_HOST_PRIxLONG_LONG "llx"
> > -#endif
>
> It seems to me that this does not belong to the patch.
It is. It's all the effect of using GNU format rather than platform one.
>
> >  void * EXPORT_FUNC(xmalloc) (grub_size_t size) WARN_UNUSED_RESULT;
> >  void * EXPORT_FUNC(xrealloc) (void *ptr, grub_size_t size) WARN_UNUSED_RESULT;
> >  char * EXPORT_FUNC(xstrdup) (const char *str) WARN_UNUSED_RESULT;
> > -char * EXPORT_FUNC(xasprintf) (const char *fmt, ...) __attribute__ ((format (__printf__, 1, 2))) WARN_UNUSED_RESULT;
> > +char * EXPORT_FUNC(xasprintf) (const char *fmt, ...) __attribute__ ((format (GNU_PRINTF, 1, 2))) WARN_UNUSED_RESULT;
>
> Commit message seems confusing. You are refering to vfprintf() but here
> and below you are replacing __printf__. Could fix that?
__printf__ is platform format. GNU_PRINTF is GNU format. By replacing
vfprintf basically all format functions ended up using GNU format
>
> Daniel



-- 
Regards
Vladimir 'phcoder' Serbinenko

