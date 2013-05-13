Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UbwDZ-0007LD-4J
	for mharc-grub-devel@gnu.org; Mon, 13 May 2013 13:07:21 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55200)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UbwDV-0007Kj-TI
	for grub-devel@gnu.org; Mon, 13 May 2013 13:07:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UbwDU-0004Uo-Oq
	for grub-devel@gnu.org; Mon, 13 May 2013 13:07:17 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:43970)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UbwDU-0004Uh-LW
	for grub-devel@gnu.org; Mon, 13 May 2013 13:07:16 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id 9A16B20725
	for <grub-devel@gnu.org>; Mon, 13 May 2013 13:07:14 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Mon, 13 May 2013 13:07:14 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Mon, 13 May 2013 13:07:14 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Where is GRUB development?
Message-ID: <20130513170714.GC14305@csclub.uwaterloo.ca>
References: <CAKRnqN+x-DHm69TyKM-XCPQ6MeJWpa29ALe77o5aLGh+sFTd8w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAKRnqN+x-DHm69TyKM-XCPQ6MeJWpa29ALe77o5aLGh+sFTd8w@mail.gmail.com>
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
X-List-Received-Date: Mon, 13 May 2013 17:07:20 -0000

On Mon, May 13, 2013 at 09:24:34AM -0700, Bruce Korb wrote:
> I've been Googling around to no particular avail.  I have this
> _really_ difficult problem.  I need to boot into single user mode and
> GRUB2 has made it so difficult that I am unable to accomplish that.  I
> am sure there are reasons for obscuring the obvious in this way, but
> such reasons escape me.  If anyone here is still doing GRUB2
> development, *please* consider an enhancement to the interface that
> will make it obvious and easy to boot into run levels 1 and 3 as well
> as 5.  Thank you.

That's a kernel command line issue, and something every distribution I
have ever used took care of automatically by creating extra grub menu
entries with the correct arguments.

Nothing to do with grub other than grub happens to do what you tell it
in the config.

So grub has done nothing to make it difficult since it has never been
a grub issue.

-- 
Len Sorensen

