Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JRLvT-0003Su-0v
	for mharc-grub-devel@gnu.org; Tue, 19 Feb 2008 01:25:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JRLvR-0003SK-6g
	for grub-devel@gnu.org; Tue, 19 Feb 2008 01:25:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JRLvO-0003OT-H4
	for grub-devel@gnu.org; Tue, 19 Feb 2008 01:25:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JRLvO-0003OL-6b
	for grub-devel@gnu.org; Tue, 19 Feb 2008 01:25:54 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JRLvN-0007jy-Em
	for grub-devel@gnu.org; Tue, 19 Feb 2008 01:25:53 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 19 Feb 2008 01:25:52 -0500
Received: from pool-96-227-20-21.phlapa.east.verizon.net
	(pool-96-227-20-21.phlapa.east.verizon.net [96.227.20.21]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Tue, 19 Feb 2008
	01:25:52 -0500
Message-ID: <20080219012552.07zm93ch40okkosw@webmail.spamcop.net>
Date: Tue, 19 Feb 2008 01:25:52 -0500
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <cuhb85-797.ln1@CPE-124-182-119-184.sa.bigpond.net.au>
	<b80f61010802130841l68c25816v9dc37072a462a373@mail.gmail.com>
	<b80f61010802131050j323fd9fek89cf769377ce0ac7@mail.gmail.com>
	<rieo85-ek6.ln1@CPE-124-182-119-184.sa.bigpond.net.au>
	<47BA2968.3090100@comcast.net>
In-Reply-To: <47BA2968.3090100@comcast.net>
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
Subject: Re: Starting grub 2 from grub legacy?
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
X-List-Received-Date: Tue, 19 Feb 2008 06:25:57 -0000

Quoting George Lengel <lengel1@comcast.net>:

>> What should be the correct lines in /boot/grub/menu.lst to start   
>> grub 2 from grub legacy?
>
> I installed this about two weeks ago and this was the entry that was
> added for me by the process.
>
>
> title           Grb2 chainload
> root            (hd2,6)
> kernel          /boot/grub/core.img
> boot
> savedefault

Yes, I installed both GRUB 1 and GRUB 2, and loading core.img from  
GRUB 1 is working fine.  But GRUB 2 cannot load its own core.img, and  
neither can it load stage2:

grub> multiboot /boot/grub/core.img
error: unknown ELF class
grub> multiboot /boot/grub/stage2
alloc magic is broken at 0x93c50
Aborted. Press any key to exit.

That's current CVS versions of GRUB 1 and GRUB 2.  Compiled on Fedora  
8 x86_64 with all updates.

-- 
Regards,
Pavel Roskin


