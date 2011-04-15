Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QAotv-0007K0-0M
	for mharc-grub-devel@gnu.org; Fri, 15 Apr 2011 15:41:55 -0400
Received: from eggs.gnu.org ([140.186.70.92]:56832)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1QAots-0007Ju-U0
	for grub-devel@gnu.org; Fri, 15 Apr 2011 15:41:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1QAots-0006Ma-6K
	for grub-devel@gnu.org; Fri, 15 Apr 2011 15:41:52 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:38704)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1QAots-0006MW-3w
	for grub-devel@gnu.org; Fri, 15 Apr 2011 15:41:52 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 57957120B; Fri, 15 Apr 2011 15:41:51 -0400 (EDT)
Date: Fri, 15 Apr 2011 15:41:51 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Make grub treat a virtual hard disk as a physical hard disk
Message-ID: <20110415194151.GP343@caffeine.csclub.uwaterloo.ca>
References: <BANLkTin7C4gkc5wEbGY9NQDCxP2B_KHjYQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <BANLkTin7C4gkc5wEbGY9NQDCxP2B_KHjYQ@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Apr 2011 19:41:53 -0000

On Fri, Apr 15, 2011 at 03:37:32PM -0400, Swapnesh Chaubal wrote:
> I am working on booting a physical machine using VHD files (regarding which
> I have not accomplished much) and I believe one way to go about it would be
> to make grub treat a virtual hard disk as physical hard disk. This way, the
> physical machine does not need to know what it is booting from and the rest
> of the booting and running should proceed as it normally does.
> 
> Is there any way to achieve this?

And who is going to map the VHD file to the physical disk for the system
running from the VHD file?

You probably could convince grub to read a filesystem, find a vhd file,
teach grub how to parse it and figure out how to find the right offsets
in it to read its filesystem and find the kernel to boot that way, but
you still have the larger problem of then making that kernel work with
a VHD file rather than direct hardware access (in fact it would have to
do both.  Read the physical device and filesystem to get at the vhd and
read that).

I really have to wonder what the point of the exercise is?

-- 
Len Sorensen

