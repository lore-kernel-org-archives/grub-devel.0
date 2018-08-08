Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fnTAw-0001JV-B2
	for mharc-grub-devel@gnu.org; Wed, 08 Aug 2018 14:27:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39002)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <macro@linux-mips.org>) id 1fnTAt-0001Hz-Fk
	for grub-devel@gnu.org; Wed, 08 Aug 2018 14:27:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <macro@linux-mips.org>) id 1fnTAq-0004as-CQ
	for grub-devel@gnu.org; Wed, 08 Aug 2018 14:27:11 -0400
Received: from eddie.linux-mips.org ([148.251.95.138]:44560
	helo=cvs.linux-mips.org) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <macro@linux-mips.org>) id 1fnTAq-0004Ys-1G
	for grub-devel@gnu.org; Wed, 08 Aug 2018 14:27:08 -0400
Received: (from localhost user: 'macro', uid#1010) by eddie.linux-mips.org
	with ESMTP id S23994735AbeHHS1EhXQ-7 (ORCPT
	<rfc822;grub-devel@gnu.org>); Wed, 8 Aug 2018 20:27:04 +0200
Date: Wed, 8 Aug 2018 19:27:04 +0100 (BST)
Sender: "Maciej W. Rozycki" <macro@linux-mips.org>
From: "Maciej W. Rozycki" <macro@linux-mips.org>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Cary Coutant <ccoutant@gmail.com>, Alan Modra <amodra@gmail.com>,
	Binutils <binutils@sourceware.org>,
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Recent removal of a.out and COFF support for sparc
In-Reply-To: <f13572f7-ffbd-fd17-11d0-56663dcdd7de@physik.fu-berlin.de>
Message-ID: <alpine.LFD.2.21.1808081919380.18023@eddie.linux-mips.org>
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
User-Agent: Alpine 2.21 (LFD 202 2017-01-01)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 148.251.95.138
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
X-List-Received-Date: Wed, 08 Aug 2018 18:27:12 -0000

On Wed, 8 Aug 2018, John Paul Adrian Glaubitz wrote:

> > Gold supports only a small fraction of the platforms that BFD does,
> 
> Which of the platforms that are still relevant for commercial applications
> are supported by BFD which are not supported by Gold?
> 
> As far as I know, Gold support x86*, POWER*, ARM*, s390* and MIPS* which
> covers all of the targets that distributions like Fedora, openSUSE and
> Debian consider as supported release architectures.

 We have dozens of bare metal targets which only have support in BFD.  
Some of these architectures happen to have Linux support too, for embedded 
applications.  All the world is not Linux.  And all the world are not 
distributions either.  Freescale S12Z is the most recent addition I 
believe, and has no gold support AFAICT.

  Maciej

