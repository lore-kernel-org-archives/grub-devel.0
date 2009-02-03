Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LUTH3-0007kt-Vc
	for mharc-grub-devel@gnu.org; Tue, 03 Feb 2009 16:57:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LUTH2-0007kb-IK
	for grub-devel@gnu.org; Tue, 03 Feb 2009 16:57:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LUTH1-0007kJ-22
	for grub-devel@gnu.org; Tue, 03 Feb 2009 16:57:40 -0500
Received: from [199.232.76.173] (port=59666 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LUTH0-0007kG-S7
	for grub-devel@gnu.org; Tue, 03 Feb 2009 16:57:38 -0500
Received: from c60.cesmail.net ([216.154.195.49]:20657)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LUTH0-0003LD-Cy
	for grub-devel@gnu.org; Tue, 03 Feb 2009 16:57:38 -0500
Received: from unknown (HELO smtprelay1.cesmail.net) ([192.168.1.111])
	by c60.cesmail.net with ESMTP; 03 Feb 2009 16:57:37 -0500
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay1.cesmail.net (Postfix) with ESMTPSA id 3618434C69
	for <grub-devel@gnu.org>; Tue,  3 Feb 2009 16:58:25 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <9sfc56-58g.ln1@ppp150-101-64-129.as1.adl6.internode.on.net>
References: <9sfc56-58g.ln1@ppp150-101-64-129.as1.adl6.internode.on.net>
Content-Type: text/plain
Date: Tue, 03 Feb 2009 16:57:34 -0500
Message-Id: <1233698254.17258.3.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.3 (2.24.3-1.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: update-grub failing only reporting "exiting with value 1" when
 problems with /boot/grub/device.map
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
X-List-Received-Date: Tue, 03 Feb 2009 21:57:41 -0000

On Sat, 2009-01-31 at 10:12 +1030, Arthur Marsh wrote:
> Hi, I had an update-grub fail only reporting "exiting with value 1".

I cannot find "exiting with value" anywhere in the current grub2 sources
from Subversion.  Moreover, "update-grub" has been renamed to
grub-mkconfig.

-- 
Regards,
Pavel Roskin


