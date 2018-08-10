Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fo4P2-0005ET-0X
	for mharc-grub-devel@gnu.org; Fri, 10 Aug 2018 06:12:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39002)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1fo4Oz-0005EI-DD
	for grub-devel@gnu.org; Fri, 10 Aug 2018 06:12:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1fo4Ov-0005ej-CI
	for grub-devel@gnu.org; Fri, 10 Aug 2018 06:12:13 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:37250)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1fo4Ov-0005bn-48
	for grub-devel@gnu.org; Fri, 10 Aug 2018 06:12:09 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1fo4Or-003chK-BB>; Fri, 10 Aug 2018 12:12:05 +0200
Received: from z92e7.pia.fu-berlin.de ([87.77.146.231] helo=[10.146.231.3])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1fo4Or-002cUU-18>; Fri, 10 Aug 2018 12:12:05 +0200
Subject: Re: Recent removal of a.out and COFF support for sparc
To: "Jose E. Marchesi" <jose.marchesi@oracle.com>
Cc: Alan Modra <amodra@gmail.com>, Nick Clifton <nickc@redhat.com>,
	binutils@sourceware.org, The development of GNU GRUB <grub-devel@gnu.org>
References: <2d2f1c2a-1715-1348-c35a-ad562a3acbb2@physik.fu-berlin.de>
	<27449274-9250-97a3-1ff9-8b9c818659d4@physik.fu-berlin.de>
	<20180808015529.GP26457@bubble.grove.modra.org>
	<alpine.LFD.2.21.1808081143490.18023@eddie.linux-mips.org>
	<20180808133453.GB1544@bubble.grove.modra.org>
	<alpine.LFD.2.21.1808081629450.18023@eddie.linux-mips.org>
	<87in4ir1bg.fsf@gnu.org>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <b57f7c54-d99d-1ffd-c2b2-c1e993e8e38f@physik.fu-berlin.de>
Date: Fri, 10 Aug 2018 12:12:03 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.9.1
MIME-Version: 1.0
In-Reply-To: <87in4ir1bg.fsf@gnu.org>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 87.77.146.231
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
X-List-Received-Date: Fri, 10 Aug 2018 10:12:14 -0000

On 08/10/2018 11:57 AM, Jose E. Marchesi wrote:
> AFAIK Fedora successfully used elftoaout to generate the stage1 images
> until they deprecated the SPARC support back in 2012.  Debian
> distributes elftoaout as part of the sparc-utils package [2].

Meh, I'll just leave it to GRUB upstream now to resolve this problem,
I assume that Eric will soon run into the problem as well once the
toolchain on Solaris gets updated.

> [1] ftp://sunsite.icm.edu.pl/site/linux-sparc/elftoaout/
> [2] https://packages.debian.org/wheezy/sparc-utils

FWIW, sparc-utils isn't part of an official Debian release, it's
just part of Debian Ports. But we're working on building the package
everywhere now.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

