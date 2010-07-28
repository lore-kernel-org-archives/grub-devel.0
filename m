Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oe8zD-000454-Qx
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2010 11:56:03 -0400
Received: from [140.186.70.92] (port=48729 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oe8zB-00044w-IV
	for grub-devel@gnu.org; Wed, 28 Jul 2010 11:56:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Oe8zA-0004Ji-JN
	for grub-devel@gnu.org; Wed, 28 Jul 2010 11:56:01 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:40595)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Oe8zA-0004Jb-HA
	for grub-devel@gnu.org; Wed, 28 Jul 2010 11:56:00 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 08B2B25A8
	for <grub-devel@gnu.org>; Wed, 28 Jul 2010 11:55:57 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 915386829; Wed, 28 Jul 2010 11:55:45 -0400 (EDT)
Date: Wed, 28 Jul 2010 11:55:44 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100728155544.GF2632@caffeine.csclub.uwaterloo.ca>
References: <4C4E2FC5.10607@gmail.com>
	<20100727152625.GX2632@caffeine.csclub.uwaterloo.ca>
	<4C4FEF8C.5060200@gmail.com>
	<20100728150037.GC2632@caffeine.csclub.uwaterloo.ca>
	<4C505220.20101@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4C505220.20101@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Big Endian fix patch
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
X-List-Received-Date: Wed, 28 Jul 2010 15:56:03 -0000

On Wed, Jul 28, 2010 at 11:52:00AM -0400, Doug Nazar wrote:
> It only mattered for multipath. Which is a kind of raid1 setup. Grub  
> doesn't handle it too well since the underlying device is the same and  
> has the same disk number. Before we'd overwrite the old path with the  
> last path found and incorrectly increase nr_devs. With my patch we just  
> ignore additional drives. So we'll die if we lose the path while booting  
> but otherwise it'll find at least one of the paths.

OK, that's what I thought.

> No. This would only affect the disk cache subsystem (since the hash  
> struct pointer was used as the disk id) and we'd be comparing the  
> devpath with random memory.

OK.  I can live with having to create a devalias for now.

> I've got a basic idea how it all hangs together internally and I started  
> to fix a few things in OpenBios but discovered the current source  
> doesn't work with QEMU 0.12.5. "boot" stopped working and if I used  
> "load" it started to work then complained that it was trying to  
> overwrite OpenBios. Since I have no idea how the memory is supposed to  
> be laid out I kinda backed away. Besides, Forth is not my first choice  
> of languages to figure out.

Yeah that's what I decided too last time I tried to fix a bug in OpenBios
for qemu.

> Thanks for testing,

No problem.

-- 
Len Sorensen

