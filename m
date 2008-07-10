Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KGyaA-0005QF-76
	for mharc-grub-devel@gnu.org; Thu, 10 Jul 2008 12:01:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KGya3-0005PF-Th
	for grub-devel@gnu.org; Thu, 10 Jul 2008 12:01:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KGya0-0005Ob-BK
	for grub-devel@gnu.org; Thu, 10 Jul 2008 12:01:14 -0400
Received: from [199.232.76.173] (port=58557 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KGyZz-0005OU-Bu
	for grub-devel@gnu.org; Thu, 10 Jul 2008 12:01:11 -0400
Received: from mta31.charter.net ([216.33.127.82]:49504)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KGyZz-0007gO-5Z
	for grub-devel@gnu.org; Thu, 10 Jul 2008 12:01:11 -0400
Received: from aarprv04.charter.net ([10.20.200.74]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080710160100.BADG2641.mta31.charter.net@aarprv04.charter.net>
	for <grub-devel@gnu.org>; Thu, 10 Jul 2008 12:01:00 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv04.charter.net with ESMTP
	id <20080710160100.XJWC3533.aarprv04.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Thu, 10 Jul 2008 12:01:00 -0400
Message-ID: <4876323D.6020703@isaac.cedarswampstudios.org>
Date: Thu, 10 Jul 2008 12:01:01 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <48762C0A.9060201@isaac.cedarswampstudios.org>
	<20080710114900.jom7clri80oswosk-cebfxv@webmail.spamcop.net>
In-Reply-To: <20080710114900.jom7clri80oswosk-cebfxv@webmail.spamcop.net>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: [PATCH] GRUB Loading message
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
X-List-Received-Date: Thu, 10 Jul 2008 16:01:18 -0000

Pavel Roskin wrote:
> Quoting Isaac Dupree <id@isaac.cedarswampstudios.org>:
> 
>> As per the "GRUB Loading kernel" discussion (interpreting silence as
>> "send a patch").  I guess I need to write a ChangeLog entry, is there
>> anything telling me how to do that?  I looked at other examples on this
>> list and wasn't sure how to apply them here.  Is there anything else
>> I'm missing?  I forgot to test that it does anything more than compile,
>> is there some way to test in an emulator (documented somewhere?  Maybe
>> QEMU, parted etc. work with a file as a whole set of partitions?)
> 
> It's already applied (with small "l").  I should have posted it to the 
> list, sorry.
> 

Odd, I didn't see it changed in boot/i386/pc/diskboot.S when I do `cvs 
up`?  Or have we switched over to SVN now?(in which case what svn co 
should I do?)

-Isaac


