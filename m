Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dv7jn-0007jC-Lj
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2017 16:06:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37893)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1dv7jm-0007i5-1u
	for grub-devel@gnu.org; Thu, 21 Sep 2017 16:06:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1dv7ji-0005ob-9c
	for grub-devel@gnu.org; Thu, 21 Sep 2017 16:06:18 -0400
Received: from che.mayfirst.org ([162.247.75.118]:50055)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1dv7ji-0005nz-5p
	for grub-devel@gnu.org; Thu, 21 Sep 2017 16:06:14 -0400
Received: from fifthhorseman.net (unknown [38.109.115.130])
	by che.mayfirst.org (Postfix) with ESMTPSA id 00BEEF99D;
	Thu, 21 Sep 2017 16:06:11 -0400 (EDT)
Received: by fifthhorseman.net (Postfix, from userid 1000)
	id 93BBF2073E; Thu, 21 Sep 2017 14:54:01 -0400 (EDT)
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>,
	664128@bugs.debian.org, debian-powerpc@lists.debian.org, grub-devel@gnu.org
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
In-Reply-To: <87vakc2fti.fsf@fifthhorseman.net>
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<87lgl83z7j.fsf@fifthhorseman.net>
	<87vakc2fti.fsf@fifthhorseman.net>
Date: Thu, 21 Sep 2017 14:54:01 -0400
Message-ID: <87efqz3mt2.fsf@fifthhorseman.net>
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
X-List-Received-Date: Thu, 21 Sep 2017 20:06:19 -0000

On Thu 2017-09-21 12:10:17 -0400, Daniel Kahn Gillmor wrote:
> I should mention: i currently run (and have run in the past) many
> powerpc systems (old Mac hardware, mainly, running an OpenFirmware forth
> shell from the mainboard), all of which i either directly installed with
> grub (via debootstrap from debirf) or converted from yaboot to grub.
> I've yet to find one (even a really old blue clamshell iBook with 64MiB
> of RAM) that grub didn't work for me on in the end.  So for the machines
> i've dealt with, the question is more about d-i integration than about
> whether grub will work or not.

One more note: iirc, all of these systems were using an apple-style
partition table (parted creates this type with "mklabel mac").

          --dkg

