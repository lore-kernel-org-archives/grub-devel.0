Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S622j-0006Nz-2B
	for mharc-grub-devel@gnu.org; Fri, 09 Mar 2012 10:47:45 -0500
Received: from eggs.gnu.org ([208.118.235.92]:58389)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S622g-0006Ng-Nz
	for grub-devel@gnu.org; Fri, 09 Mar 2012 10:47:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S622Z-0007O8-Ap
	for grub-devel@gnu.org; Fri, 09 Mar 2012 10:47:42 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:41854)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S622Z-0007O1-6l
	for grub-devel@gnu.org; Fri, 09 Mar 2012 10:47:35 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 392E3E1D; Fri,  9 Mar 2012 10:47:34 -0500 (EST)
Date: Fri, 9 Mar 2012 10:47:34 -0500
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120309154734.GZ14853@caffeine.csclub.uwaterloo.ca>
References: <20120301194758.GE22241@caffeine.csclub.uwaterloo.ca>
	<4F52947C.3010500@gmail.com>
	<20120305200729.GE14853@caffeine.csclub.uwaterloo.ca>
	<4F58F082.1090504@gmail.com>
	<20120308190102.GT14853@caffeine.csclub.uwaterloo.ca>
	<4F590500.3040101@gmail.com>
	<20120308201506.GU14853@caffeine.csclub.uwaterloo.ca>
	<4F594A95.9060103@gmail.com>
	<20120309153907.GX14853@caffeine.csclub.uwaterloo.ca>
	<20120309154342.GY14853@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120309154342.GY14853@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 09 Mar 2012 15:47:44 -0000

On Fri, Mar 09, 2012 at 10:43:42AM -0500, Lennart Sorensen wrote:
> I keep wondering why it says it adds sda and sdb to md/0 and md/1 but
> never adds sdd to them.  Why does it hate sdd?

One slightly odd thing perhaps is that sda is device 0, sdb is device
1 and sdd is device 4 in the /dev/md1, but on the other hand in md/0,
they are 0, 1 and 2, so at least that has no excuse not to work.

-- 
Len Sorensen

