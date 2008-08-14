Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTWsd-0006RA-5p
	for mharc-grub-devel@gnu.org; Thu, 14 Aug 2008 03:04:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTWsa-0006Q7-FH
	for grub-devel@gnu.org; Thu, 14 Aug 2008 03:04:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTWsY-0006OX-Se
	for grub-devel@gnu.org; Thu, 14 Aug 2008 03:04:15 -0400
Received: from [199.232.76.173] (port=53474 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTWsY-0006OO-K8
	for grub-devel@gnu.org; Thu, 14 Aug 2008 03:04:14 -0400
Received: from mx20.gnu.org ([199.232.41.8]:22779)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <mgerards@xs4all.nl>) id 1KTWsX-0002va-Uy
	for grub-devel@gnu.org; Thu, 14 Aug 2008 03:04:14 -0400
Received: from smtp-vbr2.xs4all.nl ([194.109.24.22])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KTWsS-0005r6-Hh
	for grub-devel@gnu.org; Thu, 14 Aug 2008 03:04:08 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id m7E741uI073288
	for <grub-devel@gnu.org>; Thu, 14 Aug 2008 09:04:02 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1218555015.1604.6.camel@fz.local> <87ljz1b6gc.fsf@xs4all.nl>
	<1218648926.9951.12.camel@fz.local> <87ljz021w9.fsf@xs4all.nl>
	<1218654844.10474.13.camel@fz.local>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 14 Aug 2008 09:07:44 +0200
In-Reply-To: <1218654844.10474.13.camel@fz.local> (Felix Zielcke's message of
	"Wed, 13 Aug 2008 21:14:04 +0200")
Message-ID: <87zlngyszj.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by mx20.gnu.org: FreeBSD 4.6-4.9
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] change grub_print_error to use stderr for the utils
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 14 Aug 2008 07:04:16 -0000

Felix Zielcke <fzielcke@z-51.de> writes:

> Am Mittwoch, den 13.08.2008, 20:41 +0200 schrieb Marco Gerards:
>> So what do you propose? :-)  You lost me midway since you change
>> subjects a bit often ;(
>
> Oh sorry for that this time I only changed [PATCH] to [RFC]
> but yeah this whole topic isn't in one subject :(
>
> But the important things I already said in the [RFC] mail, or in the
> mail with the msgid I said, e.g. the link to our bug report.
>
> I wanted a small and simple fix for this problem which could go into
> Lenny.
> I think more a mix of grub_dprint for real GRUB and showing an error in
> grub-probe IF a device which GRUB needs to access contains an
> unsupported RAID level or unsupported version of superblock.
> By the way that `unsupported version' is pretty useless to check for
> because each version (0.90, 1.0, 1.1 , 1.2) stores it at different
> position. Maybe 0.90 and one 1.x has the same one but then still 2 which
> hasn't.
>
> With Bean's raid_6.diff (i.e. the one before he just sent now) this
> `unknown RAID level 6' message is shown even more then with mine.
> I think 15-20 times maybe even more on a grub-install /dev/sda1
> I haven't tried it on real GRUB.
>
> As Robert already (i think more indirectly) said we shouldn't fix things
> on different codebases.
> So either we just wait for Bean to commit his changes and address the
> problems there or we try to address this problem just with the current
> one and Bean has to adjust his patch then.
>
> Maybe it's better to have that bug report not fixed in lenny, but
> probable that's more a discussion with just Robert.
>
> I haven't tried yet but Bean said he implemented Raid 6 now so the whole
> problem isn't that important then anymore.
> But this won't be for sure in lenny :(

Well, ok.  So thus we are indeed fixing a problem in Lenny inside
GRUB?  On IRC someone said this was *not* the case.  I am very
confused...

--
Marco



