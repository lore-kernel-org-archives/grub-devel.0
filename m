Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fkydD-0004BW-7g
	for mharc-grub-devel@gnu.org; Wed, 01 Aug 2018 17:26:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51874)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1fkydA-0004BP-PE
	for grub-devel@gnu.org; Wed, 01 Aug 2018 17:26:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1fkyd5-0002ze-S2
	for grub-devel@gnu.org; Wed, 01 Aug 2018 17:26:04 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:59046)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1fkyd5-0002xq-Ju
	for grub-devel@gnu.org; Wed, 01 Aug 2018 17:25:59 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	for grub-devel@gnu.org with esmtps
	(TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1fkyd2-001fuO-5Q>; Wed, 01 Aug 2018 23:25:56 +0200
Received: from p5dc15525.dip0.t-ipconnect.de ([93.193.85.37]
	helo=[192.168.178.40]) by inpost2.zedat.fu-berlin.de (Exim 4.85)
	for grub-devel@gnu.org with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1fkyd1-001BzM-UB>; Wed, 01 Aug 2018 23:25:56 +0200
Subject: Re: Any plans for GRUB 2.03 release?
To: grub-devel@gnu.org
References: <b6ff13f8b20e732af1a476f3e213e70380925312.camel@users.sourceforge.net>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <4b361661-4d0f-8f3c-1312-d465af6ff3e2@physik.fu-berlin.de>
Date: Wed, 1 Aug 2018 23:25:55 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.9.1
MIME-Version: 1.0
In-Reply-To: <b6ff13f8b20e732af1a476f3e213e70380925312.camel@users.sourceforge.net>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-Originating-IP: 93.193.85.37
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
X-List-Received-Date: Wed, 01 Aug 2018 21:26:06 -0000

On 08/01/2018 11:23 PM, Paul Menzel wrote:
> A lot of changes have been made since the GRUB 2.02 release, and
> distribution start to cherry-pick them. In my opinion, it’d be helpful
> if a new release was made.

Daniel and Vladimir actually talked about those plans at FOSDEM [1].

Adrian

> [1] https://www.youtube.com/watch?v=c5aELZYK_5M

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

