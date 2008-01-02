Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J9z7c-0006ms-6m
	for mharc-grub-devel@gnu.org; Wed, 02 Jan 2008 03:38:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J9z7a-0006mh-J5
	for grub-devel@gnu.org; Wed, 02 Jan 2008 03:38:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J9z7Z-0006mV-3e
	for grub-devel@gnu.org; Wed, 02 Jan 2008 03:38:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J9z7Z-0006mS-0s
	for grub-devel@gnu.org; Wed, 02 Jan 2008 03:38:41 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J9z7Y-0006M8-NH
	for grub-devel@gnu.org; Wed, 02 Jan 2008 03:38:40 -0500
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 02 Jan 2008 03:38:39 -0500
Received: from pool-71-185-139-43.phlapa.east.verizon.net
	(pool-71-185-139-43.phlapa.east.verizon.net [71.185.139.43]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 02 Jan 2008
	03:38:39 -0500
Message-ID: <20080102033839.e0mqd4sbsoo8k0og@webmail.spamcop.net>
Date: Wed, 02 Jan 2008 03:38:39 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <20071231025959.bl1lmk1q0wwosgg4@webmail.spamcop.net>
	<20071231135859.GB17781@thorin>
In-Reply-To: <20071231135859.GB17781@thorin>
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
Subject: Re: Treating .old Linux kernels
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
X-List-Received-Date: Wed, 02 Jan 2008 08:38:42 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> I don't have a strong opinion on this, but I'd opt for trying   
> harder.  Skipping
> .old breaks compatibility with existing update-grub that is provided with
> Debian (and derivatives) for GRUB Legacy, which means there's a big userbase
> that has come to expect this behaviour.
>
> Not that I care much about compatibility in the proper sense of the word, but
> rather about output that is visible to the user.

OK, done.  At least the ".old" issue is visible in the code now and  
can be handled differently if desired.

-- 
Regards,
Pavel Roskin


