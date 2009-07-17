Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRbRw-0000s6-1d
	for mharc-grub-devel@gnu.org; Thu, 16 Jul 2009 20:37:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRbRt-0000pX-6z
	for grub-devel@gnu.org; Thu, 16 Jul 2009 20:37:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRbRo-0000kQ-IY
	for grub-devel@gnu.org; Thu, 16 Jul 2009 20:37:16 -0400
Received: from [199.232.76.173] (port=36977 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRbRo-0000kG-7g
	for grub-devel@gnu.org; Thu, 16 Jul 2009 20:37:12 -0400
Received: from c60.cesmail.net ([216.154.195.49]:63226)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MRbRn-0003cA-P3
	for grub-devel@gnu.org; Thu, 16 Jul 2009 20:37:12 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 16 Jul 2009 20:37:09 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 16 Jul 2009
	20:37:09 -0400
Message-ID: <20090716203709.cps5jkp0oo0wws8w-cebfxv@webmail.spamcop.net>
Date: Thu, 16 Jul 2009 20:37:09 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Vladimir 'phcoder'
	Serbinenko <phcoder@gmail.com>
References: <d7ead6de0906170634kdac6775h6f8c1c9322c8da0c@mail.gmail.com>
	<d7ead6de0907160939t56a239e7u8fb309d7e483bb74@mail.gmail.com>
In-Reply-To: <d7ead6de0907160939t56a239e7u8fb309d7e483bb74@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: [PATCH] enable buildable targets by default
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
X-List-Received-Date: Fri, 17 Jul 2009 00:37:17 -0000

Quoting Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:

> comitted

I wish I had time to review it :-(

I have fixed the easy stuff (spelling, wrong variables, use of "$no",  
use of "-c" in CFLAGS).  The remaining problem is that efiemu only  
compiles on i386-pc, but configure not only checks for the necessary  
flags on other platforms, but also announces that it will be built.

Perhaps we can compile efiemu on i386 and x86_64, but certainly not on  
powerpc and sparc.

Once everything is compiled by default, some of the configure options  
become less meaningful, so we can consider removing them.  It's not so  
important to disable some feature as it is to enable it.

-- 
Regards,
Pavel Roskin


