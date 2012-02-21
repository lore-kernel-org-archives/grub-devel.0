Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RzvrI-0002ZJ-8U
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 14:58:44 -0500
Received: from eggs.gnu.org ([140.186.70.92]:44394)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RzvrF-0002TN-8L
	for grub-devel@gnu.org; Tue, 21 Feb 2012 14:58:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RzvrE-0002Iu-5y
	for grub-devel@gnu.org; Tue, 21 Feb 2012 14:58:41 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:54389
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RzvrD-0002Il-W3
	for grub-devel@gnu.org; Tue, 21 Feb 2012 14:58:40 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 13B9EF4CC; Tue, 21 Feb 2012 14:58:38 -0500 (EST)
Date: Tue, 21 Feb 2012 14:58:38 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120221195838.GA24235@caffeine.csclub.uwaterloo.ca>
References: <4F43C25C.2040106@gmail.com>
	<20120221161943.GI27742@caffeine.csclub.uwaterloo.ca>
	<4F43CFD0.3010703@gmail.com>
	<20120221184627.GK27742@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120221184627.GK27742@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Tue, 21 Feb 2012 19:58:42 -0000

On Tue, Feb 21, 2012 at 01:46:27PM -0500, Lennart Sorensen wrote:
> That actually seems to have done it.  I am still trying to wrap my head
> around why that made a difference since it appears to be identical code
> moved somewhere else.  It isn't inlined anymore, but should that make
> a big difference?
> 
> Only 509 warnings left (down from 5000 or so).

Using gcc 4.6 drops that to 199 warnings, so gcc 4.4 is a bit more whiny
than 4.6.

-- 
Len Sorensen

