Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAFXp-0005uL-0n
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 11:09:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:42736)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jAFXn-0005uF-3V
 for grub-devel@gnu.org; Fri, 06 Mar 2020 11:09:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jAFXl-0005pc-TS
 for grub-devel@gnu.org; Fri, 06 Mar 2020 11:09:46 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:50544)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jAFXl-0005aB-IC
 for grub-devel@gnu.org; Fri, 06 Mar 2020 11:09:45 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59096 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1945341AbgCFQJj (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 6 Mar 2020 17:09:39 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 6 Mar 2020 17:09:37 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: David Michael <fedora.dm0@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 2/2] fat: Support file modification times
Message-ID: <20200306160937.xw5u7gwthzkccevi@tomti.i.net-space.pl>
References: <87tv358bvv.fsf@gmail.com>
 <20200306121928.fnl7vbwilewm4qcd@tomti.i.net-space.pl>
 <CAEvUa7kEDZ+0FDetpBMrVEubBNWJPvOyU4Zgf+LS6AMtJtVbBw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEvUa7kEDZ+0FDetpBMrVEubBNWJPvOyU4Zgf+LS6AMtJtVbBw@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Fri, 06 Mar 2020 16:09:48 -0000

On Fri, Mar 06, 2020 at 10:48:07AM -0500, David Michael wrote:
> On Fri, Mar 6, 2020 at 7:19 AM Daniel Kiper <dkiper@net-space.pl> wrote:
> > On Tue, Mar 03, 2020 at 02:41:08PM -0500, David Michael wrote:
> > > This allows comparing file ages on EFI system partitions.
> > >
> > > Signed-off-by: David Michael <fedora.dm0@gmail.com>
> > > ---
> > >
> > > Changes since v1:
> > >   - Added the previous patch to help support exfat
> > >   - Added exfat timestamp conversion + setting
> > >   - Switched to datetime variable name for consistency with the header
> > >   - Switched to tabs-for-alignment for consistency in the file
> > >
> > >  grub-core/fs/fat.c | 47 ++++++++++++++++++++++++++++++++++++++++++++++
> > >  1 file changed, 47 insertions(+)
> > >
> > > diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
> > > index dc493add2..bacf9e60f 100644
> > > --- a/grub-core/fs/fat.c
> > > +++ b/grub-core/fs/fat.c
> > > @@ -26,6 +26,7 @@
> > >  #include <grub/err.h>
> > >  #include <grub/dl.h>
> > >  #include <grub/charset.h>
> > > +#include <grub/datetime.h>
> > >  #ifndef MODE_EXFAT
> > >  #include <grub/fat.h>
> > >  #else
> > > @@ -730,6 +731,28 @@ grub_fat_iterate_dir_next (grub_fshelp_node_t node,
> > >    return grub_errno ? : GRUB_ERR_EOF;
> > >  }
> > >
> > > +static int
> > > +grub_exfat_timestamp (grub_uint32_t field, grub_uint8_t msec, grub_int32_t *nix) {
> > > +  struct grub_datetime datetime = {
> > > +    .year   = (field >> 25) + 1980,
> > > +    .month  = (field & 0x01E00000) >> 21,
> > > +    .day    = (field & 0x001F0000) >> 16,
> > > +    .hour   = (field & 0x0000F800) >> 11,
> > > +    .minute = (field & 0x000007E0) >>  5,
> > > +    .second = (field & 0x0000001F) * 2 + (msec >= 100 ? 1 : 0),
> > > +  };
> > > +
> > > +  /* The conversion below allows seconds=60, so don't trust its validation.  */
> >
> > 60 seconds is a valid value in case of leap second. Hence, the question
> > is: Can 60 seconds be represented properly in exFAT somehow? OK, this
> > does not happen often. So, if we want ignore that case then at least
> > I would like to have an explanation that we ignore it due to...
>
> I enforced the 0-59 range because that is what is declared valid in
> the spec.  See 11.3.5 in ECMA-107[1] and 7.4.8 for exfat[2].

OK, could you add references to these documents into the comments?

> > > +  if ((field & 0x1F) > 29)
> > > +    return 0;
> >
> > You silently ignore this error. Should not you spit something to the
> > console in this case? Or maybe at least set grub_errno? This way
> > user will know that result of comparison should not be trusted...
>
> The functions also rely on the grub_datetime2unixtime field
> validations, which do not print errors.  I can add a general
> grub_error if info.mtimeset is zero so it warns of all failures.

Works for me.

Daniel

