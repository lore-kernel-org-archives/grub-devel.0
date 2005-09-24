Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EJIQN-0007oV-Bs
	for mharc-grub-devel@gnu.org; Sat, 24 Sep 2005 18:23:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EJIQG-0007lS-LR
	for grub-devel@gnu.org; Sat, 24 Sep 2005 18:23:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EJIQ0-0007dJ-Ej
	for grub-devel@gnu.org; Sat, 24 Sep 2005 18:23:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EJIPz-0007Sz-TN
	for grub-devel@gnu.org; Sat, 24 Sep 2005 18:22:52 -0400
Received: from [66.163.179.105] (helo=web35311.mail.mud.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EJIKY-0006gX-4S
	for grub-devel@gnu.org; Sat, 24 Sep 2005 18:17:14 -0400
Received: (qmail 48659 invoked by uid 60001); 24 Sep 2005 22:17:09 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:Received:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=cy4rxIHM9rTQ2V60BMna6cI5ISShXDrz+fyCFa3tKB7LU5owEAiApl1T9FTB2CRC9P7ZDyqv05alqV2vDDVuDq5oMhUqbhAsSdNaBH2FrExkE1+7z9GbGECApHNwVnmgPIXh5HNWp8mkuFQQwrhEpkOf8qLksXYf4kvFUWDeLCU=
	; 
Message-ID: <20050924221709.48657.qmail@web35311.mail.mud.yahoo.com>
Received: from [84.53.202.16] by web35311.mail.mud.yahoo.com via HTTP;
	Sat, 24 Sep 2005 15:17:09 PDT
Date: Sat, 24 Sep 2005 15:17:09 -0700 (PDT)
From: Ruslan Nikolaev <nruslan_devel@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87k6h7dhhq.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1665879599-1127600229=:48278"
Content-Transfer-Encoding: 8bit
Subject: Re: 2Marco Gerards (answer)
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
X-List-Received-Date: Sat, 24 Sep 2005 22:23:10 -0000

--0-1665879599-1127600229=:48278
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

The problem that is related with REGPARAM test:
 
During configuring the test of regparm bug will be compiled and then executed.
First:
it can't properly compiled if you haven't 32-bit libraries
Second:
it can't be executed if system can't execute 32-bit executables
Third:
you can't compile this test as 64-bit because it generates another code and you can't be 100% that bug was found.
 
The problems with other tests:
 
These test (expect OBJCOPY test) will not fail if compiler works in 32-bit mode & you have 32-bit libraries & system can execute 32-bit files. BUT it will fail otherwise. In that case we _must_ execute these tests (expect OBJCOPY test) in 64-bit mode compiling. OBJCOPY will not fail in 32-bit mode even you haven't 32-bit libraries (in 64-bit mode OBJCOPY test will fail).

I don't know how it will be for you but at least I described the problems that I had.

__________________________________________________
Do You Yahoo!?
Tired of spam?  Yahoo! Mail has the best spam protection around 
http://mail.yahoo.com 
--0-1665879599-1127600229=:48278
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

<DIV>The problem that is related with REGPARAM test:</DIV>
<DIV>&nbsp;</DIV>
<DIV>During configuring the test of regparm bug will be compiled and then executed.</DIV>
<DIV>First:</DIV>
<DIV>it can't properly compiled if you haven't 32-bit libraries</DIV>
<DIV>Second:</DIV>
<DIV>it can't be executed if system can't execute 32-bit executables</DIV>
<DIV>Third:</DIV>
<DIV>you can't compile this test as 64-bit because it generates another code and you can't be 100% that bug was found.</DIV>
<DIV>&nbsp;</DIV>
<DIV>The problems with other tests:</DIV>
<DIV>&nbsp;</DIV>
<DIV>These test (expect OBJCOPY test) will not fail if compiler works in 32-bit mode &amp; you have 32-bit libraries &amp; system can execute 32-bit files. BUT it will fail otherwise. In that case we&nbsp;_must_ execute these tests (expect OBJCOPY test) in 64-bit mode compiling. OBJCOPY will not fail in 32-bit mode even you haven't 32-bit libraries (in 64-bit mode OBJCOPY test will fail).<BR></DIV>
<DIV>I don't know how it will be for you but at least I described the problems that I had.</DIV><p>__________________________________________________<br>Do You Yahoo!?<br>Tired of spam?  Yahoo! Mail has the best spam protection around <br>http://mail.yahoo.com 
--0-1665879599-1127600229=:48278--


