Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cAOLL-0003OK-43
	for mharc-grub-devel@gnu.org; Fri, 25 Nov 2016 16:47:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47526)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cAOLJ-0003OE-0p
	for grub-devel@gnu.org; Fri, 25 Nov 2016 16:47:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cAOLF-0007k2-4A
	for grub-devel@gnu.org; Fri, 25 Nov 2016 16:47:37 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:50301)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1cAOLE-0007ik-OE
	for grub-devel@gnu.org; Fri, 25 Nov 2016 16:47:33 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1676747AbcKYVr3 (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 25 Nov 2016 22:47:29 +0100
Date: Fri, 25 Nov 2016 22:47:29 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: hufman@gmail.com, grub-devel@gnu.org
Cc: dkiper@net-space.pl
Subject: Re: Randomized TCP client ports
Message-ID: <20161125214729.GB3237@router-fw-old.local.net-space.pl>
References: <CAFfisSzOga8_XBe2=9oDMq1tRQv=uPSELCqN6ncoCwD_JzD+jA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFfisSzOga8_XBe2=9oDMq1tRQv=uPSELCqN6ncoCwD_JzD+jA@mail.gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Fri, 25 Nov 2016 21:47:37 -0000

Hi Walter,

On Wed, Nov 23, 2016 at 01:04:20PM -0800, Walter Huf wrote:
> In the course of developing netboot menus, and rebooting my virtual machine
> often, I am running into a problem where Grub is reusing the same TCP
> client ports across reboots, and my server (because of TCP TIME_WAIT)
> objects to this.
>
> I have a small change to set the initial client port based on
> grub_rtc_get_time_ms(), but I'm not sure if that functionality is available
> on all supported platforms. I'd like to provide a general contribution that
> works on all platforms.
>
> Is there a general way to get a pseudo-random integer that is different on
> each boot?

I think that you should take a look, at least, at random module,
grub-core/lib/random.c, etc.

Have a nice weekend,

Daniel

