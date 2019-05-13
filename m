Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQFfQ-0003Q1-VB
	for mharc-grub-devel@gnu.org; Mon, 13 May 2019 14:27:17 -0400
Received: from eggs.gnu.org ([209.51.188.92]:54622)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hQFfO-0003ON-HZ
	for grub-devel@gnu.org; Mon, 13 May 2019 14:27:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hQFfN-0006ZT-ET
	for grub-devel@gnu.org; Mon, 13 May 2019 14:27:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:45199)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hQFfN-0006WK-2z
	for grub-devel@gnu.org; Mon, 13 May 2019 14:27:13 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39434 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000503AbfEMS1I (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 13 May 2019 20:27:08 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 13 May 2019 20:27:05 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: andreas@rammhold.de
Cc: grub-devel@gnu.org
Subject: Re: [PATCH requesting feedback] resuce: allow disabling of the grub
	resuce shell
Message-ID: <20190513182705.ps4jqc3t2vjf2cao@tomti.i.net-space.pl>
References: <20190501220656.19712-1-andreas@rammhold.de>
	<20190510113049.z2pweucsy4srolyi@tomti.i.net-space.pl>
	<20190511184120.6zeqbwxcpcwyowlf@ranzbook>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190511184120.6zeqbwxcpcwyowlf@ranzbook>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Mon, 13 May 2019 18:27:15 -0000

On Sat, May 11, 2019 at 08:41:20PM +0200, andreas@rammhold.de wrote:
> On 13:30 10.05.19, Daniel Kiper wrote:
> > I am OK with the idea but the patch requires polishing and maybe splitting
> > into two or more. And certainly it is not a release material.
>
> Thanks for the feedback. Do you have some specific points that you would
> like to see addressed? I certainly want the mentioned command line

Nothing in particular. Just the patch seems to simple for me... OK, this
is an RFC, so, maybe that is a problem. Anyway, please post full version
and then I will take a closer look.

> switches to opt-in to the feature and write the documentation pieces.

Yeah, that is good idea.

Daniel

