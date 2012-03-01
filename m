Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S3CTn-0005SM-GY
	for mharc-grub-devel@gnu.org; Thu, 01 Mar 2012 15:19:59 -0500
Received: from eggs.gnu.org ([208.118.235.92]:54954)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3CTR-0004x8-Hg
	for grub-devel@gnu.org; Thu, 01 Mar 2012 15:19:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3CTP-0006Zr-S4
	for grub-devel@gnu.org; Thu, 01 Mar 2012 15:19:37 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:60554)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3CTP-0006ZX-OP
	for grub-devel@gnu.org; Thu, 01 Mar 2012 15:19:35 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 53D461603; Thu,  1 Mar 2012 15:19:34 -0500 (EST)
Date: Thu, 1 Mar 2012 15:19:34 -0500
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120301201934.GH22241@caffeine.csclub.uwaterloo.ca>
References: <20120301194758.GE22241@caffeine.csclub.uwaterloo.ca>
	<4F4FD706.7030204@gmail.com>
	<20120301201552.GG22241@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120301201552.GG22241@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Thu, 01 Mar 2012 20:19:57 -0000

On Thu, Mar 01, 2012 at 03:15:52PM -0500, Lennart Sorensen wrote:
> Should grub-probe be suggesting checking your device.map if it doesn't
> exist and doesn't need it?  That's confusing.

If I use grub-probe from grub 1.99 I get:

root@rceng03new:~/grub2-1.99# ./build/grub-ieee1275/grub-probe --target=fs --device /dev/md1
ext2
root@rceng03new:~/grub2-1.99# ./build/grub-ieee1275/grub-probe --target=fs --device /dev/md0
ext2
root@rceng03new:~/grub2-1.99# ./build/grub-ieee1275/grub-probe --target=abstraction --device /dev/md1
raid raid5rec mdraid1x 
root@rceng03new:~/grub2-1.99# ./build/grub-ieee1275/grub-probe --target=abstraction --device /dev/md0
raid mdraid1x 

So this seems to be a regression in the current code.

-- 
Len Sorensen

