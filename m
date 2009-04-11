Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lsd56-0000Ut-Lc
	for mharc-grub-devel@gnu.org; Sat, 11 Apr 2009 09:17:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lsd53-0000Tg-1Z
	for grub-devel@gnu.org; Sat, 11 Apr 2009 09:17:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lsd4x-0000RT-4O
	for grub-devel@gnu.org; Sat, 11 Apr 2009 09:17:07 -0400
Received: from [199.232.76.173] (port=41404 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lsd4w-0000RQ-Tw
	for grub-devel@gnu.org; Sat, 11 Apr 2009 09:17:03 -0400
Received: from c60.cesmail.net ([216.154.195.49]:11318)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1Lsd4w-0005p1-5h
	for grub-devel@gnu.org; Sat, 11 Apr 2009 09:17:02 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 11 Apr 2009 09:16:59 -0400
Received: from pool-141-151-93-148.phlapa.east.verizon.net
	(pool-141-151-93-148.phlapa.east.verizon.net [141.151.93.148]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sat, 11 Apr 2009
	09:16:58 -0400
Message-ID: <20090411091658.bv4254n00sk00000-cebfxv@webmail.spamcop.net>
Date: Sat, 11 Apr 2009 09:16:58 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, "Yoshinori K. Okuji"
	<okuji@enbug.org>
References: <20090411005826.oahebrl8ys0w0o0k-cebfxv@webmail.spamcop.net>
	<200904111919.22519.okuji@enbug.org>
In-Reply-To: <200904111919.22519.okuji@enbug.org>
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
Subject: Re: [PATCH] Fix target tool check logic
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
X-List-Received-Date: Sat, 11 Apr 2009 13:17:09 -0000

Quoting "Yoshinori K. Okuji" <okuji@enbug.org>:

> "test -n" should be avoided. Maybe this is not necessary nowadays, but my old
> lesson was to use "test x$target_alias != x" instead for portability.
> Well, "!=" was not very portable, either, maybe.

I believe both "-n" and "!=" are found in Autoconf sources that are  
turned into  configure scripts.  Anyway, I'll use the syntax you want.

-- 
Regards,
Pavel Roskin


