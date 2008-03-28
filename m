Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jf5ok-0001Wg-J4
	for mharc-grub-devel@gnu.org; Fri, 28 Mar 2008 00:03:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jf5oj-0001Ux-Bu
	for grub-devel@gnu.org; Fri, 28 Mar 2008 00:03:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jf5oh-0001SZ-Uu
	for grub-devel@gnu.org; Fri, 28 Mar 2008 00:03:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jf5oh-0001SO-N7
	for grub-devel@gnu.org; Fri, 28 Mar 2008 00:03:47 -0400
Received: from web52306.mail.re2.yahoo.com ([206.190.48.149])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <hokutogreatbear@yahoo.com>) id 1Jf5oh-0007rO-E2
	for grub-devel@gnu.org; Fri, 28 Mar 2008 00:03:47 -0400
Received: (qmail 60555 invoked by uid 60001); 28 Mar 2008 04:03:46 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:Date:From:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID;
	b=LDdcXjkiYrMxfwVHdr73phCPGgfcMKkjGsIIGfwStbyb5PW8OOlD8jT7j/5FT48324crsvc5l3zEo68WHTJrvgmLMInSz98jfCuNLl8D0NnHF3CQ3htQu5MoXFVV9KhX65jMBexoM5RqZ3HnAoIZxksVAEXtqsTNEPOlu6VC8l8=;
X-YMail-OSG: M9E_FfsVM1mssLImat7ODSVp.WqBZia4pIHoTYFosK6slTZjfzhyVigplh8aRnuZHF6CjnZF2XgMhcTcvffr1IZJJ_haFf5PH1zYdLcP.0cN74pFM5VIy3S45utIQsKfU2xoHPIp7YdL00A-
Received: from [71.59.64.97] by web52306.mail.re2.yahoo.com via HTTP;
	Thu, 27 Mar 2008 21:03:46 PDT
Date: Thu, 27 Mar 2008 21:03:46 -0700 (PDT)
From: H S <hokutogreatbear@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
Message-ID: <512600.60355.qm@web52306.mail.re2.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Testing Grub 1.96 on RS/6000 7025-F50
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
X-List-Received-Date: Fri, 28 Mar 2008 04:03:49 -0000

Hello,

I built and tested Grub 1.96 on my RS/6000 7025-F50
and thought you might like to know how it worked.
First, some pertinent information: the system is
running Ubuntu 7.10, has 1.7GB RAM, an open firmware
flashed Radeon 7000, and a Symbios Ultra 320 card with
some drives hooked to it. Using directions at the
TestingonPowerPc wiki, I fetched and built Grub. I
used the grub-mkimage -n switch when adding the
modules, named the image grubof.ibm, and copied it and
a config file to the first partition of the drive
which I have formatted FAT. Booting the image produces
this error message:

Warning: attempt to claim over our own code!
Welcome to GRUB!

error: out of memory
Entering rescue mode
grub rescue>

I can get the list of help commands, but I guess
because no modules were loaded I cannot ls any drives
or do anything useful. If you need any further
information or would like me to test again I would be
happy to oblige.

Ken





      ____________________________________________________________________________________
Be a better friend, newshound, and 
know-it-all with Yahoo! Mobile.  Try it now.  http://mobile.yahoo.com/;_ylt=Ahu06i62sR8HDtDypao8Wcj9tAcJ


