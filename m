Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TyrE6-0002q6-Bw
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2013 16:54:22 -0500
Received: from eggs.gnu.org ([208.118.235.92]:45920)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TyrE2-0002p5-TY
	for grub-devel@gnu.org; Fri, 25 Jan 2013 16:54:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TyrE1-0007QE-Lp
	for grub-devel@gnu.org; Fri, 25 Jan 2013 16:54:18 -0500
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:52318)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TyrE1-0007Pu-Gm
	for grub-devel@gnu.org; Fri, 25 Jan 2013 16:54:17 -0500
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id EC8592374F
	for <grub-devel@gnu.org>; Fri, 25 Jan 2013 16:54:14 -0500 (EST)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Fri, 25 Jan 2013 16:54:14 -0500
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Fri, 25 Jan 2013 16:54:14 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: SCO Unix
Message-ID: <20130125215414.GK1767@csclub.uwaterloo.ca>
References: <op.wrg22kxixh0hze@dell>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <op.wrg22kxixh0hze@dell>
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
X-List-Received-Date: Fri, 25 Jan 2013 21:54:21 -0000

On Fri, Jan 25, 2013 at 04:09:46PM +0100, GervanDijck wrote:
> Why does FC18 not detect an installed SCO Unix OS , Windows gives no
> problems.
> 
> Can you inform me ?
> 
> Everything with the bootloader goes fine till FC15. With FC16 ,17,
> and 18 the problems start.

Grub does what it is told in the config.

If fedora doesn't put it in the config, then that's fedora's choice.

I suspect given no one uses SCI unix anymore, fedora stopped probing
for it, or at least stopped testing that it worked.

-- 
Len Sorensen

