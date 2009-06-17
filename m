Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MH2zB-0004nA-H1
	for mharc-grub-devel@gnu.org; Wed, 17 Jun 2009 17:48:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MH2z9-0004lH-1z
	for grub-devel@gnu.org; Wed, 17 Jun 2009 17:47:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MH2z4-0004fv-AM
	for grub-devel@gnu.org; Wed, 17 Jun 2009 17:47:58 -0400
Received: from [199.232.76.173] (port=33161 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MH2z4-0004fi-2x
	for grub-devel@gnu.org; Wed, 17 Jun 2009 17:47:54 -0400
Received: from c60.cesmail.net ([216.154.195.49]:14540)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MH2z3-0004mc-GG
	for grub-devel@gnu.org; Wed, 17 Jun 2009 17:47:53 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 17 Jun 2009 17:47:49 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id B782334C6D
	for <grub-devel@gnu.org>; Wed, 17 Jun 2009 17:53:15 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
Content-Type: text/plain
Date: Wed, 17 Jun 2009 17:47:48 -0400
Message-Id: <1245275268.32616.62.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Warning free build achieved, coreboot documentation updated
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
X-List-Received-Date: Wed, 17 Jun 2009 21:47:59 -0000

Hello!

I have fixed the remaining warnings in the coreboot build, so now GRUB
builds without warnings for all 7 supported platforms in the default
configuration.  Let's keep it this way.

I was unable to compile coreboot-v3, but I succeeded at compiling
coreboot-v2 for qemu.  It's not trivial, so I had to make a script.  The
script has been posted on http://grub.enbug.org/CoreBoot

-- 
Regards,
Pavel Roskin


