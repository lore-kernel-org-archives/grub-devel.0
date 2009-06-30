Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MLRmj-0006Na-S2
	for mharc-grub-devel@gnu.org; Mon, 29 Jun 2009 21:05:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MLRmi-0006MA-1e
	for grub-devel@gnu.org; Mon, 29 Jun 2009 21:05:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MLRmd-0006IZ-E3
	for grub-devel@gnu.org; Mon, 29 Jun 2009 21:05:19 -0400
Received: from [199.232.76.173] (port=59031 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MLRmc-0006IT-VW
	for grub-devel@gnu.org; Mon, 29 Jun 2009 21:05:15 -0400
Received: from c60.cesmail.net ([216.154.195.49]:41671)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MLRmc-0005FS-9X
	for grub-devel@gnu.org; Mon, 29 Jun 2009 21:05:14 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 29 Jun 2009 21:05:13 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 29 Jun 2009
	21:05:12 -0400
Message-ID: <20090629210512.clgmx15fggsc40sw-cebfxv@webmail.spamcop.net>
Date: Mon, 29 Jun 2009 21:05:12 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20090629130840.GA11687@thorin>
In-Reply-To: <20090629130840.GA11687@thorin>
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
Subject: Re: [PATCH] use $(target_cpu) in conf/*.rmk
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
X-List-Received-Date: Tue, 30 Jun 2009 01:05:20 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

>
> This patch replaces a few hardcoded architecture names in conf/*.rmk
> with $(target_cpu).  It makes it easier to share code.
>
> As a result of this, the setjmp module declarations are unified.
>
> grub-emu can too be unified similarly, although   
> util/$(target_cpu)/$(platform)/misc.c
> might be better off with a complete merge (they're always identical,  
>  or almost).

Fine with me.

I'm actually thinking of making dl.c similar to each other by using  
the notation without "32" and "64".  At least it would be easier to  
compare them.

-- 
Regards,
Pavel Roskin


