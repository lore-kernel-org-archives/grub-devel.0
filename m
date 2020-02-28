Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j7f2R-0000jI-Kq
	for mharc-grub-devel@gnu.org; Fri, 28 Feb 2020 07:46:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:49306)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j7f2O-0000eo-US
 for grub-devel@gnu.org; Fri, 28 Feb 2020 07:46:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j7f2O-0000Lm-2T
 for grub-devel@gnu.org; Fri, 28 Feb 2020 07:46:40 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:38662)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j7f2N-0000LR-O7
 for grub-devel@gnu.org; Fri, 28 Feb 2020 07:46:40 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45274 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1944267AbgB1MqX (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 28 Feb 2020 13:46:23 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 28 Feb 2020 13:46:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Matt Turner <mattst88@gmail.com>, Mike Gilbert <floppym@gentoo.org>
Subject: Re: GRUB 2.06 release
Message-ID: <20200228124619.bez2m3e5gggumv5s@tomti.i.net-space.pl>
References: <20200219150138.sq76t2oyed6xa62y@tomti.i.net-space.pl>
 <19224b16-fc8d-814e-8190-df19d655f9c2@physik.fu-berlin.de>
 <c180d316-36ec-b3c2-00fe-d3680aad1dab@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c180d316-36ec-b3c2-00fe-d3680aad1dab@physik.fu-berlin.de>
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
X-List-Received-Date: Fri, 28 Feb 2020 12:46:42 -0000

On Tue, Feb 25, 2020 at 02:15:16PM +0100, John Paul Adrian Glaubitz wrote:
> Hi!
>
> On 2/20/20 9:46 AM, John Paul Adrian Glaubitz wrote:
> > On 2/19/20 4:01 PM, Daniel Kiper wrote:
> >> As I told during my FOSDEM 2020 presentation we are preparing for
> >> GRUB 2.06 release. Tentative schedule is below:
> >>   - code freeze: 15th of March, 23:59:59 UTC; everything posted after
> >>     that date will not be considered as a release material,
> >>   - release: taking into account last experience I think that it will
> >>     happen no later than June; hopefully earlier; exact date depends
> >>     on number of bugs found, etc.
> >>
> >> So, please plan accordingly...
> >
> > Let me know when you want me to start the build tests on all architectures.
>
> FWIW, it would be great if both these fixes could be included in the 2.06 release:
>
> 	* build: Disable PIE in TARGET_CCASFLAGS if needed
>         * build: Move TARGET_* assignments earlier

All are in right now...

Matt, Mike, I added SOB on behalf of you. I hope this is not a problem for you.

Thanks,

Daniel

