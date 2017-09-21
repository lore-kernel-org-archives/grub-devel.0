Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dv83X-0005B3-0a
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2017 16:26:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43228)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dv83U-00059z-KS
	for grub-devel@gnu.org; Thu, 21 Sep 2017 16:26:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dv83R-0006oi-Fs
	for grub-devel@gnu.org; Thu, 21 Sep 2017 16:26:40 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:59439)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1dv83R-0006nM-8z
	for grub-devel@gnu.org; Thu, 21 Sep 2017 16:26:37 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dv83O-003AjF-Vh>; Thu, 21 Sep 2017 22:26:34 +0200
Received: from p57a9bbac.dip0.t-ipconnect.de ([87.169.187.172]
	helo=[192.168.178.65]) by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dv83O-003btS-OP>; Thu, 21 Sep 2017 22:26:34 +0200
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
To: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
Cc: Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>,
	debian-powerpc@lists.debian.org, grub-devel@gnu.org
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<87lgl83z7j.fsf@fifthhorseman.net> <87vakc2fti.fsf@fifthhorseman.net>
	<87efqz3mt2.fsf@fifthhorseman.net>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <a326653f-2e56-1a9d-8c86-c2319a06abb1@physik.fu-berlin.de>
Date: Thu, 21 Sep 2017 22:26:34 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <87efqz3mt2.fsf@fifthhorseman.net>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 87.169.187.172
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
X-List-Received-Date: Thu, 21 Sep 2017 20:26:41 -0000

On 09/21/2017 08:54 PM, Daniel Kahn Gillmor wrote:
> One more note: iirc, all of these systems were using an apple-style
> partition table (parted creates this type with "mklabel mac").

This is defined here [1] and can be easily changed if necessary.

Adrian

> [1] https://anonscm.debian.org/cgit/d-i/partman-partitioning.git/tree/lib/disk-label.sh#n53

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

