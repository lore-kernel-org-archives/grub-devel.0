Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1G6E9K-0007uE-SS
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2006 18:16:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1G6E9I-0007u9-Rk
	for grub-devel@gnu.org; Thu, 27 Jul 2006 18:16:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1G6E9G-0007sA-3X
	for grub-devel@gnu.org; Thu, 27 Jul 2006 18:16:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1G6E9F-0007rw-TC
	for grub-devel@gnu.org; Thu, 27 Jul 2006 18:16:05 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1G6EB6-0007Wn-Q7
	for grub-devel@gnu.org; Thu, 27 Jul 2006 18:18:00 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id ABE2B3CA506B3
	for <grub-devel@gnu.org>; Fri, 28 Jul 2006 02:15:33 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 814453CA506B2
	for <grub-devel@gnu.org>; Fri, 28 Jul 2006 02:15:33 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 28 Jul 2006 00:16:02 +0200
User-Agent: KMail/1.8.2
References: <CA502B3E9EE27B4490C87C12E3C7C85111D01D@pdsmsx412.ccr.corp.intel.com>
In-Reply-To: <CA502B3E9EE27B4490C87C12E3C7C85111D01D@pdsmsx412.ccr.corp.intel.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200607280016.02574.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.496335, version=0.17.2
Subject: Re: [BUG] grub-efi memeory map size is too small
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
X-List-Received-Date: Thu, 27 Jul 2006 22:16:09 -0000

On Thursday 20 July 2006 05:35, Mao, Bibo wrote:
> 	In function kern/efi/mm.c, macro MEMORY_MAP_SIZE is defined as
> 0x1000, on some platform, its memory map size is larger than
> MEMORY_MAP_SIZE. And there is another function find_mmap_size which is
> defined in loader/i386/efi/linux.c , I do not know whether this function
> can be put in file mm.c, and get memory_map_size by find_mmap_size
> function.

Clearly, the right way is to resize the buffer, according to information 
returned by EFI. Unfortunately, I don't have an environment that provides a 
memory map larger than one page. Could you make a patch for this problem 
instead of me? Or, I can try to implement it then ask you to test mine.

Thanks,
Okuji


