Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZSZr-0001iq-EP
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 11:41:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZSZp-0001iR-7F
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:41:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZSZm-0001hF-RM
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:41:23 -0400
Received: from [199.232.76.173] (port=33833 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZSZm-0001gv-IJ
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:41:22 -0400
Received: from c60.cesmail.net ([216.154.195.49]:34027)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KZSZl-0003yL-DD
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:41:21 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 30 Aug 2008 11:41:19 -0400
Received: from pool-71-175-129-80.phlapa.east.verizon.net
	(pool-71-175-129-80.phlapa.east.verizon.net [71.175.129.80]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sat, 30 Aug 2008
	11:41:18 -0400
Message-ID: <20080830114118.3zltziz18g0ss8ws-cebfxv@webmail.spamcop.net>
Date: Sat, 30 Aug 2008 11:41:18 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20080830122626.GA5899@thorin>
In-Reply-To: <20080830122626.GA5899@thorin>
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
Subject: Re: [PATCH] fix disk->id abuse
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
X-List-Received-Date: Sat, 30 Aug 2008 15:41:25 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> So this patch means to solve both issues;  makes single-disk drivers use a
> constant directly (since a pointer to string is meaningless and confusing),
> and disk/scsi.c use LUNs which (I believe) will work as unique identifiers.

Multi-character constants cause warnings.  That's why I changed them  
to strings.  Pointers to different strings are different, and that's  
all we need.  If you prefer numeric IDs, perhaps we'll need a header  
file with all IDs we support.  Alternatively, we need a macro that  
would convert characters to an ID.

-- 
Regards,
Pavel Roskin


