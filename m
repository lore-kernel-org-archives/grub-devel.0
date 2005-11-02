Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EXFUa-0003VA-6i
	for mharc-grub-devel@gnu.org; Wed, 02 Nov 2005 05:05:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EXFTq-0003Lv-Te
	for grub-devel@gnu.org; Wed, 02 Nov 2005 05:04:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EXFTo-0003LN-3A
	for grub-devel@gnu.org; Wed, 02 Nov 2005 05:04:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EXFIg-0001Xe-PC
	for grub-devel@gnu.org; Wed, 02 Nov 2005 04:52:59 -0500
Received: from [193.144.10.29] (helo=relay1.udl.es)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EXFIg-0001oT-Ov
	for grub-devel@gnu.org; Wed, 02 Nov 2005 04:52:59 -0500
Received: from jupiter.udl.net (jupiter.udl.net [172.16.2.2])
	by relay1.udl.es (8.13.4/8.13.4) with ESMTP id jA29q2ml004391
	for <grub-devel@gnu.org>; Wed, 2 Nov 2005 10:52:11 +0100
Received: from epssu-25 (eupsu_25 [172.16.3.205])
	by jupiter.udl.net (8.11.7p1+Sun/8.11.6) with ESMTP id jA29fTe00019
	for <grub-devel@gnu.org>; Wed, 2 Nov 2005 10:41:29 +0100 (MET)
Date: Wed, 02 Nov 2005 10:41:30 +0100
From: "adrian15" <adrian15@raulete.net>
To: grub-devel@gnu.org
In-Reply-To: <200510272026.j9RKQ7RC026870@dell01.dinaserver.com>
References: <200510272026.j9RKQ7RC026870@dell01.dinaserver.com>
Message-ID: <jbm.20051102104130.dd6ea6e4@epssu-25>
X-Mailer: JBMail 3.2
X-Virus-Scanned: ClamAV 0.86.1/1156/Tue Nov  1 23:40:51 2005 on relay1.udl.es
X-Virus-Status: Clean
Subject: Re: Automatic backup with grub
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
X-List-Received-Date: Wed, 02 Nov 2005 10:04:34 -0000
X-List-Received-Date: Wed, 02 Nov 2005 10:04:34 -0000
X-List-Received-Date: Wed, 02 Nov 2005 10:04:34 -0000
X-List-Received-Date: Wed, 02 Nov 2005 10:04:34 -0000

> On Thursday 27 Oct 2005 17:03, E Leibovich wrote:
> > As I'm planning to use it as a recovery console I
> > prefer loading linux won't be dependable of loading
> > windows, but that it'll be loaded on its on each week
> > or each 10 boots. It seems to me that grub requires a
> > very small patch in order to make partitionX loaded 10
> > times and then to go back to default - am I correct?
> 
> No, you can use GRUB Legacy's savedefault command. See:
> http://www.gnu.org/software/grub/manual/grub.html#Booting-once_002donly
> That way requires 10 menu entries for booting Windows.

Hi! What have you done at the end?
Have you tried my solution (http://lists.gnu.org/archive/html/bug-
grub/2005-10/msg00049.html ) or do you prefer the savedefault one (the one 
above here) because you do not depend on windows xp?


adrian15



