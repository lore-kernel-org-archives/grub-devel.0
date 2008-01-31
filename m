Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKeT6-0003XJ-11
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 13:49:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKeT3-0003VC-Ea
	for grub-devel@gnu.org; Thu, 31 Jan 2008 13:48:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKeT1-0003Te-Rp
	for grub-devel@gnu.org; Thu, 31 Jan 2008 13:48:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKeT0-0003Tb-Ue
	for grub-devel@gnu.org; Thu, 31 Jan 2008 13:48:54 -0500
Received: from smtp-vbr15.xs4all.nl ([194.109.24.35])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JKeT0-00065f-GV
	for grub-devel@gnu.org; Thu, 31 Jan 2008 13:48:54 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr15.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0VImrqJ098939
	for <grub-devel@gnu.org>; Thu, 31 Jan 2008 19:48:53 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080121210641.GC15119@thorin> <1200967864.32578.52.camel@dv>
	<20080122140251.GB11484@thorin>
	<20080122095543.tou1iwfz5woc08c4@webmail.spamcop.net>
	<20080122151701.GB13487@thorin>
	<20080123025100.kom2z5wm2o0okk40@webmail.spamcop.net>
	<20080123091543.GC31675@thorin>
	<20080123102219.ihmctn7ddcsk8ko0@webmail.spamcop.net>
	<87ejc8cqjk.fsf@xs4all.nl> <1201116505.2134.0.camel@dv>
	<20080131143549.GB18526@thorin> <1201799530.14129.4.camel@dv>
	<87y7a5gaou.fsf@xs4all.nl> <1201802438.14129.30.camel@dv>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 31 Jan 2008 19:50:32 +0100
In-Reply-To: <1201802438.14129.30.camel@dv> (Pavel Roskin's message of "Thu,
	31 Jan 2008 13:00:38 -0500")
Message-ID: <87tzktg77r.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] memdisk + grub-mkrescue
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
X-List-Received-Date: Thu, 31 Jan 2008 18:48:58 -0000

Pavel Roskin <proski@gnu.org> writes:

> On Thu, 2008-01-31 at 18:35 +0100, Marco Gerards wrote:
>> Pavel Roskin <proski@gnu.org> writes:
>> 
>> > On Thu, 2008-01-31 at 15:35 +0100, Robert Millan wrote:
>> >> On Wed, Jan 23, 2008 at 02:28:25PM -0500, Pavel Roskin wrote:
>> >> > On Wed, 2008-01-23 at 20:03 +0100, Marco Gerards wrote:
>> >> > > > I see.  Considering that there is enough space on a CD, I'd go with
>> >> > > > universal images, if at all possible.
>> >> > > 
>> >> > > If you mean UDF, it is not supported (yet).
>> >> > 
>> >> > I mean Apple/CHRP/PREP.
>> >> 
>> >> Were you going to check this in?  I didn't see any problems with it, IIRC.
>> >
>> > Checked in with ChangeLog fixes suggested by Marco.
>> 
>> Not entirely, you missed this one:
>> 
>> "> * conf/powerpc-ieee1275.mk: Add grub-mkrescue support.
>> 
>> I guess you mean .rmk?  Please mention the changes you made."
>
> I fixed that part.  It's "rmk" now.  And I don't understand what kind of
> changes you want me to describe.  I don't see long descriptions for
> changes in *.rmk files.

What do you mean?  Please check the latest changelog entries.  Changes
are described in detail.  Like when you add a variable, which is what
you did twice.  Can you please correct this, so the history is
complete? :-)

--
Marco



