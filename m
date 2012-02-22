Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0GvO-0001g4-Tz
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 13:28:22 -0500
Received: from eggs.gnu.org ([140.186.70.92]:48636)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0GvJ-0001a2-8d
	for grub-devel@gnu.org; Wed, 22 Feb 2012 13:28:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0GvA-0005ii-1M
	for grub-devel@gnu.org; Wed, 22 Feb 2012 13:28:17 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:35865
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0Gv9-0005iK-UL
	for grub-devel@gnu.org; Wed, 22 Feb 2012 13:28:08 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 0DB0811CE2; Wed, 22 Feb 2012 13:28:06 -0500 (EST)
Date: Wed, 22 Feb 2012 13:28:06 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120222182806.GQ24235@caffeine.csclub.uwaterloo.ca>
References: <20120222155041.GF24235@caffeine.csclub.uwaterloo.ca>
	<4F451057.5080404@gmail.com>
	<20120222161854.GG24235@caffeine.csclub.uwaterloo.ca>
	<20120222162522.GH24235@caffeine.csclub.uwaterloo.ca>
	<4F451CD7.9080106@gmail.com>
	<20120222171612.GL24235@caffeine.csclub.uwaterloo.ca>
	<4F452775.9070900@gmail.com>
	<20120222174156.GN24235@caffeine.csclub.uwaterloo.ca>
	<20120222174614.GO24235@caffeine.csclub.uwaterloo.ca>
	<20120222180141.GP24235@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120222180141.GP24235@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Wed, 22 Feb 2012 18:28:21 -0000

On Wed, Feb 22, 2012 at 01:01:41PM -0500, Lennart Sorensen wrote:
> gcc 4.6 on the other hand now seems to compile with -Werror enabled.

Oh the feature for doing multiple #pragma statements throughout the code
is new in gcc 4.6.  It can't be done in earlier versions.  In older
versions whatever you say last applies to the whole file.

Perhaps a slightly ugly solution could solve it by having a #if that
checks that gcc is 4.6 or higher around the #pragma that reenables
the warning.

ie:

#if __GNUC__ > 4 || (__GNUC__ == 4 && __GNUC_MINOR__ >= 6)
#pragma GCC diagnostic error "-Wunsafe-loop-optimizations"
#endif

At least this way you get to have the warning for most of the code on
newer gcc versions, but don't break older gcc versions that are still
in common use.

-- 
Len Sorensen

