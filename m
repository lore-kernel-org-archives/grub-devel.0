Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EIDTw-0005FT-QP
	for mharc-grub-devel@gnu.org; Wed, 21 Sep 2005 18:54:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EIDTf-00051l-2q
	for grub-devel@gnu.org; Wed, 21 Sep 2005 18:54:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EIDTW-0004qX-8v
	for grub-devel@gnu.org; Wed, 21 Sep 2005 18:54:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EIDTS-0004gr-Im
	for grub-devel@gnu.org; Wed, 21 Sep 2005 18:53:58 -0400
Received: from [66.163.179.108] (helo=web35314.mail.mud.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EIDNA-0005sl-BL
	for grub-devel@gnu.org; Wed, 21 Sep 2005 18:47:28 -0400
Received: (qmail 78326 invoked by uid 60001); 21 Sep 2005 22:47:25 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:Received:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=yyWBamezJPtR/t1R3SZ0wqQ1wjcbEgYLjGQ5ZmuqqfT1S4MGTg0SkkkHC7VoXGv4PEuw4PhzvGT4Xcf3upGwkA8AesfdWrBw2EBRsofpaiwZ/pg0xpNBnRwbAUkXE9OW7wepLBN+5iP55/iETO7HCj6HspUb+cHTsBO3BTdXMYE=
	; 
Message-ID: <20050921224725.78324.qmail@web35314.mail.mud.yahoo.com>
Received: from [84.53.202.16] by web35314.mail.mud.yahoo.com via HTTP;
	Wed, 21 Sep 2005 15:47:25 PDT
Date: Wed, 21 Sep 2005 15:47:25 -0700 (PDT)
From: Ruslan Nikolaev <nruslan_devel@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87mzm6o9h0.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-314033160-1127342845=:74358"
Content-Transfer-Encoding: 8bit
Subject: Re: 2Marco Gerards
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
X-List-Received-Date: Wed, 21 Sep 2005 22:54:15 -0000

--0-314033160-1127342845=:74358
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

> Why can't you test for the regparam=3 bug?
 
Because it requires to build 32-bit file. As I said before this patch will work even the OS can't load 32-bit executables at all. I'm not sure about compiling it as a 64-bit file because it generates another code; moreover x86_64 accepts regparam=6. Perhaps it would detect bug... but who knows?
 
> ...
> But I am not sure if we want a 64 bits multiboot and what is involved
> with changing multiboot that way. I leave that to Okuji.
 
I can't understand what you mean. If it is support for ELF64 multiboot then it already presents in GRUB (see multiboot.c file).
If it is ELF64 multiboot & switching to 64-bit mode then it is MISTAKE because it requires enabling paging and it's not clear at all.
If it is 64-bit version of GRUB utilities then my patch already provides it
 

		
---------------------------------
Yahoo! for Good
 Click here to donate to the Hurricane Katrina relief effort. 
--0-314033160-1127342845=:74358
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

<DIV>&gt; Why can't you test for the regparam=3 b<U>ug?</U></DIV>
<DIV><U></U>&nbsp;</DIV>
<DIV><U>Because it requires to build 32-bit file. As I said before this patch will work even the OS can't load 32-bit executables at all. I'm not sure about compiling it as a 64-bit file because it generates another code; moreover x86_64 accepts regparam=6. Perhaps it would detect bug... but who knows?</U></DIV>
<DIV><U></U>&nbsp;</DIV>
<DIV><U>&gt; ...</U></DIV>
<DIV><U>&gt; But I am not sure if we want a 64 bits multiboot and what is involved<BR>&gt; with changing multiboot that way. I leave that to Okuji.</U></DIV>
<DIV><U></U>&nbsp;</DIV>
<DIV>I can't understand what you mean. If it is support for ELF64 multiboot then it already presents in GRUB (see multiboot.c file).</DIV>
<DIV>If it is ELF64 multiboot &amp; switching to 64-bit mode then it is MISTAKE because it requires enabling paging and it's not clear at all.<BR>If it is 64-bit version of GRUB utilities then my patch already provides it</DIV>
<DIV>&nbsp;</DIV><p>
		<hr size=1>Yahoo! for Good<br> 
<a href="http://store.yahoo.com/redcross-donate3/">Click here to donate</a> to the Hurricane Katrina relief effort. 

--0-314033160-1127342845=:74358--


