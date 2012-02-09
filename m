Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvZkh-00041K-Cx
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2012 14:33:55 -0500
Received: from eggs.gnu.org ([140.186.70.92]:46629)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvZkc-0003zd-2a
	for grub-devel@gnu.org; Thu, 09 Feb 2012 14:33:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvZkW-00042Y-5J
	for grub-devel@gnu.org; Thu, 09 Feb 2012 14:33:50 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:36181
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvZkW-00042L-2t
	for grub-devel@gnu.org; Thu, 09 Feb 2012 14:33:44 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 183378237; Thu,  9 Feb 2012 14:33:02 -0500 (EST)
Date: Thu, 9 Feb 2012 14:33:01 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120209193301.GX27742@caffeine.csclub.uwaterloo.ca>
References: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Thu, 09 Feb 2012 19:33:54 -0000

On Thu, Feb 09, 2012 at 02:02:04PM -0500, Lennart Sorensen wrote:
> I am trying to build a powerpc build using the current bzr tree, and
> have hit a few problems so far.
> 
> I am trying to use gcc-4.4, which seems to cause issues with -Werror.
> I think that is gcc's fault, and --disable-werror gets around that,
> so not a big deal.
> 
> I am hitting bug #35452 of course caused by commit r3826, but even after
> fixing that, commit r38xx does the same thing to another set of files.
> 
> I also hit that grub_arch_dl_get_tramp_got_size isn't defined.  It appears
> it was cleaned up for powerpc as being unused recently, but dl.c still
> says that powerpc has it (along with ia64).  Removing powerpc from:
> 
> #if defined (__ia64__) || defined (__powerpc__)
>   grub_arch_dl_get_tramp_got_size (e, &tramp, &got);
> 
> seems to fix that.
> 
> Should I file bug reports, or will someone just fix these?

grub-probe prints 'raid' rather than 'diskfilter' for the modulename to
use when raid is in use.

-- 
Len Sorensen

