Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JI1bz-0003Bi-TS
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 07:55:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JI1by-0003Au-F9
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:55:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JI1bv-00037r-N0
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:55:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JI1bv-00037W-Ds
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:55:15 -0500
Received: from smtp-vbr3.xs4all.nl ([194.109.24.23])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JI1bu-0006dj-QT
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:55:15 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr3.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0OCtDFU014911
	for <grub-devel@gnu.org>; Thu, 24 Jan 2008 13:55:13 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080123104737.GA24943@thorin> <20080123111822.GC25594@thorin>
	<87fxword4x.fsf@xs4all.nl> <200801240940.31521.okuji@enbug.org>
	<20080124123909.GF2249@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 24 Jan 2008 13:56:32 +0100
In-Reply-To: <20080124123909.GF2249@thorin> (Robert Millan's message of "Thu, 
	24 Jan 2008 13:39:09 +0100")
Message-ID: <87r6g74c1r.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] use at_keyboard.c on i386-ieee1275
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
X-List-Received-Date: Thu, 24 Jan 2008 12:55:18 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Thu, Jan 24, 2008 at 09:40:31AM +0100, Yoshinori K. Okuji wrote:
>> 
>> All I need is ping from Robert. My preference is to publish a new version 
>> regularly, no matter whatever bugs remain (yeah, I am very aggressive in GRUB 
>> 2), but he stopped me releasing 1.96 previosly, IIRC.
>
> I didn't mean to stop you.  I just pointed out that there are regressions, and
> that I don't think it's a good idea to release with (significant) regressions.
> But if you disagree, it's not a big concern to me.  :-)
>
> Anyway, the regressions are still there.  Although we're closer to fixing them:
>
>   - I fixed one of the known problems with LVM/RAID, but others (2, I think)
>     remain.
>
>   - Apple hardware still won't boot, but Pavel has put quite an effort in
>     tracing this and IIRC he's very close to a fix.
>
> Besides, I'm afraid I tell everyone to use CVS rather than 1.95, since 1.95 has
> much worse problems that affect a wider audience; the ones I fixed in my first
> commit (ignore 1st, 2nd breaks all udev users, 3rd breaks all users without
> floppy drive):
>
> 2006-09-14  Robert Millan  <rmh@aybabtu.com>
>
>         * util/i386/pc/grub-install.in: Skip menu.lst when removing
>         /boot/grub/*.lst.
>
>         * util/i386/pc/getroot.c: Don't recurse into dotdirs (e.g. ".static").
>
>         * util/i386/pc/grub-mkdevicemap.c: Make sure the floppy device exists
>         before adding it to device.map.
>
> So perhaps it's a good idea to release 1.96 with known regressions after all.

Personally, I am in favor of releasing often.

--
Marco



