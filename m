Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lxibm-0002vN-4D
	for mharc-grub-devel@gnu.org; Sat, 25 Apr 2009 10:11:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lxibl-0002us-5d
	for grub-devel@gnu.org; Sat, 25 Apr 2009 10:11:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lxibg-0002sw-9X
	for grub-devel@gnu.org; Sat, 25 Apr 2009 10:11:56 -0400
Received: from [199.232.76.173] (port=53438 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lxibg-0002st-6B
	for grub-devel@gnu.org; Sat, 25 Apr 2009 10:11:52 -0400
Received: from elasmtp-dupuy.atl.sa.earthlink.net ([209.86.89.62]:53072)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1Lxibf-0004u6-Sc
	for grub-devel@gnu.org; Sat, 25 Apr 2009 10:11:52 -0400
Received: from [24.148.247.152] (helo=[192.168.0.199])
	by elasmtp-dupuy.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1Lxibf-0003th-9t
	for grub-devel@gnu.org; Sat, 25 Apr 2009 10:11:51 -0400
Message-ID: <49F31A78.1010507@earthlink.net>
Date: Sat, 25 Apr 2009 10:13:12 -0400
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49F1B95C.2070706@earthlink.net>
	<49F1FDC7.90104@earthlink.net>	<1240599155.26226.14.camel@mj>
	<49F2312C.4060009@earthlink.net>
	<20090424180304.7k2nsudb6s4cgcgc-cebfxv@webmail.spamcop.net>
In-Reply-To: <20090424180304.7k2nsudb6s4cgcgc-cebfxv@webmail.spamcop.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd48d414707ff7219778e969cda83f1e51edcd0c042b896368d8350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.152
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: Warnings when building svn2137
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
X-List-Received-Date: Sat, 25 Apr 2009 14:11:57 -0000

Pavel Roskin wrote:
> Quoting BandiPat <magicpage91@earthlink.net>:
> 
>> Pavel Roskin wrote:
>>
>>> The manuals are generated from the output of the corresponding commands.
>>> I believe your version of help2man is not working.  I'm going to fix the
>>> makefile to prevent generation of empty manuals in that case.
>>> -----------
>> Thanks Pavel.  Turns out I didn't know about help2man, so did not have
>> it installed.
> 
> I didn't realize we would create empty manual pages in that case!  
> Still, my patch will fix it.
> 
---------
Yep, creates very nice empty manuals!  ;-)  Anyway, if someone hasn't 
already, it might be a good idea to mention the help2man in your Wiki 
and/or the Readme within the source.  Maybe something in the Wiki about 
the programs needed to compile Grub2 the most efficiently?

It works a treat though and now Zenwalk mirrors have it available!

Thanks again.

Oh, has anyone experienced any problems with grub-mkdevicemap when 
installing Grub2 or updating?  I had one user complain about it 
segfaulting on his machine, but I've not seen any problems.  This is 
with svn2137.

Pat


