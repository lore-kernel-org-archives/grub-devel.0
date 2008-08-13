Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTLlm-0006ty-BW
	for mharc-grub-devel@gnu.org; Wed, 13 Aug 2008 15:12:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTLlk-0006tI-MZ
	for grub-devel@gnu.org; Wed, 13 Aug 2008 15:12:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTLlj-0006s4-Db
	for grub-devel@gnu.org; Wed, 13 Aug 2008 15:12:28 -0400
Received: from [199.232.76.173] (port=57994 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTLli-0006rc-Jp
	for grub-devel@gnu.org; Wed, 13 Aug 2008 15:12:26 -0400
Received: from mail1.gleim.com ([209.208.68.245]:46321)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <emallcut@gleim.com>) id 1KTLlh-0004nB-SW
	for grub-devel@gnu.org; Wed, 13 Aug 2008 15:12:26 -0400
Received: by mail1.gleim.com (Postfix, from userid 8)
	id 14BC41142B3; Wed, 13 Aug 2008 15:12:23 -0400 (EDT)
Received: from mail.gleim.com (core.teamgleim.com [172.17.0.231])
	by mail1.gleim.com (Postfix) with ESMTP id EE7761142A1;
	Wed, 13 Aug 2008 15:12:22 -0400 (EDT)
Received: from [172.17.128.107] (edwardallcutt.pc.teamgleim.com
	[172.17.128.107])
	by mail.gleim.com (Postfix) with ESMTP id D10F313FCEEE;
	Wed, 13 Aug 2008 15:12:22 -0400 (EDT)
Message-ID: <48A33216.70106@gleim.com>
Date: Wed, 13 Aug 2008 15:12:22 -0400
From: Edward Allcutt <emallcut@gleim.com>
User-Agent: Thunderbird 2.0.0.16 (Windows/20080708)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <48A30377.2060707@gleim.com>
	<20080813164439.GA3252@thorin>	<48A3140E.8020606@gleim.com>
	<20080813172817.GA13237@thorin>
In-Reply-To: <20080813172817.GA13237@thorin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Cc: 494589@bugs.debian.org
Subject: Re: grub-setup fails with "error message = file not found"
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 13 Aug 2008 19:12:29 -0000

Robert Millan wrote:
> On Wed, Aug 13, 2008 at 01:04:14PM -0400, Edward Allcutt wrote:
>> Robert Millan wrote:
>>> I suggest you allow GRUB to embed core.img instead by adding a BIOS boot
>>> partitition using Parted.  We still need to trace down the problem with
>>> blocklists, but this will tell us whether the problem is related to this
>>> or something else.
>> I set the "boot" flag for /dev/sda1 using parted. I hope this is what 
>> you meant. grub-setup still fails with the same error and it still 
>> mentions "will leave the core image on the filesystem".
> 
> The "boot" flag on GPT means "EFI system partition" (this is admittedly
> confusing).  There's a flag for bios boot, but only in recent versions of
> Parted.  But of course, I wouldn't do that to your existing sda1 unless
> you want it to be wiped with GRUB code.
I wish there were another tool supporting GPT. parted is a real pain to 
use. Still I've got a dedicated "BIOS boot" partition now and grub-setup 
  seems happy to embed core.img on it without any errors.

While my problem is resolved it seems like there's still an annoying bug 
in either the ext2 driver or whatever else is involved in generating 
blocklists.

Thanks for the quick responses :)

-- 
Edward Allcutt
Network Operations


