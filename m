Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J2TdG-0004dH-7X
	for mharc-grub-devel@gnu.org; Wed, 12 Dec 2007 10:36:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J2TdE-0004co-Je
	for grub-devel@gnu.org; Wed, 12 Dec 2007 10:36:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J2TdD-0004cD-4k
	for grub-devel@gnu.org; Wed, 12 Dec 2007 10:36:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J2TdC-0004c8-RO
	for grub-devel@gnu.org; Wed, 12 Dec 2007 10:36:18 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J2TdC-00089T-Kz
	for grub-devel@gnu.org; Wed, 12 Dec 2007 10:36:18 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 12 Dec 2007 10:36:17 -0500
Received: from pool-71-175-123-81.phlapa.east.verizon.net
	(pool-71-175-123-81.phlapa.east.verizon.net [71.175.123.81]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 12 Dec 2007
	10:36:17 -0500
Message-ID: <20071212103617.6b6antbf484sc0o4@webmail.spamcop.net>
Date: Wed, 12 Dec 2007 10:36:17 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <1196963148.15804.44.camel@dv> <20071212143056.GA6180@thorin>
In-Reply-To: <20071212143056.GA6180@thorin>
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
Subject: Re: Switching to git?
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
X-List-Received-Date: Wed, 12 Dec 2007 15:36:20 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> I myself have no objection.  I'd prefer svn, but that's not supported by
> Savannah yet, and anything is better than CVS IMO.  In the event that we
> decide to migrate to svn in the future, though, is there an easy path
> from git to svn?

I believe git-svn (included with git) should be able to do it.  I'm  
quite sure it would work fine for linear history, but things may be  
trickier if branches are used.

However, I think nobody would want to go from git to svn.  Alone the  
ability to work on more than one patch at once is like getting an  
extra dimension, something that very few would want to give up.

-- 
Regards,
Pavel Roskin


