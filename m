Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dv0UX-0002B4-Ed
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2017 08:22:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42923)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dv0UQ-00027M-Ip
	for grub-devel@gnu.org; Thu, 21 Sep 2017 08:22:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dv0UN-0003Eh-Cb
	for grub-devel@gnu.org; Thu, 21 Sep 2017 08:21:58 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:49293)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1dv0UN-0003Dk-5y
	for grub-devel@gnu.org; Thu, 21 Sep 2017 08:21:55 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dv0UK-000QpG-Os>; Thu, 21 Sep 2017 14:21:52 +0200
Received: from suse-laptop.physik.fu-berlin.de ([160.45.32.140])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dv0UK-002nrb-Fq>; Thu, 21 Sep 2017 14:21:52 +0200
To: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>, 664128@bugs.debian.org,
	debian-powerpc@lists.debian.org, grub-devel@gnu.org
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
Message-ID: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
Date: Thu, 21 Sep 2017 14:21:52 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 160.45.32.140
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 130.133.4.66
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
X-List-Received-Date: Thu, 21 Sep 2017 12:22:04 -0000

Hi!

I would help with this transition to use GRUB on powerpc as well
as on ppc64 which we are now providing unofficial installation
for in Debian Ports [1].

I do have commit access to debian-installer and its components
as well as access to an IBM POWER7 instance which can be used
to test both powerpc as well as ppc64 installation images.

I would like to get rid of yaboot because it is no longer maintained
upstream and switching to GRUB also helps reduce the maintenance
burden in debian-installer.

What we need are people who are willing to extensively test d-i
images with GRUB on powerpc and ppc64 and report back. Also, I'm
not yet sure whether I have understood how exactly GRUB is properly
configured and used on powerpc and ppc64.

Adrian

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

