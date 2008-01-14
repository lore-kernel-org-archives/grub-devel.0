Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEQ8H-0007sx-NZ
	for mharc-grub-devel@gnu.org; Mon, 14 Jan 2008 09:17:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEQ8F-0007qg-VJ
	for grub-devel@gnu.org; Mon, 14 Jan 2008 09:17:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEQ8B-0007nl-KR
	for grub-devel@gnu.org; Mon, 14 Jan 2008 09:17:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEQ8B-0007ni-FC
	for grub-devel@gnu.org; Mon, 14 Jan 2008 09:17:39 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JEQ8B-0003TP-6z
	for grub-devel@gnu.org; Mon, 14 Jan 2008 09:17:39 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 14 Jan 2008 09:17:38 -0500
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 104A8618FE1
	for <grub-devel@gnu.org>; Mon, 14 Jan 2008 09:17:38 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080113194543.GA20623@thorin>
References: <20080113194543.GA20623@thorin>
Content-Type: text/plain
Date: Mon, 14 Jan 2008 09:17:37 -0500
Message-Id: <1200320257.13534.1.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 (2.12.2-3.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] portable exit() in IEEE-1275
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
X-List-Received-Date: Mon, 14 Jan 2008 14:17:44 -0000


On Sun, 2008-01-13 at 20:45 +0100, Robert Millan wrote:
> This patch reimplements grub_exit() portably as a wrapper.  The exit
> client service is defined in IEEE-1275.
> 
> Anyway, just to be sure: Please, can someone test my patch to check it
> won't break on Apple, IBM... ?

Works fine on PowerMac G3.  Looks much better.  Instead of the scary
trap message with addresses and registers, grub exits with "EXIT called
ok".

-- 
Regards,
Pavel Roskin


