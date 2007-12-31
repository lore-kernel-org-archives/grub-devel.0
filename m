Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J9FlC-0005Tt-0H
	for mharc-grub-devel@gnu.org; Mon, 31 Dec 2007 03:12:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J9FlA-0005QL-5k
	for grub-devel@gnu.org; Mon, 31 Dec 2007 03:12:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J9Fl8-0005Mf-Gz
	for grub-devel@gnu.org; Mon, 31 Dec 2007 03:12:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J9Fl8-0005MQ-6J
	for grub-devel@gnu.org; Mon, 31 Dec 2007 03:12:30 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J9Fl8-0004MD-0t
	for grub-devel@gnu.org; Mon, 31 Dec 2007 03:12:30 -0500
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 31 Dec 2007 03:12:29 -0500
Received: from pool-71-175-122-139.phlapa.east.verizon.net
	(pool-71-175-122-139.phlapa.east.verizon.net [71.175.122.139]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 31 Dec 2007
	03:12:29 -0500
Message-ID: <20071231031229.1ilqcnpcwkc0oww8@webmail.spamcop.net>
Date: Mon, 31 Dec 2007 03:12:29 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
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
Subject: Testing on PowerMac G4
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
X-List-Received-Date: Mon, 31 Dec 2007 08:12:32 -0000

Hello!

I have tried the current GRUB on a PowerMac G4 running Fedora 8.

If I follow the instructions at  
http://grub.enbug.org/TestingOnPowerPC, I cannot load grubof.modules.   
If I do it directly from openfirmware, I get "CLAIM failed" message.

I tried adding grubof.modules to the OS selection menu in ofboot.b  
script installed by yaboot, so that grubof.modules is loaded like  
yaboot.  That doesn't work either.  In some cases, I would get the  
openfirmware prompt, in other cases, the menu would restart.  It looks  
like the attempt to load grubof.modules makes openfirmware unstable.

I also tried loading kernel.elf created by the build process.  It  
loads and shows the prompt.  However, GRUB starts in the rescue mode,  
and I cannot do anything in that mode.

-- 
Regards,
Pavel Roskin


