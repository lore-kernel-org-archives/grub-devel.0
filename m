Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJmoE-0006OM-TZ
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 04:31:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJmo9-0006Mr-3J
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:31:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJmo6-0006Lx-UC
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:31:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJmo6-0006Ln-5S
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:31:06 -0500
Received: from smtp-vbr16.xs4all.nl ([194.109.24.36])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JJmo5-00087B-NV
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:31:06 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr16.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0T9V3L9091684
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 10:31:04 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1201490732.20392.15.camel@rd> <20080128090910.GC13368@thorin>
	<20080128093028.GA29689@thorin> <1201527891.15848.6.camel@dv>
	<20080128162900.GA9715@thorin> <877ihtc9h4.fsf@xs4all.nl>
	<20080129090610.GE30048@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 29 Jan 2008 10:32:36 +0100
In-Reply-To: <20080129090610.GE30048@thorin> (Robert Millan's message of "Tue, 
	29 Jan 2008 10:06:10 +0100")
Message-ID: <87y7a99du3.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: GRUB_MOD_GAP for non-ieee1275 ELF platforms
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
X-List-Received-Date: Tue, 29 Jan 2008 09:31:10 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Tue, Jan 29, 2008 at 09:38:31AM +0100, Marco Gerards wrote:
>> Robert Millan <rmh@aybabtu.com> writes:
>> 
>> > On Mon, Jan 28, 2008 at 08:44:51AM -0500, Pavel Roskin wrote:
>> >> > What do you suggest?
>> >> 
>> >> I would prefer to have GRUB_MOD_GAP is all headers.  Once it's not
>> >> needed, it could be removed across the board.
>> >
>> > Ok, does this seem fine?
>> 
>> Am I missing something, or didn't you explain what GRUB_MOD_GAP is
>> supposed to do...?  To be honest, I do not know what it is about.
>
> Pavel did.  Check previous mails.

I just see him raising his concerns.  Or do I have to look at some
other thread?

--
Marco



