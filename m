Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1igqDk-0005rB-4q
	for mharc-grub-devel@gnu.org; Mon, 16 Dec 2019 08:15:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:41928)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1igqDi-0005p3-4v
 for grub-devel@gnu.org; Mon, 16 Dec 2019 08:15:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1igqDg-0003Yl-W5
 for grub-devel@gnu.org; Mon, 16 Dec 2019 08:15:30 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:39279)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1igqDg-0003Uo-LJ
 for grub-devel@gnu.org; Mon, 16 Dec 2019 08:15:28 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58174 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1896115AbfLPNPW (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 16 Dec 2019 14:15:22 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 16 Dec 2019 14:15:20 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Max Tottenham <mtottenh@akamai.com>
Subject: Re: [PATCH v6 6/6] disk: Implement support for LUKS2
Message-ID: <20191216131520.ro27tmv2bq3lorcy@tomti.i.net-space.pl>
References: <cover.1572717208.git.ps@pks.im> <cover.1575969933.git.ps@pks.im>
 <f9b5784875e96c66e8d8b7dc666f5b701f4a423f.1575969933.git.ps@pks.im>
 <20191216122501.kt4f2jzjk3h4r3la@tomti.i.net-space.pl>
 <20191216123733.GA5832@ncase>
 <20191216130500.pbeae45waxjfz7ph@tomti.i.net-space.pl>
 <20191216131055.GA4794@ncase>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191216131055.GA4794@ncase>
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
X-List-Received-Date: Mon, 16 Dec 2019 13:15:31 -0000

On Mon, Dec 16, 2019 at 02:10:55PM +0100, Patrick Steinhardt wrote:
> On Mon, Dec 16, 2019 at 02:05:00PM +0100, Daniel Kiper wrote:
> > On Mon, Dec 16, 2019 at 01:37:33PM +0100, Patrick Steinhardt wrote:
> > > On Mon, Dec 16, 2019 at 01:25:01PM +0100, Daniel Kiper wrote:
> > > > On Tue, Dec 10, 2019 at 10:26:21AM +0100, Patrick Steinhardt wrote:
> > > [snip]
> > > > > +  /* Get the passphrase from the user. */
> > > > > +  if (disk->partition)
> > > > > +    part = grub_partition_get_name (disk->partition);
> > > > > +  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), disk->name,
> > > > > +		disk->partition ? "," : "", part ? : "",
> > > > > +		crypt->uuid);
> > > >
> > > > Why do you use grub_printf() instead of grub_printf()?
> > >
> > > I guess you mean grub_printf_() instead of grub_printf(). The
> >
> > Err... Right...
> >
> > > answer to that is simple: I copied it from "luks.c", and I saw it
> > > being used in various other modules for output that is
> > > user-facing and should thus be translated. Is there are more
> > > modern alternative that should be used instead? If so then I'm
> > > happy to use it instead.
> >
> > I am not sure about this underscore at the end. And there is no good
> > explanation around grub_printf_() and grub_printf() why they are both
> > different. So, if you copied this from "luks.c" let's leave it as is
> > for time being.
> >
> > Anyway, if there are no objections I will push this patch series by the
> > end of this week.
> >
> > Thank you for doing the work!
> >
> > Daniel
>
> Cool, great news. Thanks a lot for your reviews!

You are welcome!

> When this is merged I plan to tackle Argon2 support to make this
> more useful in the future. I guess we need support for this in

That would be nice.

> libgcrypt first, though, so it will probably take some more time.

Sure thing. If you could update libgcrypt to latest and greatest by the
way that would be perfect.

Daniel

