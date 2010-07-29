Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OeV4a-00066Y-VJ
	for mharc-grub-devel@gnu.org; Thu, 29 Jul 2010 11:31:05 -0400
Received: from [140.186.70.92] (port=49379 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OeV4X-00065P-Tw
	for grub-devel@gnu.org; Thu, 29 Jul 2010 11:31:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OeV4U-0007kn-A9
	for grub-devel@gnu.org; Thu, 29 Jul 2010 11:31:01 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:41134)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OeV4U-0007kR-7D
	for grub-devel@gnu.org; Thu, 29 Jul 2010 11:30:58 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 32B7DCE9B
	for <grub-devel@gnu.org>; Thu, 29 Jul 2010 11:30:57 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 258B1CE9C; Thu, 29 Jul 2010 11:30:57 -0400 (EDT)
Date: Thu, 29 Jul 2010 11:30:57 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100729153057.GN2632@caffeine.csclub.uwaterloo.ca>
References: <20100728150037.GC2632@caffeine.csclub.uwaterloo.ca>
	<20100728155158.GE2632@caffeine.csclub.uwaterloo.ca>
	<4C505B37.2020009@gmail.com>
	<20100728170155.GG2632@caffeine.csclub.uwaterloo.ca>
	<4C5064F0.6000501@gmail.com>
	<20100728174219.GI2632@caffeine.csclub.uwaterloo.ca>
	<20100728175237.GJ2632@caffeine.csclub.uwaterloo.ca>
	<4C507426.1000209@gmail.com>
	<20100728184936.GK2632@caffeine.csclub.uwaterloo.ca>
	<4C50972F.8080300@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4C50972F.8080300@gmail.com>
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
X-List-Received-Date: Thu, 29 Jul 2010 15:31:03 -0000

On Wed, Jul 28, 2010 at 04:46:39PM -0400, Doug Nazar wrote:
>  On 2010-07-28 2:49 PM, Lennart Sorensen wrote:
>>
>> mdadm: device 1 in /dev/md/0 has wrong state in superblock, but /dev/sdb2 seems ok
>> mdadm: /dev/md/0 has been started with 2 drives.
>
> Ok, it was an endian issue. Here's the patch.
>
> Doug
>

> --- mdadm-3.1.2/super1.c	2010-03-09 18:26:44.000000000 -0500
> +++ mdadm-3.1.2.dev/super1.c	2010-07-28 16:41:41.000000000 -0400
> @@ -673,10 +673,10 @@
>  		int d = info->disk.number;
>  		int want;
>  		if (info->disk.state == 6)
> -			want = __cpu_to_le32(info->disk.raid_disk);
> +			want = info->disk.raid_disk;
>  		else
>  			want = 0xFFFF;
> -		if (sb->dev_roles[d] != want) {
> +		if (__le16_to_cpu(sb->dev_roles[d]) != want) {
>  			sb->dev_roles[d] = want;
>  			rv = 1;
>  		}

Great.  That works.  Have you submitted that to the mdadm developers?

-- 
Len Sorensen

