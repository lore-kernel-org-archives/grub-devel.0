Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OloJh-0005yW-3H
	for mharc-grub-devel@gnu.org; Wed, 18 Aug 2010 15:28:53 -0400
Received: from [140.186.70.92] (port=48949 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OloJe-0005xF-EF
	for grub-devel@gnu.org; Wed, 18 Aug 2010 15:28:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OloJc-0006ln-Ug
	for grub-devel@gnu.org; Wed, 18 Aug 2010 15:28:50 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:33788)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OloJc-0006lj-Pz
	for grub-devel@gnu.org; Wed, 18 Aug 2010 15:28:48 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 554E26BA41
	for <grub-devel@gnu.org>; Wed, 18 Aug 2010 15:28:48 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 477F76BA42; Wed, 18 Aug 2010 15:28:48 -0400 (EDT)
Date: Wed, 18 Aug 2010 15:28:48 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100818192848.GJ2632@caffeine.csclub.uwaterloo.ca>
References: <4C698F9F.1080609@post.cz>
	<AANLkTin8fYqFLm7A4J_jSYxa5tsFhGKR99wE8LjVNZ9r@mail.gmail.com>
	<AANLkTikQNgE+ARrja6npqrRVO_DY9m2nquxF+Q92G5YE@mail.gmail.com>
	<20100818144402.GD2632@caffeine.csclub.uwaterloo.ca>
	<AANLkTinCd9o7iJT+f9QPB2sQ+KapX2L5SQ7EsP-Rp3xb@mail.gmail.com>
	<20100818175726.GF2632@caffeine.csclub.uwaterloo.ca>
	<AANLkTin4ovShRK8GarxQp+coi0S7asNSqFdLRjGx4qp7@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTin4ovShRK8GarxQp+coi0S7asNSqFdLRjGx4qp7@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: my thoughts about grub 2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 18 Aug 2010 19:28:51 -0000

On Thu, Aug 19, 2010 at 04:47:06AM +0930, Brendan Trotter wrote:
> You missed my point - it doesn't work for Unix clones either. You
> could even have 2 copies of the exact same OS (something like Ubuntu)
> installed on the same computer (in different partitions), and it fails
> because both copies of the OS can't share the same "/etc". Any changes
> to "/etc" done by one copy won't be seen by the other copy.
> 
> A few sayings come to mind:
> - "Write programs that do one thing and do it well" (
> http://en.wikipedia.org/wiki/Unix_philosophy )
> - "jack of all trades" (
> http://en.wikipedia.org/wiki/Jack_of_all_trades,_master_of_none )
> 
> A boot manager can be very simple to install and very simple to
> configure. You should probably take a look at a few (I created a list
> including URLs earlier). A few of them even claimed to have "single
> click configuration" because they automatically detect installed OSs.

Then install a boot manager, and install grub2 for each unix clone you
want to boot seperately, and let the boot manager pick which grub2 install
to boot, and then let each unix clone manage their own grub2 config for
their kernels to boot.  grub is very much a boot loader.  It has some
support for booting other partitions, but the primary thing is to be a
boot loader.

> A pure boot loader (something without "boot manager" features, that is
> designed specifically for one OS only) typically needs a single
> command to install and doesn't need any configuration.

It needs config for which kernels or other things to boot.  Even ntldr
has a boot config file on windows.  The only ones that don't need config
are those that have no options (like the DOS boot loader).

> SYSLINUX is a collection of pure boot loaders. ELILO is a pure boot
> loader too. In the old days so was loadlin. If I remember correctly,
> early versions of Linux also had a boot loader built directly into the
> kernel (but I think that was only for booting from floppies). GRUB,
> LILO, SILO and PALO are a mixture. I can't think of any other Linux
> loaders.

isolinux certainly has a config file and supports lists of kernels and
options, so no syslinux is far from pure.  loadlin is, given it's config
was whatever arguments you passed it.  Not sure about elilo, although I
suspect it has a config somewhere to tell it which kernels to load again.
The kernel's floppy boot (which is long gone) could be considered a pure
boot loader.  Almost all are at least configurable.  Many are also able
to chainload other partitions or drives.  Few are pure boot loading on
any OS.

-- 
Len Sorensen

