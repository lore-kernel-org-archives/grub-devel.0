Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c4pkR-0003so-Pt
	for mharc-grub-devel@gnu.org; Thu, 10 Nov 2016 08:50:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53463)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c4pkP-0003qz-4L
	for grub-devel@gnu.org; Thu, 10 Nov 2016 08:50:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c4pkK-0006zx-A7
	for grub-devel@gnu.org; Thu, 10 Nov 2016 08:50:33 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:58219)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c4pkJ-0006za-Vm
	for grub-devel@gnu.org; Thu, 10 Nov 2016 08:50:28 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1662452AbcKJNuW (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 10 Nov 2016 14:50:22 +0100
Date: Thu, 10 Nov 2016 14:50:22 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: arvidjaar@gmail.com
Cc: ignat@cloudflare.com, grub-devel@gnu.org
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
Message-ID: <20161110135022.GC8924@router-fw-old.local.net-space.pl>
References: <C91F0381-2C9A-4A8A-AEE4-4743F238D34B@cloudflare.com>
	<56FB59AD.9020804@gmail.com>
	<CALrw=nG2FmniQUb4hWG6g-O8rz_O5xsnBMYeMbV3RzTzvNooDg@mail.gmail.com>
	<CAA91j0XHd4LAd3u=OYTK8Q=aHY4UBgLbKv75G87zaNMGc7ChQg@mail.gmail.com>
	<C8482B7F-BC89-4927-A6F0-DE059B210638@cloudflare.com>
	<570884B6.2000302@gmail.com>
	<CALrw=nFvZQsjiCZiVZt=RPw8iUtuteexVLXGErayuZ_1HUUgMQ@mail.gmail.com>
	<CALrw=nHq+2kova4Lt+MawyF4+iaVHh4syVVYjkZgvNwweLpZ8Q@mail.gmail.com>
	<46B0C4EA-6158-4F12-A6EE-D2903327C8DB@cloudflare.com>
	<CALrw=nGOyceHTHX_BQd8en6Eb9S76BJ3dRvAZ-6SFZQ4AVy8xw@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CALrw=nGOyceHTHX_BQd8en6Eb9S76BJ3dRvAZ-6SFZQ4AVy8xw@mail.gmail.com>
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
X-List-Received-Date: Thu, 10 Nov 2016 13:50:34 -0000

On Thu, Apr 28, 2016 at 10:32:13PM +0100, Ignat Korchagin wrote:
> Is this going to 2.02? I think it should, because it is a bug.

Andrei, could you take care of it?

Ignat, please repost this (taking into acount Andrei comments)
as separate email with proper SOB, etc.

Daniel

