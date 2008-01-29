Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJriI-0000vS-KZ
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 09:45:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJriH-0000uY-0R
	for grub-devel@gnu.org; Tue, 29 Jan 2008 09:45:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJriC-0000tk-2l
	for grub-devel@gnu.org; Tue, 29 Jan 2008 09:45:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJriB-0000tf-Sw
	for grub-devel@gnu.org; Tue, 29 Jan 2008 09:45:19 -0500
Received: from smtp-vbr9.xs4all.nl ([194.109.24.29])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JJriB-0003h2-CA
	for grub-devel@gnu.org; Tue, 29 Jan 2008 09:45:19 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr9.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0TEjHiO054273;
	Tue, 29 Jan 2008 15:45:17 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080128160905.GA2739@saphi> <20080128165504.GB9715@thorin>
	<20080129051252.GA2504@saphi> <20080129095922.GA31756@thorin>
	<1201602926.479f016e27f08@imp.free.fr> <20080129113219.GA22894@thorin>
	<1201611409.479f22918bed6@imp.free.fr> <20080129131934.GB26291@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 29 Jan 2008 15:46:50 +0100
In-Reply-To: <20080129131934.GB26291@thorin> (Robert Millan's message of "Tue, 
	29 Jan 2008 14:19:34 +0100")
Message-ID: <871w80adut.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Cc: tgingold@free.fr
Subject: Re: IA64 port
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
X-List-Received-Date: Tue, 29 Jan 2008 14:45:25 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Tue, Jan 29, 2008 at 01:56:49PM +0100, tgingold@free.fr wrote:
>> Quoting Robert Millan <rmh@aybabtu.com>:
>> 
>> > On Tue, Jan 29, 2008 at 11:35:26AM +0100, tgingold@free.fr wrote:
>> > > Quoting Robert Millan <rmh@aybabtu.com>:
>> > > > > > Why is this needed?  I'm not sure if it's good to exploit this
>> > > > "unreliability"
>> > > > > > feature that fat provides us ;-)
>> > > > >
>> > > > > On EFI, the prefix is extracted from an EFI path, whose case may not
>> > match
>> > > > > the FAT entries.
>> > > >
>> > > > Can you be more specific about this?  What do the specs say?  We wrote
>> > > > /boot/grub ourselves via grub-install;  is an EFI-compliant firmware
>> > > > allowed to actively mess up case in paths we provided?
>> > >
>> > > On EFI, we don't really know where grub is stored.  There is a filesystem
>> > > layout convention we'd better to follow.  As a consequence, we extract the
>> > > path from an EFI structure (I didn't write this code - it's in the EFI
>> > common
>> > > code).
>> >
>> > What would you think of case-insensitive search in grub_efi_set_prefix() ?
>> 
>> You mean walking the filesystem in grub_efi_set_prefix ?  Humm, this looks
>> like a hack.
>
> It does, I admit ;-).  From my POV, it's a workaround for a bug, and it's not
> so strange that workarounds tend to look like ugly hacks.
>
> Anyway, does EFI replace the string with a case-unsensitive equivalent in
> practise?
>
>> The filesystem may not be FAT and there may be no way to read
>> directory entries (eg tftp - even if not yet supported).
>
> You can still do this kind of search by stating for a lot of specific files
> instead of iterating.  This would be a PITA, though :-(
>
>> If you really don't like it I can put it away for now.  Grub should work
>> without this patch in most cases.
>
> Could you wait untill the maintainers have their say on this?  If Marco or
> Okuji think it is fine, I have no objection then.

Personally I do not like working around an issue in specific code (in
this case specific to *-efi) in generic code.  Usually, this doesn't
improve shared code.

In this case, FAT is modified so fit the need of EFI.  However, FAT is
case insensitive.  On windows C:\FOO.TXT is the same as c:\foo.txt.
Although I have troubles believing people want to use a technically
flawed non-free OS that costs a lot of money.  But that might be
something personally ;-)

What matters is that it is normal that FAT is not case sensitive.
It's defined that way.  This change can't and won't be made for ext2,
for example.  You can have a ~/foo and ~/FOO side by side.  AFAIK,
this is not possible with FAT.  So I think this patch is ok :-)

Robert suggested some changes.  I also noticed in the discussion that
you didn't follow common practise (like an existing grub-mkimage
implementation).  Personally, as maintainer, I am against maintaining
two different approaches of the same problem.  It costs us time to
maintain this and both case have separate bugs.  So I rather see the
code shared, one way or the other.  To safe time, it might save you
some work if you initiate a discussion about this.

If you send in a new patch that addresses Robert's concerns +
Changelog entry, I will go over it ASAP :-).  Giving the same comments
as Robert does seems like a waste of time for everyone.  Is this ok
for you?

--
Marco




