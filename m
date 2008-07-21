Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKoBS-00086p-MX
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2008 01:43:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKoBR-00085t-82
	for grub-devel@gnu.org; Mon, 21 Jul 2008 01:43:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKoBO-00083k-Vz
	for grub-devel@gnu.org; Mon, 21 Jul 2008 01:43:40 -0400
Received: from [199.232.76.173] (port=34916 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKoBO-00083Y-Rt
	for grub-devel@gnu.org; Mon, 21 Jul 2008 01:43:38 -0400
Received: from c60.cesmail.net ([216.154.195.49]:39886)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KKoBO-0004KL-Lc
	for grub-devel@gnu.org; Mon, 21 Jul 2008 01:43:38 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 21 Jul 2008 01:43:37 -0400
Received: from pool-71-185-134-138.phlapa.east.verizon.net
	(pool-71-185-134-138.phlapa.east.verizon.net [71.185.134.138]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 21 Jul 2008
	01:43:36 -0400
Message-ID: <20080721014336.jsl7lsjkg8w4wwco-cebfxv@webmail.spamcop.net>
Date: Mon, 21 Jul 2008 01:43:36 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <200807130354.44386.okuji@enbug.org>
	<20080716215929.1423e9e0@gibibit.com> <1216321811.2285.14.camel@dv>
	<200807192221.49410.okuji@enbug.org>
In-Reply-To: <200807192221.49410.okuji@enbug.org>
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
Subject: Re: subversion repository structure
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
X-List-Received-Date: Mon, 21 Jul 2008 05:43:41 -0000

Quoting "Yoshinori K. Okuji" <okuji@enbug.org>:

> On Thursday 17 July 2008 21:10:11 Pavel Roskin wrote:
>> Let's take another project and look at it as outsiders to get some
>> perspective.  Suppose gcc 5 is rewritten in Haskell.  Do we expect it to
>> be in a separate repository?
>
> Yes, I do, if it is so different. If something is rewritten from scratch, it
> is not continuous development but continual one. For example, just like
> libxml and libxml2.

OK, I presented my arguments.  If they are not convincing, so be it.   
If we cannot use the standard layout, then the current structure is my  
preference, simply because moving stuff around would make the history  
more complex and possibly confuse some tools.  Anyway, we can live  
with any repository structure.  We just need to document it.

-- 
Regards,
Pavel Roskin


