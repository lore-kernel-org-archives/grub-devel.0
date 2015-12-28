Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aDPJW-0003aH-BN
	for mharc-grub-devel@gnu.org; Sun, 27 Dec 2015 23:21:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47808)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1aDPJU-0003a9-7S
	for grub-devel@gnu.org; Sun, 27 Dec 2015 23:21:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1aDPJQ-0007Ml-72
	for grub-devel@gnu.org; Sun, 27 Dec 2015 23:21:40 -0500
Received: from victor.provo.novell.com ([137.65.250.26]:59993
	helo=prv3-mh.provo.novell.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1aDPJP-0007Mc-Vy
	for grub-devel@gnu.org; Sun, 27 Dec 2015 23:21:36 -0500
Received: from linux-dsax.tai.apac.novell.com
	(prv-ext-foundry1int.gns.novell.com [137.65.251.240])
	by prv3-mh.provo.novell.com with ESMTP (TLS encrypted);
	Sun, 27 Dec 2015 21:21:22 -0700
Date: Mon, 28 Dec 2015 12:09:58 +0800
From: Michael Chang <mchang@suse.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH] normal: fix get_logical_num_lines
Message-ID: <20151228040958.GB17636@linux-dsax.tai.apac.novell.com>
Mail-Followup-To: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <20151223044505.GA28369@linux-dsax.tai.apac.novell.com>
	<CAA91j0VjsJYEoyto75YufcCrmFENn6RuwFEZT8Hao-qUYxQk4g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAA91j0VjsJYEoyto75YufcCrmFENn6RuwFEZT8Hao-qUYxQk4g@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 137.65.250.26
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 28 Dec 2015 04:21:41 -0000

On Thu, Dec 24, 2015 at 02:48:34PM +0300, Andrei Borzenkov wrote:
> On Wed, Dec 23, 2015 at 7:45 AM, Michael Chang <mchang@suse.com> wrote:
> > In menu editing mode, grub2 shows bogus line if the character being
> > edited is at last column of entry. This patch fixes the problem by
> > having the get_logical_num_lines function to calculate correct number of
> > lines.
> >
> > ---
> >  grub-core/normal/menu_entry.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/grub-core/normal/menu_entry.c b/grub-core/normal/menu_entry.c
> > index 62c7e16..1d4b0c6 100644
> > --- a/grub-core/normal/menu_entry.c
> > +++ b/grub-core/normal/menu_entry.c
> > @@ -128,7 +128,7 @@ get_logical_num_lines (struct line *linep, struct per_term_screen *term_screen)
> >  {
> >    return (grub_getstringwidth (linep->buf, linep->buf + linep->len,
> >                                term_screen->term)
> > -         / (unsigned) term_screen->geo.entry_width) + 1;
> > +         / ((unsigned) term_screen->geo.entry_width + 1)) + 1;
> 
> No, that's wrong. Consider entry_width = 10 and grub_getstringwidth =
> 21. It needs 3 lines but your change gives only 2.

Alas! Indeed I am mistaken here. We should minus the numerator by one
but not adding one to denominator. Thanks for your check. :)

> 
> It sounds like we need
> 
> string_width = grub_getstringwidth (linep->buf, linep->buf +
> linep->len, term_screen->term);
> if (!string_width)
>   return 1;
> return (string_width + (unsigned) term_screen->geo.entry_width - 1) /
> (unsigned) term_screen->geo.entry_width;
> 
> Could you test if it works for you?

Yes. It works great.

Thanks,
Michael

