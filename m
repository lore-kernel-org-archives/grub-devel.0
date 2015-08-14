Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZQKOE-0002Fg-Ux
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2015 15:11:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35638)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1ZQKO9-0002Dx-2K
	for grub-devel@gnu.org; Fri, 14 Aug 2015 15:11:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1ZQKO5-00045K-Ns
	for grub-devel@gnu.org; Fri, 14 Aug 2015 15:11:37 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:47526)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1ZQKO5-00045D-K9
	for grub-devel@gnu.org; Fri, 14 Aug 2015 15:11:33 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id 0862E20314
	for <grub-devel@gnu.org>; Fri, 14 Aug 2015 15:11:32 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Fri, 14 Aug 2015 15:11:32 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Fri, 14 Aug 2015 15:11:32 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: i386-pc target and no block lists
Message-ID: <20150814191131.GO29198@csclub.uwaterloo.ca>
References: <20150814122923.GA14446@aepfle.de>
	<20150814164457.GN29198@csclub.uwaterloo.ca>
	<55CE23D4.7050108@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <55CE23D4.7050108@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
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
X-List-Received-Date: Fri, 14 Aug 2015 19:11:41 -0000

On Fri, Aug 14, 2015 at 08:22:28PM +0300, Andrei Borzenkov wrote:
> 
> 
> On 14.08.2015 19:44, Lennart Sorensen wrote:
> >
> >Certainly Debian by default installs grub to the MBR (aka the disk),
> >not to the partition.  I would be surprised if any other distribution
> >does it differently.
> >
> 
> openSUSE suggests partition by default. It makes sense for dual boot with
> Windows as it allows easy switch between them (Windows gets rather upset
> during updates installation when boot configuration changes).

I have not had an issue with that in years.  10 years ago I would agree
and I did use the partition back then, but I even managed to upgrade
from windows 7 to windows 10 on my dual boot system and windows didn't
even blink and left grub in charge much to my surprise.

So if openSUSE suggest the partition, then they are very out of date
and making a bad recomendation.

-- 
Len Sorensen

