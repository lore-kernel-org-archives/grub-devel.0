Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MOPMF-0004LZ-3n
	for mharc-grub-devel@gnu.org; Wed, 08 Jul 2009 01:06:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MOPMC-0004KM-0y
	for grub-devel@gnu.org; Wed, 08 Jul 2009 01:06:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MOPM5-0004FB-QU
	for grub-devel@gnu.org; Wed, 08 Jul 2009 01:06:11 -0400
Received: from [199.232.76.173] (port=47580 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MOPM5-0004Ex-ER
	for grub-devel@gnu.org; Wed, 08 Jul 2009 01:06:05 -0400
Received: from c60.cesmail.net ([216.154.195.49]:21459)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MOPM4-000570-O4
	for grub-devel@gnu.org; Wed, 08 Jul 2009 01:06:05 -0400
Received: from unknown (HELO webmail1) ([192.168.1.181])
	by c60.cesmail.net with ESMTP; 08 Jul 2009 01:06:03 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 08 Jul 2009
	01:06:32 -0400
Message-ID: <20090708010632.o096i7v46o04wkwk-cebfxv@webmail.spamcop.net>
Date: Wed, 08 Jul 2009 01:06:32 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <15498-60872@sneakemail.com> <1247005027.3393.82.camel@mj>
In-Reply-To: <1247005027.3393.82.camel@mj>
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
Subject: Re: boot.img Fix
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
X-List-Received-Date: Wed, 08 Jul 2009 05:06:12 -0000

Quoting Pavel Roskin <proski@gnu.org>:

>>     * change the minor version of the GRUB_BOOT_VERSION 4.0 => 4.1
>
> I don't see where it's checked.  What's the effect of the change?

P.S. I think eventually grub-setup should learn to use ELF images.   
Then the boot version could be a discardable constant, and the  
locations of all data could be found using symbols.  There should be  
no need to keep the boot version in the installed image.

-- 
Regards,
Pavel Roskin


