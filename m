Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OiUX2-0001cL-9z
	for mharc-grub-devel@gnu.org; Mon, 09 Aug 2010 11:44:56 -0400
Received: from [140.186.70.92] (port=38311 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OiUWz-0001at-DS
	for grub-devel@gnu.org; Mon, 09 Aug 2010 11:44:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OiUWy-0000uQ-Dv
	for grub-devel@gnu.org; Mon, 09 Aug 2010 11:44:53 -0400
Received: from statsclub.uwaterloo.ca ([129.97.134.17]:35083
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OiUWy-0000uM-Bg
	for grub-devel@gnu.org; Mon, 09 Aug 2010 11:44:52 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id EBBC86741
	for <grub-devel@gnu.org>; Mon,  9 Aug 2010 11:44:51 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id D98AE6FD8; Mon,  9 Aug 2010 11:44:51 -0400 (EDT)
Date: Mon, 9 Aug 2010 11:44:51 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100809154451.GU2632@caffeine.csclub.uwaterloo.ca>
References: <20100723135737.GK2632@caffeine.csclub.uwaterloo.ca>
	<20100723153925.GL2632@caffeine.csclub.uwaterloo.ca>
	<4C49CB17.5040307@gmail.com>
	<20100723173608.GM2632@caffeine.csclub.uwaterloo.ca>
	<20100723175634.GO2632@caffeine.csclub.uwaterloo.ca>
	<20100723183548.GQ2632@caffeine.csclub.uwaterloo.ca>
	<20100723200256.GR2632@caffeine.csclub.uwaterloo.ca>
	<4C503E55.7030300@gmail.com>
	<20100728144516.GA2632@caffeine.csclub.uwaterloo.ca>
	<1280523897.6717.2.camel@abranches-laptop>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1280523897.6717.2.camel@abranches-laptop>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub2 on power6 box.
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
X-List-Received-Date: Mon, 09 Aug 2010 15:44:54 -0000

On Fri, Jul 30, 2010 at 06:04:57PM -0300, Manoel Rebelo Abraches wrote:
> OF can understand FAT12 filesystem. So the procedure is to mount a FAT12 partition in /boot/grub and then run
> grub-install (I have done this before and I boot trough the FAT12
> partition). You could do something like:
> 
> boot hd:1,grub

Doesn't work on an IBM pSeries.  So it seems _some_ OF designs support
FAT12.  IBMs does not or at least not with that syntax.

FAT12 didn't help.  It simply won't do it.  Putting grub raw on a PReP
boot partition does work though.

-- 
Len Sorensen

