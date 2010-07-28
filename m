Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OeF4J-0001Zr-NA
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2010 18:25:43 -0400
Received: from [140.186.70.92] (port=38382 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OeF4G-0001YI-Vi
	for grub-devel@gnu.org; Wed, 28 Jul 2010 18:25:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OeF4F-00028q-QD
	for grub-devel@gnu.org; Wed, 28 Jul 2010 18:25:40 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:54570)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OeF4F-00028d-M3
	for grub-devel@gnu.org; Wed, 28 Jul 2010 18:25:39 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 03D67CC02
	for <grub-devel@gnu.org>; Wed, 28 Jul 2010 18:25:39 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id ECA8CCCDB; Wed, 28 Jul 2010 18:25:38 -0400 (EDT)
Date: Wed, 28 Jul 2010 18:25:38 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100728222538.GM2632@caffeine.csclub.uwaterloo.ca>
References: <20100728150037.GC2632@caffeine.csclub.uwaterloo.ca>
	<20100728155158.GE2632@caffeine.csclub.uwaterloo.ca>
	<4C505B37.2020009@gmail.com>
	<20100728170155.GG2632@caffeine.csclub.uwaterloo.ca>
	<4C5064F0.6000501@gmail.com>
	<20100728174219.GI2632@caffeine.csclub.uwaterloo.ca>
	<20100728175237.GJ2632@caffeine.csclub.uwaterloo.ca>
	<4C507426.1000209@gmail.com>
	<20100728184936.GK2632@caffeine.csclub.uwaterloo.ca>
	<4C508ED2.3030402@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4C508ED2.3030402@gmail.com>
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
X-List-Received-Date: Wed, 28 Jul 2010 22:25:42 -0000

On Wed, Jul 28, 2010 at 04:10:58PM -0400, Doug Nazar wrote:
>  On 2010-07-28 2:49 PM, Lennart Sorensen wrote:
>>
>> mdadm: device 1 in /dev/md/0 has wrong state in superblock, but /dev/sdb2 seems
> Ok, I think this is a bug in mdadm. I couldn't replicate it on a x86 box  
> but then tried it in the ppc image and it got the same message. Not sure  
> if it's because of an endian issue or version issue my x86 boxes have  
> version 3.1.2 while the Ubuntu ppc is running 2.6.7.1.
>
> The error seems kinda strange as devices are 0 numbered so sdb2 is  
> probably device 1 (I assume sda2 is device 0). Unfortunately the mdadm  
> source has half a dozen structs with the same members so it's almost  
> impossible to grep for where things are. It looks like that error  
> happens when it's detecting if the drives are in the right roles.  
> There's a __cpu_to_le32 that seems suspicious to me (super1.c:676).
>
> What version of mdadm do you have?

3.0.3.

>> That's the first raid1.
>>
> The superblocks are correct.

Well that's good.  They do appear to work.

-- 
Len Sorensen

