Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAFDE-0000dd-OW
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 10:48:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33474)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <fedora.dm0@gmail.com>) id 1jAFD8-0000cV-7E
 for grub-devel@gnu.org; Fri, 06 Mar 2020 10:48:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <fedora.dm0@gmail.com>) id 1jAFD3-0004f6-C7
 for grub-devel@gnu.org; Fri, 06 Mar 2020 10:48:26 -0500
Received: from mail-wm1-x343.google.com ([2a00:1450:4864:20::343]:52670)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <fedora.dm0@gmail.com>)
 id 1jAFD3-0004Wj-2y
 for grub-devel@gnu.org; Fri, 06 Mar 2020 10:48:21 -0500
Received: by mail-wm1-x343.google.com with SMTP id p9so2978291wmc.2
 for <grub-devel@gnu.org>; Fri, 06 Mar 2020 07:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=KK3C9b8rYMHKt/xgwn31KTdUe4dufCYlYgV6hNfCU28=;
 b=p2dAPeVy/Bjk45MIAcJKFuu166GNyB7wdVz/VXVBx/b6n64aaKtemby6St30Ium3Bc
 HrY5HTYRnO5RHchctEdq+MrvIdLy3efyhsuO3hHUvz3cAqj085+QLE2qvzz+ud3xv9+Q
 48CUj5wPdwja0TadfcfsJGU5NQsTFSd/uxn5FFTbZ4EyvPvt79lpqHCFHAm7gB7rFBZJ
 J1JjlNdmSc++Co/uLz9IB9tFuhOX1jvhSlOuSba2CCAxkP4qpvQqzqpjWQrQklwuOQWL
 kCgkyP8vWw++S3cOq7BeZxlc+KQ4hYG2sUhJITFyTasbrKgveZzgOA6wiuwyU1K9s5OO
 E2CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=KK3C9b8rYMHKt/xgwn31KTdUe4dufCYlYgV6hNfCU28=;
 b=BDmc0acChdekenKgLVVvaaLlE0x1HoSoUZz74B0xlGkygX5dxEcDA9r1ZSMR1ifa+v
 FEJlvssMs5lSPjETf/23RnYEaY9vTirGPLRryySl6ucut+KRoWf+zsJewbH3OXUC8/Be
 42nA8ty4ow8FpS8IvgcSzuPqs1y7khkgKUnxKx6SLxGl1TDVf0dtlGc7cM62kNkqF4cK
 2c5OrLJxHaltbeTBFC/QRiIyDfBcV/sFjE87UhGP3R6ZJ0g5nIE8HnnFhDy+gPb3Iebo
 H+dTmhn8TNT3o0G/Q6tp+6T94KP/jPIKU+yQlNI71EJ+sNbJOiSV/fbd9YUnl+remfx+
 SUGw==
X-Gm-Message-State: ANhLgQ2LS6yD0b68H4UVBfI2Kjwr+sTrds8P+/hlqZtsaPBqAnpnRl2I
 UiLg/264syqedgmEy2f61va5v3a9E9NXMqe6gDjUkQ5b
X-Google-Smtp-Source: ADFU+vttiDTN7pl8DjbI8erOIl6F+TmOyXindhQcK8eGot5TvcyUgtPO7L4ekbEZA7766NHf2X5zB6X0fmPhvv8s27k=
X-Received: by 2002:a1c:48c1:: with SMTP id v184mr4583677wma.5.1583509698160; 
 Fri, 06 Mar 2020 07:48:18 -0800 (PST)
MIME-Version: 1.0
References: <87tv358bvv.fsf@gmail.com>
 <20200306121928.fnl7vbwilewm4qcd@tomti.i.net-space.pl>
In-Reply-To: <20200306121928.fnl7vbwilewm4qcd@tomti.i.net-space.pl>
From: David Michael <fedora.dm0@gmail.com>
Date: Fri, 6 Mar 2020 10:48:07 -0500
Message-ID: <CAEvUa7kEDZ+0FDetpBMrVEubBNWJPvOyU4Zgf+LS6AMtJtVbBw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] fat: Support file modification times
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::343
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 06 Mar 2020 15:48:30 -0000

On Fri, Mar 6, 2020 at 7:19 AM Daniel Kiper <dkiper@net-space.pl> wrote:
> On Tue, Mar 03, 2020 at 02:41:08PM -0500, David Michael wrote:
> > This allows comparing file ages on EFI system partitions.
> >
> > Signed-off-by: David Michael <fedora.dm0@gmail.com>
> > ---
> >
> > Changes since v1:
> >   - Added the previous patch to help support exfat
> >   - Added exfat timestamp conversion + setting
> >   - Switched to datetime variable name for consistency with the header
> >   - Switched to tabs-for-alignment for consistency in the file
> >
> >  grub-core/fs/fat.c | 47 ++++++++++++++++++++++++++++++++++++++++++++++
> >  1 file changed, 47 insertions(+)
> >
> > diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
> > index dc493add2..bacf9e60f 100644
> > --- a/grub-core/fs/fat.c
> > +++ b/grub-core/fs/fat.c
> > @@ -26,6 +26,7 @@
> >  #include <grub/err.h>
> >  #include <grub/dl.h>
> >  #include <grub/charset.h>
> > +#include <grub/datetime.h>
> >  #ifndef MODE_EXFAT
> >  #include <grub/fat.h>
> >  #else
> > @@ -730,6 +731,28 @@ grub_fat_iterate_dir_next (grub_fshelp_node_t node,
> >    return grub_errno ? : GRUB_ERR_EOF;
> >  }
> >
> > +static int
> > +grub_exfat_timestamp (grub_uint32_t field, grub_uint8_t msec, grub_int32_t *nix) {
> > +  struct grub_datetime datetime = {
> > +    .year   = (field >> 25) + 1980,
> > +    .month  = (field & 0x01E00000) >> 21,
> > +    .day    = (field & 0x001F0000) >> 16,
> > +    .hour   = (field & 0x0000F800) >> 11,
> > +    .minute = (field & 0x000007E0) >>  5,
> > +    .second = (field & 0x0000001F) * 2 + (msec >= 100 ? 1 : 0),
> > +  };
> > +
> > +  /* The conversion below allows seconds=60, so don't trust its validation.  */
>
> 60 seconds is a valid value in case of leap second. Hence, the question
> is: Can 60 seconds be represented properly in exFAT somehow? OK, this
> does not happen often. So, if we want ignore that case then at least
> I would like to have an explanation that we ignore it due to...

I enforced the 0-59 range because that is what is declared valid in
the spec.  See 11.3.5 in ECMA-107[1] and 7.4.8 for exfat[2].

> > +  if ((field & 0x1F) > 29)
> > +    return 0;
>
> You silently ignore this error. Should not you spit something to the
> console in this case? Or maybe at least set grub_errno? This way
> user will know that result of comparison should not be trusted...

The functions also rely on the grub_datetime2unixtime field
validations, which do not print errors.  I can add a general
grub_error if info.mtimeset is zero so it warns of all failures.

Thanks.

David

[1] https://www.ecma-international.org/publications/files/ECMA-ST/Ecma-107.pdf
[2] https://docs.microsoft.com/en-us/windows/win32/fileio/exfat-specification

