Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D4TkW-0003QX-If
	for mharc-grub-devel@gnu.org; Thu, 24 Feb 2005 19:54:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D4Tk1-0003Hx-Ei
	for grub-devel@gnu.org; Thu, 24 Feb 2005 19:54:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D4Tjt-0003Fj-Nn
	for grub-devel@gnu.org; Thu, 24 Feb 2005 19:53:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D4Tjp-00036p-LY
	for grub-devel@gnu.org; Thu, 24 Feb 2005 19:53:49 -0500
Received: from [32.97.110.131] (helo=e33.co.us.ibm.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1D4TBq-000058-74
	for grub-devel@gnu.org; Thu, 24 Feb 2005 19:18:42 -0500
Received: from westrelay02.boulder.ibm.com (westrelay02.boulder.ibm.com
	[9.17.195.11])
	by e33.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id j1P0Id0D305880
	for <grub-devel@gnu.org>; Thu, 24 Feb 2005 19:18:40 -0500
Received: from d03av04.boulder.ibm.com (d03av04.boulder.ibm.com [9.17.195.170])
	by westrelay02.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j1P0Idov101870
	for <grub-devel@gnu.org>; Thu, 24 Feb 2005 17:18:39 -0700
Received: from d03av04.boulder.ibm.com (loopback [127.0.0.1])
	by d03av04.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j1P0Idvm011074
	for <grub-devel@gnu.org>; Thu, 24 Feb 2005 17:18:39 -0700
Received: from [192.168.0.100] (sig-9-65-60-127.mts.ibm.com [9.65.60.127])
	by d03av04.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j1P0IcHv011071
	for <grub-devel@gnu.org>; Thu, 24 Feb 2005 17:18:39 -0700
Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <200502242030.04298.okuji@enbug.org>
References: <421A4CEA.5030603@yahoo.fr>
	<4ecefea8af9852b4ed0a0b046d73e9ee@penguinppc.org>
	<421D89FF.9010508@yahoo.fr> <200502242030.04298.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <04d445527a7c6174a4040ca0c217751b@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 24 Feb 2005 18:18:41 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619.2)
Subject: Re: [PATCH] dprintf implementation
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
X-List-Received-Date: Fri, 25 Feb 2005 00:54:03 -0000

On Feb 24, 2005, at 1:30 PM, Yoshinori K. Okuji wrote:

> On Thursday 24 February 2005 09:02, Vincent Pelletier wrote:
>> Iirc there were differences of point of view on that matter.
>> Okuji, what do you think about that idea ?
>
> What I said was that you should use strings instead of bit fields.
> [...]
> Here you don't have to use bit fields (such as DEBUG_MODE_FS_BIT) at
> all. When dprintf is called, dprintf simply check if a specified
> category is included in the variable "debug". Like this:

Ah ok, so the call would look like this:
	grub_dprintf("disk", "reading block %i", blockno);

Although that could lend itself to difficult-to-detect typos. Perhaps a 
#define would be useful after all:
	#define GRUB_DBG_DISK "disk"
	grub_dprintf(GRUB_DBG_DISK, "reading block %i", blockno);

Ah, I see Vincent's patch already does what's needed with the 
grub_dprintf macro, so it's just the conditional output he's working on 
in grub_real_dprintf. Sounds good. :)

-Hollis



