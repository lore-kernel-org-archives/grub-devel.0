Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jBIkj-0007fR-OT
	for mharc-grub-devel@gnu.org; Mon, 09 Mar 2020 09:47:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43770)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <fedora.dm0@gmail.com>) id 1jBIke-0007fH-Ar
 for grub-devel@gnu.org; Mon, 09 Mar 2020 09:47:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <fedora.dm0@gmail.com>) id 1jBIkZ-0001cM-O4
 for grub-devel@gnu.org; Mon, 09 Mar 2020 09:47:24 -0400
Received: from mail-wr1-x444.google.com ([2a00:1450:4864:20::444]:37130)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <fedora.dm0@gmail.com>)
 id 1jBIkZ-0001Ye-I9
 for grub-devel@gnu.org; Mon, 09 Mar 2020 09:47:19 -0400
Received: by mail-wr1-x444.google.com with SMTP id 6so11235667wre.4
 for <grub-devel@gnu.org>; Mon, 09 Mar 2020 06:47:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=MrSf7uq+nLaMMuxOa7myQOELvueqX+PdSIAQVaHF1wU=;
 b=F2kYLQU8JzbXBdgHJnKMDGBtmI0/6RW3m5MeqAe4k2lPP4HpXaPNqTaf3PmjLOVtXn
 /qAaoucP6xdObcfdc+PgMtdokMY7Ck+Ut2POWHmNfhx/2622+tEw08gSxx4WLQOLdyU1
 P2epI5zTyGS/yf0EiJAeakv3z3tfWXg/Eq9xVa058p1CMyC+0lNz9cfi0ClmQ4YWQEPC
 X3IBCPeFWQk7y41TzXPb8R7FplPMKD7uhlr8jdNnWJdV7L8x6AmnPv4sJbOHkbQAVtQA
 kry5aUiufafqkRwMBWCIFtCAh1gSD5QIg65nn9Epj8R9CzuImTSj6Ec8vHxGOU1iFPYe
 RO9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=MrSf7uq+nLaMMuxOa7myQOELvueqX+PdSIAQVaHF1wU=;
 b=XoZdppcVpTTuTvlMXdYypWjDjP+cj491ZkSU+fFYj8CTcz0auJmauSQd1IDB9CcfaS
 p4pof9nwm4GmjSz8X4jO0ZU1G5SxRVwMH6F8/BqlgtqsoqS3kPLxL34SYFOF0LeUwmo2
 I/hVSdu8qBI7OPv1LmxfZbnGdIRvUeMQHN5iulMOCuxhRxfSJrNsY2F6IOa+i7/9fnFv
 d/RGs7gb2jPDxQdd57Lz+tYNQ21o1D40iJ7ih9QtwKk7hR/hYQg04e7HNXrL0MASllKH
 tnDUzVgrweyJVM2L6dHtfiZRqzEnDpQJzX0659riZsR4Q6sYGNt3bguGariJ/xJBkigR
 /KQw==
X-Gm-Message-State: ANhLgQ3jI9UOniLRuklDYK34CWnJrBh07DWhlj+N42DJaMJJKgwLmmFj
 bsRSXBFP3w4cY0R20OijLxj7q0wDqFn5ROtRrmc=
X-Google-Smtp-Source: ADFU+vsr5jSq1Lg2LHKXB/FdD0nTfyXjz67VVV9NgAEQH09bYNILMp1QxDz1LwGU8E7iMsLXZo9nf5o4xsgO5lgYJGA=
X-Received: by 2002:adf:f7c9:: with SMTP id a9mr21400076wrq.225.1583761636938; 
 Mon, 09 Mar 2020 06:47:16 -0700 (PDT)
MIME-Version: 1.0
References: <87v9ngn1rb.fsf@gmail.com>
 <20200309113351.madu4dctagoas32x@tomti.i.net-space.pl>
In-Reply-To: <20200309113351.madu4dctagoas32x@tomti.i.net-space.pl>
From: David Michael <fedora.dm0@gmail.com>
Date: Mon, 9 Mar 2020 09:47:04 -0400
Message-ID: <CAEvUa7=17CTL0xc61aK36ddZ9Y4sO5JkEedDVKOb_O6LHyhnLA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] fat: Support file modification times
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::444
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
X-List-Received-Date: Mon, 09 Mar 2020 13:47:28 -0000

On Mon, Mar 9, 2020 at 7:33 AM Daniel Kiper <dkiper@net-space.pl> wrote:
> On Sat, Mar 07, 2020 at 12:59:52AM -0500, David Michael wrote:
> > This allows comparing file ages on EFI system partitions.
> >
> > Signed-off-by: David Michael <fedora.dm0@gmail.com>
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> ...except...
>
> > ---
> >
> > Changes since v2:
> >   * Added comments referencing the specs
> >   * Set errno when the timestamp is invalid
> >
> > I set errno rather than print to the console since it looks like most
> > other file systems don't tend to write to the console.  I also went with
> > GRUB_ERR_OUT_OF_RANGE since that error only occurs when a time field is
> > above the valid range, but maybe GRUB_ERR_BAD_FS belongs there.
> >
> >  grub-core/fs/fat.c | 56 ++++++++++++++++++++++++++++++++++++++++++++++
> >  1 file changed, 56 insertions(+)
> >
> > diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
> > index dc493add2..24a47e2df 100644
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
> > @@ -730,6 +731,31 @@ grub_fat_iterate_dir_next (grub_fshelp_node_t node,
> >    return grub_errno ? : GRUB_ERR_EOF;
> >  }
> >
> > +/* Convert a timestamp in exFAT format to seconds since the UNIX epoch
> > +   according to sections 7.4.8 and 7.4.9 in the exFAT specification.
> > +   https://docs.microsoft.com/en-us/windows/win32/fileio/exfat-specification */
>
> The comment is formated incorrectly...
>
> https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Multi_002dLine-Comments
>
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
> > +  if ((field & 0x1F) > 29)
> > +    return 0;
> > +
> > +  /* Validate the 10-msec field even though it is rounded down to seconds.  */
> > +  if (msec > 199)
> > +    return 0;
> > +
> > +  return grub_datetime2unixtime (&datetime, nix);
> > +}
> > +
> >  #else
> >
> >  static grub_err_t
> > @@ -857,6 +883,27 @@ grub_fat_iterate_dir_next (grub_fshelp_node_t node,
> >    return grub_errno ? : GRUB_ERR_EOF;
> >  }
> >
> > +/* Convert a date and time in FAT format to seconds since the UNIX epoch
> > +   according to sections 11.3.5 and 11.3.6 in ECMA-107.
> > +   https://www.ecma-international.org/publications/files/ECMA-ST/Ecma-107.pdf */
>
> Ditto...
>
> This time I can fix them both before commiting if you wish...

Yes, please.  I just wrote them that way to be consistent with the
other multiline comments in that file.

Thanks.

David

