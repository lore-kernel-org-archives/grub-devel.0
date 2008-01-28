Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJPj7-0000Xi-TJ
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 03:52:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJPj5-0000XL-6i
	for grub-devel@gnu.org; Mon, 28 Jan 2008 03:52:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJPj3-0000X8-Go
	for grub-devel@gnu.org; Mon, 28 Jan 2008 03:52:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJPj3-0000X5-BE
	for grub-devel@gnu.org; Mon, 28 Jan 2008 03:52:21 -0500
Received: from smtp-vbr2.xs4all.nl ([194.109.24.22])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JJPj2-0000Nb-RZ
	for grub-devel@gnu.org; Mon, 28 Jan 2008 03:52:21 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0S8qJhk098558
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 09:52:20 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080123104737.GA24943@thorin>
	<200801242226.48948.okuji@enbug.org> <87fxwml1uz.fsf@xs4all.nl>
	<200801252222.13721.okuji@enbug.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 28 Jan 2008 09:53:49 +0100
In-Reply-To: <200801252222.13721.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Fri, 25 Jan 2008 22:22:13 +0100")
Message-ID: <87fxwixrdu.fsf@xs4all.nl>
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
X-List-Received-Date: Mon, 28 Jan 2008 08:52:23 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Friday 25 January 2008 09:56, Marco Gerards wrote:
>> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
>> > On Thursday 24 January 2008 13:39, Robert Millan wrote:
>> >> So perhaps it's a good idea to release 1.96 with known regressions after
>> >> all.
>> >
>> > I think that would be a nicer approach at this stage. Anyway, nobody
>> > expects that GRUB 2 is rock-solid (am I wrong?), so it would be more
>> > convenient for the development to have a release frequently.
>>
>> Agreed.  Often, people just use a release instead of CVS and report
>> bugs.  It would be better for us if newer versions were tested.
>> Perhaps nightly snapshots would be nice, if there was an easy way to
>> set this up...
>
> I have heard that savannah hackers can set up a nightly snapshot, so I can ask 
> them, if you really want.

Please do! :-)

> So, for the next release, I will make it in next weekend (on the 2nd or the 
> 3rd), if nobody objects. Meanwhile, if you know user-visible changes which 
> are not written in NEWS yet, please fill them up in that file.

I will go over the ChangeLog to see if more has to be added.

--
Marco



