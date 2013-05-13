Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ubz9h-0007jW-8a
	for mharc-grub-devel@gnu.org; Mon, 13 May 2013 16:15:33 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38676)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Ubz9c-0007ch-Ls
	for grub-devel@gnu.org; Mon, 13 May 2013 16:15:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Ubz9b-0004dr-7x
	for grub-devel@gnu.org; Mon, 13 May 2013 16:15:28 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:53848)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Ubz9b-0004dg-2U
	for grub-devel@gnu.org; Mon, 13 May 2013 16:15:27 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id 6D0A620725
	for <grub-devel@gnu.org>; Mon, 13 May 2013 16:15:25 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Mon, 13 May 2013 16:15:25 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Mon, 13 May 2013 16:15:25 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Where is GRUB development?
Message-ID: <20130513201525.GF14305@csclub.uwaterloo.ca>
References: <CAKRnqN+x-DHm69TyKM-XCPQ6MeJWpa29ALe77o5aLGh+sFTd8w@mail.gmail.com>
	<20130513170714.GC14305@csclub.uwaterloo.ca>
	<20130513220941.391f464d@opensuse.site>
	<20130513181650.GD14305@csclub.uwaterloo.ca>
	<8128A0F8-F629-413E-BA71-C2F180172551@colorremedies.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8128A0F8-F629-413E-BA71-C2F180172551@colorremedies.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 129.97.134.52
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
X-List-Received-Date: Mon, 13 May 2013 20:15:31 -0000

On Mon, May 13, 2013 at 12:39:39PM -0600, Chris Murphy wrote:
> Slightly different are the syntax changes between versions of GRUB 1.xx that caused even grubby to puke. The difference in syntax between 0.97 and 2 are monumental, unless you're a scripting nerd. If you're a regular user, the whole linux boot loader experience is offensive. It's extraordinarily user hostile.

Certainly the syntax changed as new features were added.  Grub 2 can
boot a lot more OSs than grub 0.97 could.

> Simple is pressing and holding an s key during boot to get single user mode.

Nothing prevents the user space from choosing to implement that in init.
In fact I have seen some systems have an 'interactive' startup by doing
something like that.

Single user is simply another mode of user space, and the kernel doesn't
know or care about it and neither does the boot loader.

-- 
Len Sorensen

