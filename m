Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KCzdb-0004F8-9U
	for mharc-grub-devel@gnu.org; Sun, 29 Jun 2008 12:20:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KCzdZ-0004Ey-M5
	for grub-devel@gnu.org; Sun, 29 Jun 2008 12:20:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KCzdY-0004Em-84
	for grub-devel@gnu.org; Sun, 29 Jun 2008 12:20:25 -0400
Received: from [199.232.76.173] (port=50583 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KCzdY-0004Ej-2R
	for grub-devel@gnu.org; Sun, 29 Jun 2008 12:20:24 -0400
Received: from c60.cesmail.net ([216.154.195.49]:26481)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KCzdX-0001wk-TD
	for grub-devel@gnu.org; Sun, 29 Jun 2008 12:20:24 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 29 Jun 2008 12:20:22 -0400
Received: from pool-71-175-120-181.phlapa.east.verizon.net
	(pool-71-175-120-181.phlapa.east.verizon.net [71.175.120.181]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 29 Jun 2008
	12:20:22 -0400
Message-ID: <20080629122022.5zha25b52koogoko-cebfxv@webmail.spamcop.net>
Date: Sun, 29 Jun 2008 12:20:22 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <1214430514.11716.19.camel@dv> <20080626142010.GD7511@thorin>
	<1214491693.30044.5.camel@dv> <1214499294.17243.2.camel@dv>
	<20080629112704.GC2347@thorin>
In-Reply-To: <20080629112704.GC2347@thorin>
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
Cc: 
Subject: Re: Failure to embed core.img is fatal now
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
X-List-Received-Date: Sun, 29 Jun 2008 16:20:25 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Thu, Jun 26, 2008 at 12:54:54PM -0400, Pavel Roskin wrote:
>> +	      dos_part = grub_cpu_to_le32 (root_dev->disk->partition->index);
>> +	      bsd_part = grub_cpu_to_le32 (-1);
>> [...]
>>    grub_util_info ("dos partition is %d, bsd partition is %d",
>> -		  grub_le_to_cpu32 (*install_dos_part),
>> -		  grub_le_to_cpu32 (*install_bsd_part));
>> +		  grub_le_to_cpu32 (dos_part), grub_le_to_cpu32 (bsd_part));
>
> You're doing endian conversion twice.

Nice catch, thanks!  Anyway, the code is PC specific, so the  
conversions do nothing.

-- 
Regards,
Pavel Roskin


