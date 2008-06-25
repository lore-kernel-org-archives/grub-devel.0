Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBUSd-0000y0-82
	for mharc-grub-devel@gnu.org; Wed, 25 Jun 2008 08:50:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBUSa-0000xe-Lw
	for grub-devel@gnu.org; Wed, 25 Jun 2008 08:50:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBUSV-0000xO-9A
	for grub-devel@gnu.org; Wed, 25 Jun 2008 08:50:51 -0400
Received: from [199.232.76.173] (port=45627 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBUSV-0000xL-1Q
	for grub-devel@gnu.org; Wed, 25 Jun 2008 08:50:47 -0400
Received: from mta11.charter.net ([216.33.127.80]:57078)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KBUSU-0001Yi-Tm
	for grub-devel@gnu.org; Wed, 25 Jun 2008 08:50:47 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta11.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080625125035.QPLX2622.mta11.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Wed, 25 Jun 2008 08:50:35 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080625125035.BLII3194.aarprv06.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Wed, 25 Jun 2008 08:50:35 -0400
Message-ID: <48623F1B.4090801@isaac.cedarswampstudios.org>
Date: Wed, 25 Jun 2008 08:50:35 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>	<ca0f59980806211004wc7ebb31j405201e26833a657@mail.gmail.com>	<4860EE1F.7000207@isaac.cedarswampstudios.org>	<ca0f59980806240612l58f66821jb0225691f107c9ca@mail.gmail.com>	<48612762.1090808@isaac.cedarswampstudios.org>	<ca0f59980806241011p29238a9q5ea4a05c2f2a9467@mail.gmail.com>	<48616E3E.5010508@isaac.cedarswampstudios.org>
	<ca0f59980806242349j376650a9h29920c2aed41b92f@mail.gmail.com>
In-Reply-To: <ca0f59980806242349j376650a9h29920c2aed41b92f@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Wed, 25 Jun 2008 12:50:53 -0000

Bean wrote:
> I take a look at 0.9 source, the handling is the same. Are you sure
> you type the command exactly as it is ?
> 
> appleloader HD
> boot

what should I expect the result to be, given that refit is the only 
thing that's ever touched my MBR since Apple's manufacturing? (so 
there's a fake partition table created by refit's gptsync, and maybe 
there's whatever you were saying about refit using hacks with the mbr to 
boot grub-pc from my third partition, but I've never specifically 
installed any bootloaders to this mbr)

-Isaac


