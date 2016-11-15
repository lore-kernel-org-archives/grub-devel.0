Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c6d4v-0003qn-Lh
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2016 07:43:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36850)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c6d4s-0003qR-UO
	for grub-devel@gnu.org; Tue, 15 Nov 2016 07:43:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c6d4o-0007Wi-VP
	for grub-devel@gnu.org; Tue, 15 Nov 2016 07:43:06 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:50905)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c6d4o-0007WS-Kv
	for grub-devel@gnu.org; Tue, 15 Nov 2016 07:43:02 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1666654AbcKOMm7 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 15 Nov 2016 13:42:59 +0100
Date: Tue, 15 Nov 2016 13:42:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, ignat@cloudflare.com,
	grub-devel@gnu.org
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
Message-ID: <20161115124259.GC16470@router-fw-old.local.net-space.pl>
References: <CALrw=nG2FmniQUb4hWG6g-O8rz_O5xsnBMYeMbV3RzTzvNooDg@mail.gmail.com>
	<CAA91j0XHd4LAd3u=OYTK8Q=aHY4UBgLbKv75G87zaNMGc7ChQg@mail.gmail.com>
	<C8482B7F-BC89-4927-A6F0-DE059B210638@cloudflare.com>
	<570884B6.2000302@gmail.com>
	<CALrw=nFvZQsjiCZiVZt=RPw8iUtuteexVLXGErayuZ_1HUUgMQ@mail.gmail.com>
	<CALrw=nHq+2kova4Lt+MawyF4+iaVHh4syVVYjkZgvNwweLpZ8Q@mail.gmail.com>
	<46B0C4EA-6158-4F12-A6EE-D2903327C8DB@cloudflare.com>
	<CALrw=nGOyceHTHX_BQd8en6Eb9S76BJ3dRvAZ-6SFZQ4AVy8xw@mail.gmail.com>
	<20161110135022.GC8924@router-fw-old.local.net-space.pl>
	<a85e9b72-408b-d525-8c0f-1e77c0d8d1ac@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a85e9b72-408b-d525-8c0f-1e77c0d8d1ac@gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Tue, 15 Nov 2016 12:43:07 -0000

On Sun, Nov 13, 2016 at 12:18:05PM +0300, Andrei Borzenkov wrote:
> 10.11.2016 16:50, Daniel Kiper ??????????:
> > On Thu, Apr 28, 2016 at 10:32:13PM +0100, Ignat Korchagin wrote:
> >> Is this going to 2.02? I think it should, because it is a bug.
> >
> > Andrei, could you take care of it?
> >
>
> Yes, I will. I'd also appreciate refreshed patch against current tree.

Great! Thanks a lot!

Daniel

