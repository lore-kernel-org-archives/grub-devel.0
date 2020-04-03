Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKSLc-00063g-HQ
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 15:51:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53396)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jKSLZ-000634-B5
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:51:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jKSLY-0001Gz-8v
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:51:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:50279)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jKSLX-0001AS-SR
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:51:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46252 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1948662AbgDCTvR (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 3 Apr 2020 21:51:17 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 3 Apr 2020 21:51:13 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Hans de Goede <hdegoede@redhat.com>,
 "Patch-cc: Peter Jones" <pjones@redhat.com>,
 Steve Langasek <steve.langasek@ubuntu.com>
Subject: Re: [PATCH 00/10] Another set of patches from Fedora
Message-ID: <20200403195113.dccr4vmjhhdb7wzb@tomti.i.net-space.pl>
References: <20200313190642.822157-1-javierm@redhat.com>
 <20200403193434.floqlvzlnalfuae6@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200403193434.floqlvzlnalfuae6@tomti.i.net-space.pl>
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
X-List-Received-Date: Fri, 03 Apr 2020 19:51:22 -0000

On Fri, Apr 03, 2020 at 09:34:34PM +0200, Daniel Kiper wrote:
> On Fri, Mar 13, 2020 at 08:06:32PM +0100, Javier Martinez Canillas wrote:
> > Hello,
> >
> > This is another set of somewhat small patches that we have been carrying in the
> > Fedora package. I found that some of them have already been posted to the list,
> > so for those patches I tried to address the issues pointed out in that version.
> >
> > I'm including all patches in the same set because I think that will make review
> > easier but I can split in smaller patch series if that is preferred.
> >
> > Best regards,
> > Javier
> >
> >
> > Hans de Goede (5):
> >   efi/console: Do not set text-mode until we actually need it
> >   efi/console: Add grub_console_read_key_stroke() helper function
> >   efi/console: Implement getkeystatus() support
> >   kern/term: Make grub_getkeystatus helper funtion available everywhere
> >   kern/term: Accept ESC, F4 and holding SHIFT as user interrupt keys
> >
> > Javier Martinez Canillas (1):
> >   efi/console: Move grub_console_set{colorstate,cursor} higher in the
> >     file
>
> I think these patches should form one patchset.

...and functionality introduced by this ptachset begs for update in the
documentation...

> > Peter Jones (3):
> >   i386: Make pmtimer tsc calibration not take 51 seconds to fail
> >   kern: Make it possible to subtract conditions from debug=

...ditto...

Daniel

