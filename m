Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K3w99-0005qh-Em
	for mharc-grub-devel@gnu.org; Wed, 04 Jun 2008 12:47:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K3w95-0005ko-EY
	for grub-devel@gnu.org; Wed, 04 Jun 2008 12:47:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K3w93-0005fz-EH
	for grub-devel@gnu.org; Wed, 04 Jun 2008 12:47:30 -0400
Received: from [199.232.76.173] (port=56219 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K3w93-0005fm-2C
	for grub-devel@gnu.org; Wed, 04 Jun 2008 12:47:29 -0400
Received: from c60.cesmail.net ([216.154.195.49]:5881)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K3w91-0005C4-SJ
	for grub-devel@gnu.org; Wed, 04 Jun 2008 12:47:28 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 04 Jun 2008 12:47:13 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 52B88619058
	for <grub-devel@gnu.org>; Wed,  4 Jun 2008 12:47:13 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Wed, 04 Jun 2008 12:47:12 -0400
Message-Id: <1212598032.15804.9.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1 (2.22.1-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Floating point usage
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
X-List-Received-Date: Wed, 04 Jun 2008 16:47:31 -0000

Hello!

I tried to compile the current grub on Fedora 9 for PowerPC, but it
failed due to floating point usage in ls.  Sorry, I don't have the exact
message handy.

Anyway, there are several references to "float" and "double" in the
code, and I think it's wrong.  GRUB should be able to work on systems
with no floating point support and on systems where the floating point
device needs to be activated.  Even Linux kernel avoids using floating
point.

If everyone is fine, I'll try to remove all floating point stuff from
the code.

-- 
Regards,
Pavel Roskin


