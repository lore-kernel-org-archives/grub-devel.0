Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EIE8E-0007Nz-AB
	for mharc-grub-devel@gnu.org; Wed, 21 Sep 2005 19:36:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EIDyI-0006Vg-7Q
	for grub-devel@gnu.org; Wed, 21 Sep 2005 19:25:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EIDyB-0006UO-WF
	for grub-devel@gnu.org; Wed, 21 Sep 2005 19:25:44 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EIDyB-0006Ep-Ju
	for grub-devel@gnu.org; Wed, 21 Sep 2005 19:25:43 -0400
Received: from [66.163.179.102] (helo=web35308.mail.mud.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EIDj4-0007bg-1g
	for grub-devel@gnu.org; Wed, 21 Sep 2005 19:10:06 -0400
Received: (qmail 4192 invoked by uid 60001); 21 Sep 2005 23:10:05 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:Received:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=LsQAcN+RXKO1aPZpS+xEcUpHmR4R7e52LL9Z4mZgdRkH83w2SCyH45dqh6oKYdznCKWtK7LoaAKLrIozKvUFEr5ooHPLsXoITVLsJzZqSTr0vGGr/3IMb5fGhmpnlZAH4+BNa+4e1MxWuHTdJHGG39MUiEZ8qQusoCBEVzXt8e0=
	; 
Message-ID: <20050921231005.4190.qmail@web35308.mail.mud.yahoo.com>
Received: from [84.53.202.16] by web35308.mail.mud.yahoo.com via HTTP;
	Wed, 21 Sep 2005 16:10:05 PDT
Date: Wed, 21 Sep 2005 16:10:05 -0700 (PDT)
From: Ruslan Nikolaev <nruslan_devel@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20050921224725.78324.qmail@web35314.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-36603695-1127344205=:740"
Content-Transfer-Encoding: 8bit
Subject: Re: 2Marco Gerards (new)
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
X-List-Received-Date: Wed, 21 Sep 2005 23:35:54 -0000

--0-36603695-1127344205=:740
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

2Marco Gerards
 
My mistake. Please read first line as "Because it requires to load 32-bit file..."

Ruslan Nikolaev <nruslan_devel@yahoo.com> wrote:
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
Click here to donate to the Hurricane Katrina relief effort. _______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel

__________________________________________________
Do You Yahoo!?
Tired of spam?  Yahoo! Mail has the best spam protection around 
http://mail.yahoo.com 
--0-36603695-1127344205=:740
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

<DIV>2Marco Gerards</DIV>
<DIV>&nbsp;</DIV>
<DIV>My mistake. Please read first line as "Because it requires to load 32-bit file..."<BR><BR><B><I>Ruslan Nikolaev &lt;nruslan_devel@yahoo.com&gt;</I></B> wrote:</DIV>
<BLOCKQUOTE class=replbq style="PADDING-LEFT: 5px; MARGIN-LEFT: 5px; BORDER-LEFT: #1010ff 2px solid">
<DIV>&gt; Why can't you test for the regparam=3 b<U>ug?</U></DIV>
<DIV><U></U>&nbsp;</DIV>
<DIV><U>Because it requires to build 32-bit file. As I said before this patch will work even the OS can't load 32-bit executables at all. I'm not sure about compiling it as a 64-bit file because it generates another code; moreover x86_64 accepts regparam=6. Perhaps it would detect bug... but who knows?</U></DIV>
<DIV><U></U>&nbsp;</DIV>
<DIV><U>&gt; ...</U></DIV>
<DIV><U>&gt; But I am not sure if we want a 64 bits multiboot and what is involved<BR>&gt; with changing multiboot that way. I leave that to Okuji.</U></DIV>
<DIV><U></U>&nbsp;</DIV>
<DIV>I can't understand what you mean. If it is support for ELF64 multiboot then it already presents in GRUB (see multiboot.c file).</DIV>
<DIV>If it is ELF64 multiboot &amp; switching to 64-bit mode then it is MISTAKE because it requires enabling paging and it's not clear at all.<BR>If it is 64-bit version of GRUB utilities then my patch already provides it</DIV>
<DIV>&nbsp;</DIV>
<P>
<HR SIZE=1>
Yahoo! for Good<BR><A href="http://store.yahoo.com/redcross-donate3/">Click here to donate</A> to the Hurricane Katrina relief effort. _______________________________________________<BR>Grub-devel mailing list<BR>Grub-devel@gnu.org<BR>http://lists.gnu.org/mailman/listinfo/grub-devel<BR></BLOCKQUOTE><p>__________________________________________________<br>Do You Yahoo!?<br>Tired of spam?  Yahoo! Mail has the best spam protection around <br>http://mail.yahoo.com 
--0-36603695-1127344205=:740--


