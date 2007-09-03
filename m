Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ISIcJ-0001AG-Kf
	for mharc-grub-devel@gnu.org; Mon, 03 Sep 2007 16:33:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ISIcH-0001AB-W6
	for grub-devel@gnu.org; Mon, 03 Sep 2007 16:33:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ISIcG-00019z-LZ
	for grub-devel@gnu.org; Mon, 03 Sep 2007 16:33:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ISIcG-00019w-GQ
	for grub-devel@gnu.org; Mon, 03 Sep 2007 16:33:48 -0400
Received: from ns39764.ovh.net ([91.121.25.85] helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1ISIcF-0005lt-Rc
	for grub-devel@gnu.org; Mon, 03 Sep 2007 16:33:48 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by kotoba.storever.com (Postfix) with ESMTP id AA1D53EBEA;
	Mon,  3 Sep 2007 22:34:20 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: grub-devel@gnu.org
Date: Mon, 3 Sep 2007 22:33:45 +0200
User-Agent: KMail/1.9.4
References: <000001c77d0c$d51a7930$030010ac@ozeki>
In-Reply-To: <000001c77d0c$d51a7930$030010ac@ozeki>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200709032233.45764.okuji@enbug.org>
X-Detected-Kernel: Linux 2.6 (newer, 3)
Cc: Hitoshi Ozeki <h-ozeki@ck2.so-net.ne.jp>
Subject: Re: When PC BIOS reports overlapped memory regions,
	GRUB2 works wrong.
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
X-List-Received-Date: Mon, 03 Sep 2007 20:33:50 -0000

On Thursday 12 April 2007 16:13, Hitoshi Ozeki wrote:
> I write below a more right code.
>
> -begin----------------------------------
>   /* Merge overlaps.  */
>   for (i = 0; i < num_regions - 1; i++)
>     if (mem_regions[i].addr + mem_regions[i].size >= mem_regions[i +
> 1].addr)
>       {
> 	j = i + 1;
>
> 	if (mem_regions[i].addr + mem_regions[i].size
> 	    < mem_regions[j].addr + mem_regions[j].size)
> 	  mem_regions[i].size = (mem_regions[j].addr + mem_regions[j].size
> 				 - mem_regions[i].addr);
>
> 	grub_memmove (mem_regions + j, mem_regions + j + 1,
> 		      (num_regions - j - 1) * sizeof (struct mem_region));
> 	i--;
> 	num_regions--;
>       }
> -end------------------------------------

Applied. Thank you.

Okuji


