Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I9NBD-00042K-DQ
	for mharc-grub-devel@gnu.org; Fri, 13 Jul 2007 11:35:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I9NBC-00042A-Jg
	for grub-devel@gnu.org; Fri, 13 Jul 2007 11:35:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I9NBA-00041k-DK
	for grub-devel@gnu.org; Fri, 13 Jul 2007 11:35:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I9NBA-00041e-72
	for grub-devel@gnu.org; Fri, 13 Jul 2007 11:35:36 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I9NB8-0003zs-V4
	for grub-devel@gnu.org; Fri, 13 Jul 2007 11:35:35 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I9NB2-0003kl-Mj
	for grub-devel@gnu.org; Fri, 13 Jul 2007 17:35:29 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I9ND9-0001Vw-KU
	for grub-devel@gnu.org; Fri, 13 Jul 2007 17:37:39 +0200
Date: Fri, 13 Jul 2007 17:37:39 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070713153739.GA5766@aragorn>
References: <b6a2187b0707130505h49c0bc03xc6a766009b8a03f1@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b6a2187b0707130505h49c0bc03xc6a766009b8a03f1@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: grub2 can't boot without active partition on Intel DG965RY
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
X-List-Received-Date: Fri, 13 Jul 2007 15:35:38 -0000

On Fri, Jul 13, 2007 at 08:05:46PM +0800, Jeff Chua wrote:
> I've used grub2 on many Lenovo notebooks and Dell servers without any
> problem, but on the Intel DG965RY motherboard, it can't see the grub
> menu if the grub disk partition is not made active. Error is not boot
> device found. Simply activating the partition (fdisk -> select "a" to
> activate) would boot just fine.
> 
> On other systems, active partition is not needed, and the same USB
> device can boot fine.
> 
> Is this a known problem?
> 
> I'm using latest grub from CVS. July 03 2007.

Sounds like a BIOS bug.  Does GRUB Legacy work when partition is not active?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


