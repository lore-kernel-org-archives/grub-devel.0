Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q52jV-0003yI-R6
	for mharc-grub-devel@gnu.org; Wed, 30 Mar 2011 17:15:17 -0400
Received: from [140.186.70.92] (port=58091 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q52jT-0003xl-4k
	for grub-devel@gnu.org; Wed, 30 Mar 2011 17:15:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Q52jR-00057b-UI
	for grub-devel@gnu.org; Wed, 30 Mar 2011 17:15:15 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:57034)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Q52jR-00057W-RR
	for grub-devel@gnu.org; Wed, 30 Mar 2011 17:15:13 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 9C40212A2; Wed, 30 Mar 2011 17:15:12 -0400 (EDT)
Date: Wed, 30 Mar 2011 17:15:12 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20110330211512.GD343@caffeine.csclub.uwaterloo.ca>
References: <AANLkTinjY+y-xtZYT5y_6JMg_bQWmYo+rom0nHKfB_a6@mail.gmail.com>
	<242020.13556.qm@web63505.mail.re1.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <242020.13556.qm@web63505.mail.re1.yahoo.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Subject: Re: Out of Memory Error
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 30 Mar 2011 21:15:16 -0000

On Wed, Mar 30, 2011 at 06:27:43AM -0700, Gus Zernial wrote:
> I can believe it's a BIOS problem, but ... 120 GB is a "large drive"?

I am currently dealing with 'out of disk' on a CM-iTC using a phoenix
bios and the brand new atom chip.  Works fine up to 8GB, but at 40GB
or other higher places on an 80GB SATA drive the BIOS returns error and
hence grub says 'out of disk'.

I am amazed how many long solved problems BIOS makers can keep causing.

-- 
Len Sorensen

