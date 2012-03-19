Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S9k8P-00054G-KK
	for mharc-grub-devel@gnu.org; Mon, 19 Mar 2012 17:28:57 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39590)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S9k8M-0004y9-Lp
	for grub-devel@gnu.org; Mon, 19 Mar 2012 17:28:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S9k8K-000115-TB
	for grub-devel@gnu.org; Mon, 19 Mar 2012 17:28:54 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:38820)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S9k8K-00010q-PQ
	for grub-devel@gnu.org; Mon, 19 Mar 2012 17:28:52 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 6D33EC785; Mon, 19 Mar 2012 17:28:50 -0400 (EDT)
Date: Mon, 19 Mar 2012 17:28:50 -0400
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120319212850.GE10301@caffeine.csclub.uwaterloo.ca>
References: <4F590500.3040101@gmail.com>
	<20120308201506.GU14853@caffeine.csclub.uwaterloo.ca>
	<4F594A95.9060103@gmail.com>
	<20120309153907.GX14853@caffeine.csclub.uwaterloo.ca>
	<20120309154342.GY14853@caffeine.csclub.uwaterloo.ca>
	<4F5A2667.1000908@gmail.com>
	<20120309160538.GA14853@caffeine.csclub.uwaterloo.ca>
	<4F5A48CF.50607@gmail.com>
	<20120309183946.GB14853@caffeine.csclub.uwaterloo.ca>
	<20120309203757.GC14853@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120309203757.GC14853@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, Marco d'Itri <md@Linux.IT>,
	The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 19 Mar 2012 21:28:56 -0000

On Fri, Mar 09, 2012 at 03:37:57PM -0500, Lennart Sorensen wrote:
> Interestingly after poking at reading all the disks and poking mdadm
> --examine and --detail, now grub-prob likes md1, but still dislikes md0.
> 
> root@rceng03new:/tmp# /usr/sbin/grub-probe --device-map= --target=abstraction --device /dev/md1 
> diskfilter mdraid1x raid5rec 
> root@rceng03new:/tmp# /usr/sbin/grub-probe --device-map= --target=abstraction --device /dev/md0 
> /usr/sbin/grub-probe: error: Couldn't find physical volume `(null)'. Check your device.map.
> 
> md1 was failing before with the same grub code.
> 
> I don't get it.  I wonder if there is any known issues in 2.6.32 kernel
> and/or mdadm - v3.1.4 - 31st August 2010

Any suggestion for how to try and debug this myself, like which
file/function to start debuging at?  I would like to put this machine
in to production use soon, but I would also like to take this chance to
fix the bug in grub first.

-- 
Len Sorensen

