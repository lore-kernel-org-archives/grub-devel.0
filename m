Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LxTUI-0007i8-JT
	for mharc-grub-devel@gnu.org; Fri, 24 Apr 2009 18:03:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LxTUG-0007fu-Lu
	for grub-devel@gnu.org; Fri, 24 Apr 2009 18:03:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LxTUA-0007bV-V9
	for grub-devel@gnu.org; Fri, 24 Apr 2009 18:03:11 -0400
Received: from [199.232.76.173] (port=38675 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LxTUA-0007bS-RO
	for grub-devel@gnu.org; Fri, 24 Apr 2009 18:03:06 -0400
Received: from c60.cesmail.net ([216.154.195.49]:27482)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LxTUA-0003zV-9J
	for grub-devel@gnu.org; Fri, 24 Apr 2009 18:03:06 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 24 Apr 2009 18:03:05 -0400
Received: from static-72-92-88-10.phlapa.fios.verizon.net
	(static-72-92-88-10.phlapa.fios.verizon.net [72.92.88.10]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 24 Apr 2009
	18:03:04 -0400
Message-ID: <20090424180304.7k2nsudb6s4cgcgc-cebfxv@webmail.spamcop.net>
Date: Fri, 24 Apr 2009 18:03:04 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <49F1B95C.2070706@earthlink.net> <49F1FDC7.90104@earthlink.net>
	<1240599155.26226.14.camel@mj> <49F2312C.4060009@earthlink.net>
In-Reply-To: <49F2312C.4060009@earthlink.net>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Fri, 24 Apr 2009 22:03:12 -0000

Quoting BandiPat <magicpage91@earthlink.net>:

> Pavel Roskin wrote:
>
>> The manuals are generated from the output of the corresponding commands.
>> I believe your version of help2man is not working.  I'm going to fix the
>> makefile to prevent generation of empty manuals in that case.
>> -----------
> Thanks Pavel.  Turns out I didn't know about help2man, so did not have
> it installed.

I didn't realize we would create empty manual pages in that case!   
Still, my patch will fix it.

-- 
Regards,
Pavel Roskin


