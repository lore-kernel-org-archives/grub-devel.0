Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFHHn-0008Fu-4S
	for mharc-grub-devel@gnu.org; Sat, 05 Jul 2008 19:35:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFHHk-0008FC-4R
	for grub-devel@gnu.org; Sat, 05 Jul 2008 19:35:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFHHi-0008En-HG
	for grub-devel@gnu.org; Sat, 05 Jul 2008 19:35:19 -0400
Received: from [199.232.76.173] (port=50282 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFHHi-0008Ek-Bw
	for grub-devel@gnu.org; Sat, 05 Jul 2008 19:35:18 -0400
Received: from c60.cesmail.net ([216.154.195.49]:30363)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KFHHi-0006Rn-14
	for grub-devel@gnu.org; Sat, 05 Jul 2008 19:35:18 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 05 Jul 2008 19:35:17 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 2C9FA618F22
	for <grub-devel@gnu.org>; Sat,  5 Jul 2008 19:35:17 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <487002C8.3030307@isaac.cedarswampstudios.org>
References: <487002C8.3030307@isaac.cedarswampstudios.org>
Content-Type: text/plain
Date: Sat, 05 Jul 2008 19:35:15 -0400
Message-Id: <1215300915.17114.31.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 (2.22.2-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: "GRUB Loading kernel..." message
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
X-List-Received-Date: Sat, 05 Jul 2008 23:35:20 -0000

On Sat, 2008-07-05 at 19:24 -0400, Isaac Dupree wrote:

> .  Although, looking at the files, boot/i386/pc/boot.S outputs "GRUB " 
> and boot/i386/pc/diskboot.S outputs "Loading kernel", so the parts 
> actually mean different things: maybe it's important that it prints 
> "GRUB " first in case it never prints anything else?  perhaps there are 
> other possible code-paths?  In any case, then maybe it should say
> "GRUB Loading GRUB kernel", or, "GRUB Loading itself" :-)

Considering that diskboot.img is limited to 512 bytes, I'd rather go
with "loading" without "kernel".  The result would be "GRUB loading",
which would look better than your proposals.  The saved bytes could be
used for some good purpose eventually.

-- 
Regards,
Pavel Roskin


