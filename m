Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UbxIu-0007iv-DQ
	for mharc-grub-devel@gnu.org; Mon, 13 May 2013 14:16:56 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55530)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UbxIr-0007il-KL
	for grub-devel@gnu.org; Mon, 13 May 2013 14:16:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UbxIq-0003di-Dd
	for grub-devel@gnu.org; Mon, 13 May 2013 14:16:53 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:54748)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UbxIq-0003dW-9s
	for grub-devel@gnu.org; Mon, 13 May 2013 14:16:52 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id 65F3F20611;
	Mon, 13 May 2013 14:16:50 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Mon, 13 May 2013 14:16:50 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Mon, 13 May 2013 14:16:50 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Where is GRUB development?
Message-ID: <20130513181650.GD14305@csclub.uwaterloo.ca>
References: <CAKRnqN+x-DHm69TyKM-XCPQ6MeJWpa29ALe77o5aLGh+sFTd8w@mail.gmail.com>
	<20130513170714.GC14305@csclub.uwaterloo.ca>
	<20130513220941.391f464d@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20130513220941.391f464d@opensuse.site>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 129.97.134.52
Cc: Bruce Korb <bruce.korb@gmail.com>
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
X-List-Received-Date: Mon, 13 May 2013 18:16:55 -0000

On Mon, May 13, 2013 at 10:09:41PM +0400, Andrey Borzenkov wrote:
> Do you suggest to create extra menu entries for every possible
> combination of kernel parameters?

Yes.  It's not grub's job to know everything about a linux kernel,
or bsd kernel or whatever else you might want to pass.

Runlevels is a user space thing too, and not even a kernel thing, so
even more reason grub knows nothing about it.

> Sometimes we may need to change or augment what is in the config during
> boot as one off action. Without creating configuration file.

Which you can still do.

> Let's be fair.
> 
> Editing grub2 menu entry is far more complicated than even editing plain
> grub legacy menu entry. And most users have never seen even that - they
> know gfxmenu that has input field for extra kernel parameters. So for
> 99% of *users* booting into single user was a matter of pressing "1
> ENTER". Most of them are not even aware that menu entries can be edited
> (because for them gfxmenu *was* grub).

Not really.  Editing in grub2 is not that different from grub 0.97
(although it is slightly different).

I have never used gfxmenu, so no idea what it looks like.

> For them doing anything in grub2 (even as much as forcing system into
> single user) is shocking experience. 

I think you are the one that is being entirely unfair.

Debian auto generates a grub.cfg just fine with a rescue option for each
kernel detected which does single user mode.  It does other options too
if you ask it to.  Pretty darn simple to use.

-- 
Len Sorensen

