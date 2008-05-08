Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ju8Sx-0007qn-L1
	for mharc-grub-devel@gnu.org; Thu, 08 May 2008 11:55:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ju8Sv-0007pv-9x
	for grub-devel@gnu.org; Thu, 08 May 2008 11:55:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ju8St-0007ns-Ns
	for grub-devel@gnu.org; Thu, 08 May 2008 11:55:28 -0400
Received: from [199.232.76.173] (port=33702 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ju8St-0007nm-IB
	for grub-devel@gnu.org; Thu, 08 May 2008 11:55:27 -0400
Received: from c60.cesmail.net ([216.154.195.49]:48562)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1Ju8St-0000UM-1E
	for grub-devel@gnu.org; Thu, 08 May 2008 11:55:27 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 08 May 2008 11:55:25 -0400
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 20EAD619058
	for <grub-devel@gnu.org>; Thu,  8 May 2008 11:55:25 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200805080454.54578.isaacmarcos100010@gmail.com>
References: <200805080454.54578.isaacmarcos100010@gmail.com>
Content-Type: text/plain
Date: Thu, 08 May 2008 11:55:24 -0400
Message-Id: <1210262124.23398.18.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1 (2.22.1-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-probe gets a segfault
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
X-List-Received-Date: Thu, 08 May 2008 15:55:30 -0000

On Thu, 2008-05-08 at 04:54 -0430, Isaac M. Marcos wrote:
> I have open a ticket in bugs.debian.org numbered 478401 referring to a 
> segfault that grub-probe is getting.

URL for convenience of others:
http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=478401

> Robert Millan suggested to bring this problem here.
> 
> What should i do?

Try running update-grub manually.  Try reproducing the crash in a way
that doesn't involve anything Debian specific.  Try the CVS version.
Try debugging the codedump.

> Am i in the right place?

Yes

-- 
Regards,
Pavel Roskin


