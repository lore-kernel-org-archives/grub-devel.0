Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fnk9J-0000Pe-S4
	for mharc-grub-devel@gnu.org; Thu, 09 Aug 2018 08:34:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40987)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matz@suse.de>) id 1fnk9H-0000Np-UJ
	for grub-devel@gnu.org; Thu, 09 Aug 2018 08:34:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matz@suse.de>) id 1fnk9D-00020V-DP
	for grub-devel@gnu.org; Thu, 09 Aug 2018 08:34:39 -0400
Received: from mx2.suse.de ([195.135.220.15]:54778 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <matz@suse.de>) id 1fnk9D-0001wi-5C
	for grub-devel@gnu.org; Thu, 09 Aug 2018 08:34:35 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay1.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id EE4C6ACCD;
	Thu,  9 Aug 2018 12:34:33 +0000 (UTC)
Date: Thu, 9 Aug 2018 12:34:32 +0000 (UTC)
From: Michael Matz <matz@suse.de>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Cary Coutant <ccoutant@gmail.com>, Alan Modra <amodra@gmail.com>, 
	Binutils <binutils@sourceware.org>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Recent removal of a.out and COFF support for sparc
In-Reply-To: <f13572f7-ffbd-fd17-11d0-56663dcdd7de@physik.fu-berlin.de>
Message-ID: <alpine.LSU.2.21.1808091230420.30508@wotan.suse.de>
References: <2d2f1c2a-1715-1348-c35a-ad562a3acbb2@physik.fu-berlin.de>
	<27449274-9250-97a3-1ff9-8b9c818659d4@physik.fu-berlin.de>
	<20180808015529.GP26457@bubble.grove.modra.org>
	<a6b5b9d3-b30c-deff-7496-5ff21e34f549@physik.fu-berlin.de>
	<20180808131659.GA1544@bubble.grove.modra.org>
	<643f686e-d568-978d-07ab-31a62336966f@physik.fu-berlin.de>
	<CAJimCsF6t4Py4wdAt0FevvO=E8RAEmfpKh0zFGLE5z12yxd7qA@mail.gmail.com>
	<91ae25c5-4af2-575f-b167-7e46027de7df@physik.fu-berlin.de>
	<CAJimCsG4ZhU0ftFGhPtAzpss7eE+D4YGFEH0rKOKEFMA5rckHQ@mail.gmail.com>
	<f13572f7-ffbd-fd17-11d0-56663dcdd7de@physik.fu-berlin.de>
User-Agent: Alpine 2.21 (LSU 202 2017-01-01)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Thu, 09 Aug 2018 12:34:41 -0000

Hi,

On Wed, 8 Aug 2018, John Paul Adrian Glaubitz wrote:

> What about elfutils for these purposes? I have been told by gcc people 
> that elfutils was supposed to replace binutils in this regard.

You shouldn't believe everything someone says.

Do you want to solve your problem or just argue randomly 
around?  If the former: elftoaout (its even in some distros as is), if the 
latter: please continue, but it won't help the former.


Ciao,
Michael.

