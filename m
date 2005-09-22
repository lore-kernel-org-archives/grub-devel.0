Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EIZwc-0008I1-SR
	for mharc-grub-devel@gnu.org; Thu, 22 Sep 2005 18:53:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EIZwQ-0008BV-Tt
	for grub-devel@gnu.org; Thu, 22 Sep 2005 18:53:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EIZwL-00088U-Uv
	for grub-devel@gnu.org; Thu, 22 Sep 2005 18:53:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EIZwL-00085r-Ce
	for grub-devel@gnu.org; Thu, 22 Sep 2005 18:53:17 -0400
Received: from [66.163.179.102] (helo=web35308.mail.mud.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EIZmz-0003fy-9r
	for grub-devel@gnu.org; Thu, 22 Sep 2005 18:43:37 -0400
Received: (qmail 39701 invoked by uid 60001); 22 Sep 2005 22:43:35 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:Received:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=XEwm013Eoy/waLCoBR8NQbRxTL4g2KclvyoHxV3UHcR2QMoIuN39IuACzmH+dwuqzBUbMkW0aum1PIfXluWmfUoFQEJWmkPS9DcHiiwo8meHAYSw+8PZG5+8AkGdoLX38JLzoItlmDpbhezZd+LAkkfTK/YAIPF42aBmBtXWZtA=
	; 
Message-ID: <20050922224335.39699.qmail@web35308.mail.mud.yahoo.com>
Received: from [84.53.202.16] by web35308.mail.mud.yahoo.com via HTTP;
	Thu, 22 Sep 2005 15:43:35 PDT
Date: Thu, 22 Sep 2005 15:43:35 -0700 (PDT)
From: Ruslan Nikolaev <nruslan_devel@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <874q8d2cjr.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-835696113-1127429015=:34163"
Content-Transfer-Encoding: 8bit
Subject: Re: 2Marco Gerards (important info)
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
X-List-Received-Date: Thu, 22 Sep 2005 22:53:28 -0000

--0-835696113-1127429015=:34163
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

Just want to inform you about other problems.
 
Please note that all other testings (expect for OBJCOPY) during configure _MUST_ BE DONE in 64-bit mode compiling. Otherwise I had problems with Linux w/o 32-bit support (there are problems with building because I haven't 32-bit libraries and so on).
 
OBJCOPY test can be done in 32-bit mode compiling. Otherwise i386 test will fail. There is no problems. It compiles properly in 32-bit mode even if you haven't 32-bit libraries.
 
FOR MORE INFO SEE MY PATCH. IT OVERRIDES CC and keep original value in CC_ARCH (for building utilities as 64-bit files) !!!!!!! AFTER ALL TESTINGS EXPECT "OBJCOPY test".
 
!!!!! It's really too hard to make patch without saving and restoring CC and LD because you also need to make configure tests for x86_64 separately and more routine works.
That is why my patch just overrides settings and then restores settings for building utilities.
 

		
---------------------------------
Yahoo! for Good
 Click here to donate to the Hurricane Katrina relief effort. 
--0-835696113-1127429015=:34163
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

<DIV>Just want to inform you about other problems.</DIV>
<DIV>&nbsp;</DIV>
<DIV>Please note that all other testings (expect for OBJCOPY) during configure _MUST_ BE DONE in 64-bit mode compiling. Otherwise I had problems with Linux w/o 32-bit support (there are problems with building because I haven't&nbsp;32-bit libraries&nbsp;and so on).</DIV>
<DIV>&nbsp;</DIV>
<DIV>OBJCOPY test can be done in 32-bit mode compiling. Otherwise i386 test will fail. There is no problems. It compiles properly in 32-bit mode even if you haven't 32-bit libraries.</DIV>
<DIV>&nbsp;</DIV>
<DIV>FOR MORE INFO SEE MY PATCH. IT OVERRIDES CC and&nbsp;keep original value in CC_ARCH (for building utilities as 64-bit files) !!!!!!! AFTER ALL TESTINGS EXPECT "OBJCOPY test".</DIV>
<DIV>&nbsp;</DIV>
<DIV>!!!!! It's really too hard to make patch without saving and restoring CC and LD because you also need to make configure tests for x86_64 separately and more routine works.</DIV>
<DIV>That is why my patch just overrides settings and then restores settings for building utilities.</DIV>
<DIV>&nbsp;</DIV><p>
		<hr size=1>Yahoo! for Good<br> 
<a href="http://store.yahoo.com/redcross-donate3/">Click here to donate</a> to the Hurricane Katrina relief effort. 

--0-835696113-1127429015=:34163--


