Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K70wL-0002Wk-9H
	for mharc-grub-devel@gnu.org; Fri, 13 Jun 2008 00:31:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K70wK-0002Wd-1m
	for grub-devel@gnu.org; Fri, 13 Jun 2008 00:31:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K70wI-0002WM-Qo
	for grub-devel@gnu.org; Fri, 13 Jun 2008 00:31:03 -0400
Received: from [199.232.76.173] (port=44896 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K70wI-0002WJ-Kn
	for grub-devel@gnu.org; Fri, 13 Jun 2008 00:31:02 -0400
Received: from c60.cesmail.net ([216.154.195.49]:59647)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K70wI-00037e-CQ
	for grub-devel@gnu.org; Fri, 13 Jun 2008 00:31:02 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 13 Jun 2008 00:31:01 -0400
Received: from pool-96-227-17-117.phlapa.east.verizon.net
	(pool-96-227-17-117.phlapa.east.verizon.net [96.227.17.117]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 13 Jun 2008
	00:31:01 -0400
Message-ID: <20080613003101.fwx0nb86ckk08cgk-cebfxv@webmail.spamcop.net>
Date: Fri, 13 Jun 2008 00:31:01 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20080604233536.GA21711@thorin>
	<ca0f59980806091130n679c5d6av7301ccc738d92699@mail.gmail.com>
	<ca0f59980806100016k4f1307a9y16a260aab94a7887@mail.gmail.com>
	<1213122389.2348.21.camel@dv>
	<ca0f59980806101151m34dcd9a0pd575051d6f01398e@mail.gmail.com>
	<1213138695.2345.4.camel@dv>
	<ca0f59980806102225i3cd88ef2o7369981219e2f117@mail.gmail.com>
	<20080612022223.4xwra53cw0go0s8w-cebfxv@webmail.spamcop.net>
	<ca0f59980806120251m7d3ef9cbq8c073079c983718f@mail.gmail.com>
	<1213287918.20094.4.camel@dv>
	<ca0f59980806122048n799ef52eue7af82888e0f0fee@mail.gmail.com>
In-Reply-To: <ca0f59980806122048n799ef52eue7af82888e0f0fee@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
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
X-List-Received-Date: Fri, 13 Jun 2008 04:31:04 -0000

Quoting Bean <bean123ch@gmail.com>:

> After more thoughts, I think the current method still have problem.
> grub_disk_read reads up to 8192 bytes at a time, which can be larger
> than the block size.

But we never ask grub_disk_read() to read across the block boundary in  
grub_fshelp_read().  The code takes care of it.  I assume  
grub_disk_read() would not write more than requested to the buffer.

> Unless all or none of the sectors in the same
> block is mapped, we end up reading the wrong sector. So we need to do
> the mapping inside grub_disk_read.

But mapping is done for blocks, not for sectors.   
grub_fshelp_map_block() clearly assumes that for every filesystem.

-- 
Regards,
Pavel Roskin


