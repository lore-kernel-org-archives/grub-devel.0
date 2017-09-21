Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dv3UF-00084f-Ht
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2017 11:33:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40311)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1dv3UC-000843-Dc
	for grub-devel@gnu.org; Thu, 21 Sep 2017 11:33:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1dv3U8-0002uY-Ad
	for grub-devel@gnu.org; Thu, 21 Sep 2017 11:33:56 -0400
Received: from che.mayfirst.org ([162.247.75.118]:45587)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1dv3U8-0002tN-5l
	for grub-devel@gnu.org; Thu, 21 Sep 2017 11:33:52 -0400
Received: from fifthhorseman.net (unknown [38.109.115.130])
	by che.mayfirst.org (Postfix) with ESMTPSA id A2B3DF99F;
	Thu, 21 Sep 2017 11:33:49 -0400 (EDT)
Received: by fifthhorseman.net (Postfix, from userid 1000)
	id CC673206BC; Thu, 21 Sep 2017 10:26:08 -0400 (EDT)
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>,
	664128@bugs.debian.org, debian-powerpc@lists.debian.org, grub-devel@gnu.org
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
In-Reply-To: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
Date: Thu, 21 Sep 2017 10:26:08 -0400
Message-ID: <87lgl83z7j.fsf@fifthhorseman.net>
MIME-Version: 1.0
Content-Type: text/plain
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 162.247.75.118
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
X-List-Received-Date: Thu, 21 Sep 2017 15:33:57 -0000

On Thu 2017-09-21 14:21:52 +0200, John Paul Adrian Glaubitz wrote:

> I would help with this transition to use GRUB on powerpc as well
> as on ppc64 which we are now providing unofficial installation
> for in Debian Ports [1].
>
> I do have commit access to debian-installer and its components
> as well as access to an IBM POWER7 instance which can be used
> to test both powerpc as well as ppc64 installation images.
>
> I would like to get rid of yaboot because it is no longer maintained
> upstream and switching to GRUB also helps reduce the maintenance
> burden in debian-installer.
>
> What we need are people who are willing to extensively test d-i
> images with GRUB on powerpc and ppc64 and report back. Also, I'm
> not yet sure whether I have understood how exactly GRUB is properly
> configured and used on powerpc and ppc64.

I like this idea but i don't have a lot of spare machines handy to try
d-i on these days.  I can try to dig up a power supply for an idle older
ppc laptop i've got floating around, but i don't know whether i'll be
able to find it.

sorry to not be more help.  it'd be great to be able to drop yaboot.

     --dkg

