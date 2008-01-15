Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEdk0-0006k8-5U
	for mharc-grub-devel@gnu.org; Mon, 14 Jan 2008 23:49:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEdjy-0006jy-7b
	for grub-devel@gnu.org; Mon, 14 Jan 2008 23:49:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEdjv-0006jm-Rp
	for grub-devel@gnu.org; Mon, 14 Jan 2008 23:49:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEdjv-0006jj-MO
	for grub-devel@gnu.org; Mon, 14 Jan 2008 23:49:31 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JEdjv-0007y7-Gu
	for grub-devel@gnu.org; Mon, 14 Jan 2008 23:49:31 -0500
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 14 Jan 2008 23:49:30 -0500
Received: from pool-96-227-27-99.phlapa.east.verizon.net
	(pool-96-227-27-99.phlapa.east.verizon.net [96.227.27.99]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 14 Jan 2008
	23:49:30 -0500
Message-ID: <20080114234930.i3cws167e68c8osc@webmail.spamcop.net>
Date: Mon, 14 Jan 2008 23:49:30 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <20080113203041.GA25702@thorin> <1200320439.13534.4.camel@dv>
	<20080114142731.GA28109@thorin>
In-Reply-To: <20080114142731.GA28109@thorin>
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
Subject: Re: [PATCH] fix endianess in IEEE-1275 integer properties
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
X-List-Received-Date: Tue, 15 Jan 2008 04:49:34 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

>> > Again, some testing on Apple/IBM/Genesi hardware would be nice.
>>
>> It doesn't apply cleanly,
>
> It depends on my previous patch, "restrict parsing of `available'".

Applied both, everything is fine on PowerMac G3.

-- 
Regards,
Pavel Roskin


