Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iSJON-0006ZL-3w
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2019 06:22:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34718)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iSJOK-0006WY-7r
 for grub-devel@gnu.org; Wed, 06 Nov 2019 06:22:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iSJOI-0006uT-Qw
 for grub-devel@gnu.org; Wed, 06 Nov 2019 06:22:24 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:54685)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iSJOI-0006aA-FH
 for grub-devel@gnu.org; Wed, 06 Nov 2019 06:22:22 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52218 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1930813AbfKFLWP (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 6 Nov 2019 12:22:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 6 Nov 2019 12:22:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] tftp: Normalize slashes in tftp paths
Message-ID: <20191106112212.mjhffwoyr45bizah@tomti.i.net-space.pl>
References: <20191031103339.2682-1-javierm@redhat.com>
 <CAEaD8JNmgKcfUK0dRiLBy7sy+-C+-e2WZ_4_=9rr0EEgsdreWQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JNmgKcfUK0dRiLBy7sy+-C+-e2WZ_4_=9rr0EEgsdreWQ@mail.gmail.com>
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
X-List-Received-Date: Wed, 06 Nov 2019 11:22:25 -0000

On Thu, Oct 31, 2019 at 01:05:09PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> Having // at the beginning of the path may have special meaning according
> to posix. I don't know if it applies in particular case and if the special
> meaning is useful for grub to begin with, just something to check

https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap04.html#tag_04_13

"A pathname consisting of a single <slash> shall resolve to the root
directory of the process. A null pathname shall not be successfully
resolved. If a pathname begins with two successive <slash> characters,
the first component following the leading <slash> characters may be
interpreted in an implementation-defined manner, although more than two
leading <slash> characters shall be treated as a single <slash>
character."

I do not see any reason to have "implementation-defined manner" for "//"
in the GRUB. So, IMO we should replace any set of consecutive slashes
with one slash.

> On Thu, 31 Oct 2019, 11:37 Javier Martinez Canillas, <javierm@redhat.com>
> wrote:
>
> > From: Lenny Szubowicz <lszubowi@redhat.com>
> >
> > Some tftp servers do not handle multiple consecutive slashes correctly;
> > this patch avoids sending tftp requests with non-normalized paths.
> >
> > Signed-off-by: Lenny Szubowicz <lszubowi@redhat.com>
> > Signed-off-by: Mark Salter <msalter@redhat.com>
> > Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> > ---
> >
> >  grub-core/net/tftp.c | 28 +++++++++++++++++++++++++---
> >  1 file changed, 25 insertions(+), 3 deletions(-)
> >
> > diff --git grub-core/net/tftp.c grub-core/net/tftp.c
> > index 7d90bf66e76..6dbb9cdbb7a 100644
> > --- grub-core/net/tftp.c
> > +++ grub-core/net/tftp.c
> > @@ -300,6 +300,25 @@ destroy_pq (tftp_data_t data)
> >    grub_priority_queue_destroy (data->pq);
> >  }
> >
> > +/* Create a normalized copy of the filename.
> > +   Compress any string of consecutive forward slashes to a single forward
> > +   slash. */

https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Multi_002dLine-Comments

Please fix this comment...

> > +static void
> > +grub_normalize_filename (char *normalized, const char *filename)
> > +{
> > +  char *dest = normalized;
> > +  const char *src = filename;
> > +
> > +  while (*src != '\0')
> > +    {
> > +      if (src[0] == '/' && src[1] == '/')
> > +        src++;
> > +      else
> > +        *dest++ = *src++;
> > +    }
> > +  *dest = '\0';
> > +}
> > +
> >  static grub_err_t
> >  tftp_open (struct grub_file *file, const char *filename)
> >  {
> > @@ -337,9 +356,12 @@ tftp_open (struct grub_file *file, const char
> > *filename)
> >    rrqlen = 0;
> >
> >    tftph->opcode = grub_cpu_to_be16_compile_time (TFTP_RRQ);
> > -  grub_strcpy (rrq, filename);
> > -  rrqlen += grub_strlen (filename) + 1;
> > -  rrq += grub_strlen (filename) + 1;
> > +
> > +  /* Copy and normalize the filename to work-around issues on some tftp
> > +     servers when file names are being matched for remapping. */

Ditto.

> > +  grub_normalize_filename (rrq, filename);
> > +  rrqlen += grub_strlen (rrq) + 1;
> > +  rrq += grub_strlen (rrq) + 1;

If you fix these minor issues feel free to add
  Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

You can also add above excerpt from POSIX spec to the commit message.
This way everybody will know that this is our deliberate decision.

Daniel

