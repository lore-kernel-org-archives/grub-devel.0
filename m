Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hc084-00008L-Ek
	for mharc-grub-devel@gnu.org; Thu, 12 Apr 2007 10:18:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hc082-00007G-TZ
	for grub-devel@gnu.org; Thu, 12 Apr 2007 10:18:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hc080-0008VQ-Bd
	for grub-devel@gnu.org; Thu, 12 Apr 2007 10:18:25 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hc07z-0008Uz-Fq
	for grub-devel@gnu.org; Thu, 12 Apr 2007 10:18:23 -0400
Received: from mx52.ms.so-net.ne.jp ([202.238.83.2])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <h-ozeki@ck2.so-net.ne.jp>) id 1Hc03o-0002MC-1A
	for grub-devel@gnu.org; Thu, 12 Apr 2007 10:14:04 -0400
Received: from temjin (pddf819.gifunt01.ap.so-net.ne.jp [218.221.248.25])
	by mx52.ms.so-net.ne.jp  with ESMTP id l3CEDaZi020750
	for <grub-devel@gnu.org>; Thu, 12 Apr 2007 23:13:50 +0900 (JST)
From: "Hitoshi Ozeki" <h-ozeki@ck2.so-net.ne.jp>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Thu, 12 Apr 2007 23:13:55 +0900
Message-ID: <000001c77d0c$d51a7930$030010ac@ozeki>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6822
Importance: Normal
Thread-Index: Acd9DMx1/PLZmetNREOJk54yqjTyfg==
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.3028
X-detected-kernel: Solaris 9.1
Subject: When PC BIOS reports overlapped memory regions, GRUB2 works wrong.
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
X-List-Received-Date: Thu, 12 Apr 2007 14:18:27 -0000

Hello, all


Please look at 'grub-1.95/kern/i386/pc/init.c'.

-begin----------------------------------
  /* Merge overlaps.  */
  for (i = 0; i < num_regions - 1; i++)
    if (mem_regions[i].addr + mem_regions[i].size >= mem_regions[i +
1].addr)
      {
	j = i + 1;
	
	if (mem_regions[i].addr + mem_regions[i].size
	    < mem_regions[j].addr + mem_regions[j].size)
	  mem_regions[i].size = (mem_regions[j].addr + mem_regions[j].size
				 - mem_regions[i].addr);

	grub_memmove (mem_regions + j, mem_regions + j + 1,
		      (num_regions - j - 1) * sizeof (struct mem_region));
	i--;
      }
-end------------------------------------

This cord merges overlapped memory regions.
However, the number of regions do not decrease though I merged it.

I write below a more right code.

-begin----------------------------------
  /* Merge overlaps.  */
  for (i = 0; i < num_regions - 1; i++)
    if (mem_regions[i].addr + mem_regions[i].size >= mem_regions[i +
1].addr)
      {
	j = i + 1;
	
	if (mem_regions[i].addr + mem_regions[i].size
	    < mem_regions[j].addr + mem_regions[j].size)
	  mem_regions[i].size = (mem_regions[j].addr + mem_regions[j].size
				 - mem_regions[i].addr);

	grub_memmove (mem_regions + j, mem_regions + j + 1,
		      (num_regions - j - 1) * sizeof (struct mem_region));
	i--;
	num_regions--;
      }
-end------------------------------------


-- 
 Hitoshi Ozeki h-ozeki@ck2.so-net.ne.jp




