Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJY1H-0006y7-VK
	for mharc-grub-devel@gnu.org; Thu, 17 Jul 2008 14:16:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJY1F-0006xh-VU
	for grub-devel@gnu.org; Thu, 17 Jul 2008 14:15:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJY1E-0006xR-Dk
	for grub-devel@gnu.org; Thu, 17 Jul 2008 14:15:57 -0400
Received: from [199.232.76.173] (port=44641 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJY1E-0006xO-8T
	for grub-devel@gnu.org; Thu, 17 Jul 2008 14:15:56 -0400
Received: from c60.cesmail.net ([216.154.195.49]:19543)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KJY1D-00010i-9I
	for grub-devel@gnu.org; Thu, 17 Jul 2008 14:15:56 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 17 Jul 2008 14:15:50 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 178344F1869
	for <grub-devel@gnu.org>; Thu, 17 Jul 2008 14:15:50 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1216314198.21767.36.camel@localhost>
References: <1216313442.16120.29.camel@dv>
	<1216314198.21767.36.camel@localhost>
Content-Type: text/plain; charset=ISO-8859-1
Date: Thu, 17 Jul 2008 14:15:49 -0400
Message-Id: <1216318549.1045.0.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 8bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Simplify target and platform checks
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
X-List-Received-Date: Thu, 17 Jul 2008 18:15:58 -0000

On Thu, 2008-07-17 at 19:03 +0200, Javier Martín wrote:

> Confirmed to work on amd64 PC with Ubuntu Hardy (default system type
> from config.guess is x86_64-unknown-linux-gnu)

Thanks.  Applied.

-- 
Regards,
Pavel Roskin


