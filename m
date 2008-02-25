Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTXUB-0004FK-B3
	for mharc-grub-devel@gnu.org; Mon, 25 Feb 2008 02:10:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTXUA-0004EW-CE
	for grub-devel@gnu.org; Mon, 25 Feb 2008 02:10:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTXU8-0004Cx-Eq
	for grub-devel@gnu.org; Mon, 25 Feb 2008 02:10:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTXU8-0004Ci-4H
	for grub-devel@gnu.org; Mon, 25 Feb 2008 02:10:48 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JTXU7-0004Wp-QG
	for grub-devel@gnu.org; Mon, 25 Feb 2008 02:10:47 -0500
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 25 Feb 2008 02:10:47 -0500
Received: from pool-96-227-20-21.phlapa.east.verizon.net
	(pool-96-227-20-21.phlapa.east.verizon.net [96.227.20.21]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 25 Feb 2008
	02:10:46 -0500
Message-ID: <20080225021046.e0sy9t06o0o8gwcc@webmail.spamcop.net>
Date: Mon, 25 Feb 2008 02:10:46 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Bean <bean123ch@gmail.com>
References: <ca0f59980802242255w2189d241s4d317522121f8f48@mail.gmail.com>
In-Reply-To: <ca0f59980802242255w2189d241s4d317522121f8f48@mail.gmail.com>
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
Cc: 
Subject: Re: [PATCH] Handling command line option for core.img and g2ldr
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
X-List-Received-Date: Mon, 25 Feb 2008 07:10:50 -0000

Quoting Bean <bean123ch@gmail.com>:

> This patch allow passing command line options to core.img or g2ldr:

Isn't it an overkill?  When do you think it would be really needed in  
practice?  I don't feel good about adding code just because we can.

> This patch also set the boot device in the multiboot loader, for example:

Now that's good!  We should follow the standards we want others to  
accept.  Would not it be better to keep only this part?

-- 
Regards,
Pavel Roskin


