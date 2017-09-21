Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dv4Bc-0002BK-4A
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2017 12:18:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53980)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1dv4BZ-0002B2-TR
	for grub-devel@gnu.org; Thu, 21 Sep 2017 12:18:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1dv4BV-0000zI-ND
	for grub-devel@gnu.org; Thu, 21 Sep 2017 12:18:45 -0400
Received: from che.mayfirst.org ([162.247.75.118]:43879)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1dv4BV-0000ye-JN
	for grub-devel@gnu.org; Thu, 21 Sep 2017 12:18:41 -0400
Received: from fifthhorseman.net (unknown [38.109.115.130])
	by che.mayfirst.org (Postfix) with ESMTPSA id BF06CF99B;
	Thu, 21 Sep 2017 12:18:37 -0400 (EDT)
Received: by fifthhorseman.net (Postfix, from userid 1000)
	id 765BA2071C; Thu, 21 Sep 2017 12:10:17 -0400 (EDT)
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>,
	664128@bugs.debian.org, debian-powerpc@lists.debian.org, grub-devel@gnu.org
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
In-Reply-To: <87lgl83z7j.fsf@fifthhorseman.net>
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<87lgl83z7j.fsf@fifthhorseman.net>
Date: Thu, 21 Sep 2017 12:10:17 -0400
Message-ID: <87vakc2fti.fsf@fifthhorseman.net>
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
X-List-Received-Date: Thu, 21 Sep 2017 16:18:46 -0000

On Thu 2017-09-21 10:26:08 -0400, Daniel Kahn Gillmor wrote:
> I like this idea but i don't have a lot of spare machines handy to try
> d-i on these days.  I can try to dig up a power supply for an idle older
> ppc laptop i've got floating around, but i don't know whether i'll be
> able to find it.

I should mention: i currently run (and have run in the past) many
powerpc systems (old Mac hardware, mainly, running an OpenFirmware forth
shell from the mainboard), all of which i either directly installed with
grub (via debootstrap from debirf) or converted from yaboot to grub.
I've yet to find one (even a really old blue clamshell iBook with 64MiB
of RAM) that grub didn't work for me on in the end.  So for the machines
i've dealt with, the question is more about d-i integration than about
whether grub will work or not.

I do note that there have been some interesting endianness issues
(e.g. channel-swap, or palette inversion) with the colorspace when
trying to use grub's graphical mode (but i've seen similar issues with
non-grub stuff as well).  I don't know how much we care in this
discussion about grub's graphical capabilities, as compared to its
booting capabilities.

yaboot had no graphical capabilities at all, iirc.

          --dkg

