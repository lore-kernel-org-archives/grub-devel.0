Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a9b1y-0001Cl-Vw
	for mharc-grub-devel@gnu.org; Thu, 17 Dec 2015 11:03:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44778)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1a9b1w-0001CS-MJ
	for grub-devel@gnu.org; Thu, 17 Dec 2015 11:03:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1a9b1r-0002dw-KN
	for grub-devel@gnu.org; Thu, 17 Dec 2015 11:03:48 -0500
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:57243)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1a9b1r-0002do-9y
	for grub-devel@gnu.org; Thu, 17 Dec 2015 11:03:43 -0500
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id A124420108
	for <grub-devel@gnu.org>; Thu, 17 Dec 2015 11:03:41 -0500 (EST)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Thu, 17 Dec 2015 11:03:41 -0500
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Thu, 17 Dec 2015 11:03:41 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Mouse support for just the wheel and left button.
Message-ID: <20151217160341.GO25177@csclub.uwaterloo.ca>
References: <20151217025233.2fc91690@z68> <56724D85.40407@gmail.com>
	<20151217133410.1aa4817a@z68>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20151217133410.1aa4817a@z68>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Thu, 17 Dec 2015 16:03:49 -0000

On Thu, Dec 17, 2015 at 01:34:10PM +0000, John Murphy wrote:
> I'm able to scroll through entries on pages in my BIOS using the wheel
> (Asus Maximus VII Formula). Not sure if that means anything.

That probably doesn't mean anything.  The firmware can choose to handle
the mouse in any way it wants, but the interface actually provided to
the boot loader through EFI is more limited.

The UEFI spec mentions x, y and z axis for a pointing device and
recommends using z-axis for scrolling, but I don't know if the mouse wheel
would be used as a z-axis, or just button 4 and 5 (which uefi doesn't do,
only left and right).

-- 
Len Sorensen

