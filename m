Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1vmN-0006dd-4X
	for mharc-grub-devel@gnu.org; Thu, 29 May 2008 23:59:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1vmL-0006dH-51
	for grub-devel@gnu.org; Thu, 29 May 2008 23:59:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1vmJ-0006cW-5U
	for grub-devel@gnu.org; Thu, 29 May 2008 23:59:44 -0400
Received: from [199.232.76.173] (port=54747 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1vmI-0006cT-SL
	for grub-devel@gnu.org; Thu, 29 May 2008 23:59:42 -0400
Received: from c60.cesmail.net ([216.154.195.49]:4396)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K1vmI-00038y-Ac
	for grub-devel@gnu.org; Thu, 29 May 2008 23:59:42 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 29 May 2008 23:59:39 -0400
Received: from pool-71-185-134-182.phlapa.east.verizon.net
	(pool-71-185-134-182.phlapa.east.verizon.net [71.185.134.182]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 29 May 2008
	23:59:39 -0400
Message-ID: <20080529235939.58gss5bncw04wwk4-cebfxv@fcnzpbc.arg@webmail.spamcop.net>
Date: Thu, 29 May 2008 23:59:39 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <200805080454.54578.isaacmarcos100010@gmail.com>
	<1211453522.24846.3.camel@dv> <20080528133651.GA26495@thorin>
	<200805281358.56089.isaacmarcos100010@gmail.com>
In-Reply-To: <200805281358.56089.isaacmarcos100010@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-probe gets a segfault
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
X-List-Received-Date: Fri, 30 May 2008 03:59:45 -0000

Quoting "Isaac M. Marcos" <isaacmarcos100010@gmail.com>:

>> So I'd recommend to get this patch in.  If that makes you feel better about
>> this, how about adding a warning message in this fail condition?  (though,
>> note we have many fail conditions like this one in that function, and these
>> don't have any warning atm).
>
> I also believe It should be included. How is that done?

OK, I've applied the patch.

-- 
Regards,
Pavel Roskin


