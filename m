Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F5kfX-00032n-Jc
	for mharc-grub-devel@gnu.org; Sun, 05 Feb 2006 09:15:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F5kfN-00030T-Aw
	for grub-devel@gnu.org; Sun, 05 Feb 2006 09:15:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F5kfJ-0002tr-5m
	for grub-devel@gnu.org; Sun, 05 Feb 2006 09:14:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F5kfC-0002ri-Pk
	for grub-devel@gnu.org; Sun, 05 Feb 2006 09:14:51 -0500
Received: from [194.109.24.32] (helo=smtp-vbr12.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F5kea-0002NV-JQ
	for grub-devel@gnu.org; Sun, 05 Feb 2006 09:14:12 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr12.xs4all.nl (8.13.3/8.13.3) with ESMTP id k15EBORe027742
	for <grub-devel@gnu.org>; Sun, 5 Feb 2006 15:11:25 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <43E5E6BD.9050607@bluebottle.com>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sun, 05 Feb 2006 15:11:24 +0100
In-Reply-To: <43E5E6BD.9050607@bluebottle.com> (Peter Dolding's message of
	"Sun, 05 Feb 2006 21:51:25 +1000")
Message-ID: <87mzh5ki9f.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: You have Missed the Biggest problem with Multiboot.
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
X-List-Received-Date: Sun, 05 Feb 2006 14:15:07 -0000

Peter Dolding <oiaohm@bluebottle.com> writes:

>> > Really what is required is a OS setup stub.
>> >
>> > Stub returns list of modules and kernel to be used then Grub takes
>> > over and does the multiboot.  This is really just changing where you
>> > would get the information from.  Instead of the grub config file to
>> > where ever is best for the OS.
>>
> |Please understand GRUB is quite generic.  You use modules in some way,
> |other OS developers use modules in a completely different way.  Can
> |you tell us how you use modules?  You would have to be more specific,
> |before we can reply to this.
>
> Grub is quite Generic but very restricting in some places.  Ok
> Multiboot modules.  Loading stacking all this can be bent to suit
> Reactos.  Different blocks have to be at different places this is
> not really that big of a problem.  Minor loss of speed.
>
> The problem is the Config file.
> kernel xxxx
> module xxxx
> module xxxx
> Now this is the problem.  Reactos stores most it information on what
> driver to load on startup in the registry like Windows NT/2000/XP.
> No method exist to allow the Config information to be acquired from
> a different source from what I can see.  For Reactos and some other
> OS's its better to get this from where its required.  Block of code
> from out side grub loaded to get the infomation looks like the best
> way.  Many different OS's could wish to store this infomation in
> different locations and files in different formats.  The stub is to
> process this to return the information GRUB requires so it can load
> the right modules.

We can't include a parser for every possible way to store
configuration data.  If you feel like your design is too restrictive
on you, you would have to either change the design or change the
loader.

You have to know that how to configure the kernel and modules that
have to be loaded is not a part of the multiboot standard.

>> > This is a extra feature.  Standard file system modules for grub.  So
>> > if I add a new OS using a different file system than currently
>> > installed grub I just tell grub to use file system xxxx xxxx being the
>> > location of the file system module.  Also passing access to a standard
>> > file system module threw to the stub.  Since stub should only be doing
>> > read only stuff and the file system module should only be read only it
>> > should not be a problem..
>>
> |There are filesystem modules for GRUB so GRUB can read from almost any
> |filesystem.  So I assume what you mean has been implemented in GRUB 2,
> |or do I misunderstand you?
> Not some filesystems.  Zfs and the like that might be in use.
>
> Maybe I missed it.  I saw no way to add new filesystem modules
> without replacing grub.  Ie prototype filesystem driver you might
> not wish to make it part of grub install at this time.  Or some
> filesystem not allowed to be in grub due to licence restictions.

Which licensing restrictions?

>> > Now if we could share standard file system modules with the other open
>> > source boot loaders would save a double up of work.
>> >
>> > OS developer with both parts are provided with a advantage at first
>> > they don't have to write file system modules in a boot code to get OS
>> > working only the read write file system driver of the OS.  And it
>> > should be less coding.
>>
> |Do you mean you want GRUB to offer a filesystem interface to the OS?
> |That is simply not the goal of multiboot and not realizable in
> |practise without causing a lot of design problems.  Because of this
> |GRUB is able to read the files the OS requires (the multiboot kernel
> |and modules).
>
> Either Offer to a OS or to a stub to provide a list of stuff for
> grub to load.  No read only filesystem required to pull other
> information from the system just to load modules for a kernel so it
> can work.

Why don't you just use an initrd or so like linux does?

> The weakness of the multiboot is how can a OS developer provide a
> list of modules to load from location and format of the OS
> developers Choosing.  Ie a Restiction.  Modules loaded into the
> wrong memory locations can be dealt with.  More control over Memory
> location of modules would handy.  No where near as problem causing
> for syncing between two different list of modules to load.

You can just move the modules to some other location after loading.

--
Marco



