Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1leJJQ-0006qq-9D
	for mharc-grub-devel@gnu.org; Wed, 05 May 2021 11:19:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35298)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1leJJK-0006oH-WB
 for grub-devel@gnu.org; Wed, 05 May 2021 11:19:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:40830)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1leJJD-0007bP-RB
 for grub-devel@gnu.org; Wed, 05 May 2021 11:19:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42390 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2098312AbhEEPT2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 5 May 2021 17:19:28 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 5 May 2021 17:19:26 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Eric Sandeen <esandeen@redhat.com>, Carlos Maiolino <cmaiolino@redhat.com>
Subject: Re: [2.06 RELEASE PATCH 1/3] fs: Use 64bit type for filesystem
 timestamp
Message-ID: <20210505151926.ngbjzycqzuagwy5g@tomti.i.net-space.pl>
References: <20210505083233.332691-1-javierm@redhat.com>
 <20210505083233.332691-2-javierm@redhat.com>
 <20210505143238.vy25s6f4vtr7q2r2@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210505143238.vy25s6f4vtr7q2r2@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Wed, 05 May 2021 15:19:42 -0000

On Wed, May 05, 2021 at 04:32:38PM +0200, Daniel Kiper wrote:
> On Wed, May 05, 2021 at 10:32:31AM +0200, Javier Martinez Canillas wrote:

[...]

> > diff --git a/grub-core/lib/datetime.c b/grub-core/lib/datetime.c
> > index 95b8c9ff5e3..3e84fa1dbc4 100644
> > --- a/grub-core/lib/datetime.c
> > +++ b/grub-core/lib/datetime.c
> > @@ -19,6 +19,7 @@
> >
> >  #include <grub/datetime.h>
> >  #include <grub/i18n.h>
> > +#include <grub/misc.h>
> >
> >  static const char *const grub_weekday_names[] =
> >  {
> > @@ -60,9 +61,10 @@ grub_get_weekday_name (struct grub_datetime *datetime)
> >
> >
> >  void
> > -grub_unixtime2datetime (grub_int32_t nix, struct grub_datetime *datetime)
> > +grub_unixtime2datetime (grub_int64_t nix, struct grub_datetime *datetime)
> >  {
> >    int i;
> > +  grub_uint64_t rem;
>
> If you do not care about reminder please drop it and use NULL instead.
>
> >    grub_uint8_t months[12] = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31};
> >    /* In the period of validity of unixtime all years divisible by 4
> >       are bissextile*/
> > @@ -75,9 +77,16 @@ grub_unixtime2datetime (grub_int32_t nix, struct grub_datetime *datetime)
> >    unsigned secs_in_day;
> >    /* Transform C divisions and modulos to mathematical ones */
> >    if (nix < 0)
> > -    days_epoch = -(((unsigned) (SECPERDAY-nix-1)) / SECPERDAY);
> > +    /*
> > +     * the division here shouldn't be larger than INT_MAX,
> > +     * so, it's safe to store the result back in an int
> > +     */
> > +    days_epoch = -(grub_divmod64(((grub_int64_t)(SECPERDAY) - nix - 1),
> > +			        SECPERDAY,
> > +				&rem));
>
>        days_epoch = -(grub_divmod64 (((grub_int64_t) (SECPERDAY) - nix - 1),
>                                      SECPERDAY, NULL));
>
> Missing spaces...
>
> >    else
> > -    days_epoch = ((unsigned) nix) / SECPERDAY;
> > +    days_epoch = grub_divmod64(nix, SECPERDAY, &rem);
>
>        days_epoch = grub_divmod64 (nix, SECPERDAY, NULL);

It seems to me it would be better to use grub_divmod64s() here and above...

Daniel

