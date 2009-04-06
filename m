Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lqft3-00021f-6c
	for mharc-grub-devel@gnu.org; Sun, 05 Apr 2009 23:52:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lqft2-00021R-43
	for grub-devel@gnu.org; Sun, 05 Apr 2009 23:52:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lqfsx-00021F-MO
	for grub-devel@gnu.org; Sun, 05 Apr 2009 23:52:39 -0400
Received: from [199.232.76.173] (port=35267 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lqfsx-00021C-Kj
	for grub-devel@gnu.org; Sun, 05 Apr 2009 23:52:35 -0400
Received: from c60.cesmail.net ([216.154.195.49]:60102)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1Lqfsx-0004rh-7u
	for grub-devel@gnu.org; Sun, 05 Apr 2009 23:52:35 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 05 Apr 2009 23:52:33 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 1C85F34C88
	for <grub-devel@gnu.org>; Sun,  5 Apr 2009 23:53:41 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <801b48df0904052047w45f3de40u752f002c92b09e20@mail.gmail.com>
References: <801b48df0904052047w45f3de40u752f002c92b09e20@mail.gmail.com>
Content-Type: text/plain
Date: Sun, 05 Apr 2009 23:52:33 -0400
Message-Id: <1238989953.32736.27.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 (2.24.5-1.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub2 and network boot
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
X-List-Received-Date: Mon, 06 Apr 2009 03:52:40 -0000

On Sun, 2009-04-05 at 22:47 -0500, Dallas Clement wrote:
> Hello All,
> 
> Forgive me for asking a newb question, but could someone please tell
> me how to configure grub2 to do either a TFTP or NFS boot?  I am
> assuming this functionality exists in grub2.
> 
> I'm working with a 686 processor and a Realtek 8169 PHY.

GRUB2 has no networking support yet.  It is planned, but the current
status is "looking for members": http://grub.enbug.org/Subprojects

-- 
Regards,
Pavel Roskin


