Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LRVP9-0008VB-VT
	for mharc-grub-devel@gnu.org; Mon, 26 Jan 2009 12:37:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LRVP8-0008UZ-NE
	for grub-devel@gnu.org; Mon, 26 Jan 2009 12:37:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LRVP6-0008Sy-Pz
	for grub-devel@gnu.org; Mon, 26 Jan 2009 12:37:46 -0500
Received: from [199.232.76.173] (port=36409 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LRVP6-0008Sk-6S
	for grub-devel@gnu.org; Mon, 26 Jan 2009 12:37:44 -0500
Received: from mx20.gnu.org ([199.232.41.8]:52965)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LRVP2-0008Vm-SF
	for grub-devel@gnu.org; Mon, 26 Jan 2009 12:37:41 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <proski@gnu.org>) id 1LRJG4-0002yW-WB
	for grub-devel@gnu.org; Sun, 25 Jan 2009 23:39:37 -0500
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 25 Jan 2009 23:36:33 -0500
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 64A3C34C6D
	for <grub-devel@gnu.org>; Sun, 25 Jan 2009 23:50:54 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <49765EE8.4050007@impulze.org>
References: <49765EE8.4050007@impulze.org>
Content-Type: text/plain
Date: Sun, 25 Jan 2009 23:36:29 -0500
Message-Id: <1232944589.1604.12.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.3 (2.24.3-1.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Bug in UUID determiniation in fs/fat.c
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
X-List-Received-Date: Mon, 26 Jan 2009 17:37:46 -0000

On Wed, 2009-01-21 at 00:31 +0100, Daniel Mierswa wrote:
> I found that during playing with ls -a. The UUID needs to be
> right-shifted 16 times since it's a 32bit value and we need two 16bit
> values. :)

Applied.  Thank you!

-- 
Regards,
Pavel Roskin


