Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvaxJ-0004CW-N7
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2012 15:51:01 -0500
Received: from eggs.gnu.org ([140.186.70.92]:33025)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvaxB-0003y9-7n
	for grub-devel@gnu.org; Thu, 09 Feb 2012 15:50:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvax4-0004t1-Pq
	for grub-devel@gnu.org; Thu, 09 Feb 2012 15:50:52 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:35514
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvax4-0004sk-98
	for grub-devel@gnu.org; Thu, 09 Feb 2012 15:50:46 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 3A5208237; Thu,  9 Feb 2012 15:50:45 -0500 (EST)
Date: Thu, 9 Feb 2012 15:50:45 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120209205045.GY27742@caffeine.csclub.uwaterloo.ca>
References: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
	<20120209193301.GX27742@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120209193301.GX27742@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 09 Feb 2012 20:50:58 -0000

On Thu, Feb 09, 2012 at 02:33:01PM -0500, Lennart Sorensen wrote:
> On Thu, Feb 09, 2012 at 02:02:04PM -0500, Lennart Sorensen wrote:
> > I am trying to build a powerpc build using the current bzr tree, and
> > have hit a few problems so far.
> > 
> > I am trying to use gcc-4.4, which seems to cause issues with -Werror.
> > I think that is gcc's fault, and --disable-werror gets around that,
> > so not a big deal.
> > 
> > I am hitting bug #35452 of course caused by commit r3826, but even after
> > fixing that, commit r38xx does the same thing to another set of files.
> > 
> > I also hit that grub_arch_dl_get_tramp_got_size isn't defined.  It appears
> > it was cleaned up for powerpc as being unused recently, but dl.c still
> > says that powerpc has it (along with ia64).  Removing powerpc from:
> > 
> > #if defined (__ia64__) || defined (__powerpc__)
> >   grub_arch_dl_get_tramp_got_size (e, &tramp, &got);
> > 
> > seems to fix that.
> > 
> > Should I file bug reports, or will someone just fix these?
> 
> grub-probe prints 'raid' rather than 'diskfilter' for the modulename to
> use when raid is in use.

grub-install also still (as reported about 2 years ago) tries to use
$grub_device rather than $install_device when getting the partition
table type.

However, I did now manage to boot after fixing that.

So there is a chance I can make a patch to fix grub-install soon so it
actually works on IBM power systems.  Given I have a production machine
and a new machine around for a few days I can experiment until it
is right.

-- 
Len Sorensen

