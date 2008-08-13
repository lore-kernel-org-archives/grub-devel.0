Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTLnM-0000M0-1Y
	for mharc-grub-devel@gnu.org; Wed, 13 Aug 2008 15:14:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTLnJ-0000K2-UK
	for grub-devel@gnu.org; Wed, 13 Aug 2008 15:14:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTLnH-0000Ex-9W
	for grub-devel@gnu.org; Wed, 13 Aug 2008 15:14:04 -0400
Received: from [199.232.76.173] (port=58044 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTLnH-0000Ej-64
	for grub-devel@gnu.org; Wed, 13 Aug 2008 15:14:03 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:65303)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KTLnF-0005Jl-S8
	for grub-devel@gnu.org; Wed, 13 Aug 2008 15:14:02 -0400
Received: from [85.180.44.194] (e180044194.adsl.alicedsl.de [85.180.44.194])
	by mrelayeu.kundenserver.de (node=mrelayeu4) with ESMTP (Nemesis)
	id 0ML21M-1KTLnC48fR-00081p; Wed, 13 Aug 2008 21:13:59 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87ljz021w9.fsf@xs4all.nl>
References: <1218555015.1604.6.camel@fz.local> <87ljz1b6gc.fsf@xs4all.nl>
	<1218648926.9951.12.camel@fz.local>  <87ljz021w9.fsf@xs4all.nl>
Content-Type: text/plain
Date: Wed, 13 Aug 2008 21:14:04 +0200
Message-Id: <1218654844.10474.13.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19A08hEyKTxsNlhdCaw1YzEOKgzUfxqBvFa9aP
	GeUPI15p0qpgvSNM0oBeL6Eb1BjMWtCVWNNNozBRWMbdHN1fKi
	FHZE2pLD0j1QopH1rj7fnIqwlCpml0q
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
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
X-List-Received-Date: Wed, 13 Aug 2008 19:14:06 -0000

Am Mittwoch, den 13.08.2008, 20:41 +0200 schrieb Marco Gerards:
> So what do you propose? :-)  You lost me midway since you change
> subjects a bit often ;(

Oh sorry for that this time I only changed [PATCH] to [RFC]
but yeah this whole topic isn't in one subject :(

But the important things I already said in the [RFC] mail, or in the
mail with the msgid I said, e.g. the link to our bug report.

I wanted a small and simple fix for this problem which could go into
Lenny.
I think more a mix of grub_dprint for real GRUB and showing an error in
grub-probe IF a device which GRUB needs to access contains an
unsupported RAID level or unsupported version of superblock.
By the way that `unsupported version' is pretty useless to check for
because each version (0.90, 1.0, 1.1 , 1.2) stores it at different
position. Maybe 0.90 and one 1.x has the same one but then still 2 which
hasn't.

With Bean's raid_6.diff (i.e. the one before he just sent now) this
`unknown RAID level 6' message is shown even more then with mine.
I think 15-20 times maybe even more on a grub-install /dev/sda1
I haven't tried it on real GRUB.

As Robert already (i think more indirectly) said we shouldn't fix things
on different codebases.
So either we just wait for Bean to commit his changes and address the
problems there or we try to address this problem just with the current
one and Bean has to adjust his patch then.

Maybe it's better to have that bug report not fixed in lenny, but
probable that's more a discussion with just Robert.

I haven't tried yet but Bean said he implemented Raid 6 now so the whole
problem isn't that important then anymore.
But this won't be for sure in lenny :(



