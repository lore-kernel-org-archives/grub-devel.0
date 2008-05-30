Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K22Dm-0007A8-1V
	for mharc-grub-devel@gnu.org; Fri, 30 May 2008 06:52:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K22Dk-00079a-Fn
	for grub-devel@gnu.org; Fri, 30 May 2008 06:52:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K22Dj-000794-0e
	for grub-devel@gnu.org; Fri, 30 May 2008 06:52:28 -0400
Received: from [199.232.76.173] (port=53005 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K22Di-00078z-IH
	for grub-devel@gnu.org; Fri, 30 May 2008 06:52:26 -0400
Received: from horsea.3ti.be ([62.213.193.164]:33525)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <dag@wieers.com>) id 1K22Di-0006F1-3z
	for grub-devel@gnu.org; Fri, 30 May 2008 06:52:26 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by horsea.3ti.be (Postfix) with ESMTP id 4236A2A806B;
	Fri, 30 May 2008 12:52:25 +0200 (CEST)
X-Virus-Scanned: amavisd-new at 3ti.be
Received: from horsea.3ti.be ([127.0.0.1])
	by localhost (horsea.3ti.be [127.0.0.1]) (amavisd-new, port 10024)
	with LMTP id K0uFRUZ15rE8; Fri, 30 May 2008 12:52:24 +0200 (CEST)
Received: by horsea.3ti.be (Postfix, from userid 546)
	id 6CC3D2A8076; Fri, 30 May 2008 12:52:24 +0200 (CEST)
Received: from localhost (localhost [127.0.0.1])
	by horsea.3ti.be (Postfix) with ESMTP id 594312A806B;
	Fri, 30 May 2008 12:52:24 +0200 (CEST)
Date: Fri, 30 May 2008 12:52:24 +0200 (CEST)
From: Dag Wieers <dag@wieers.com>
Sender: dag@horsea.3ti.be
To: grub-devel@gnu.org
Message-ID: <alpine.LRH.1.10.0805301224580.27348@horsea.3ti.be>
User-Agent: Alpine 1.10 (LRH 962 2008-03-14)
Organization: DAGIT Linux Solutions
X-Extra: We know Linux is the best. It can do infinite loops in five seconds.
	- Linus Torvalds
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: Tim Verhoeven <tim.verhoeven.be@gmail.com>,
	Alasdair Kergon <agk@redhat.com>
Subject: LVM and LVM2 support in Grub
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
X-List-Received-Date: Fri, 30 May 2008 10:52:28 -0000

Hi guys,

Today I met Alasdair Kergon again and Tim brought up the question when we 
can expect LVM support in Grub. This is a feature that is now missing for 
some time and a lot of people are waiting for this.

Alasdair is very interested to make it possible to have Grub use some of 
the LVM functionality to allow for this directly which would probably work 
much better than the existing SoC project that apparently does not support 
the full set of LVM installations that exist.

Would it be posible to have this discussed or have a patch accepted for 
this ? Alasdair said that here at LinuxTag the past few days 7 of Red 
Hat's LVM engineers were present and they had some internal meetings. I 
am pretty sure Red Hat can make some resources available to make this 
work.

What is necessary to get this thing going and committed upstream ? Who can 
help with this from the Grub community ?

PS I am just trying to ignite some discussion so that I can use this 
myself as a happy Linux, Grub and LVM user ;-)

Thanks in advance,
-- 
--   dag wieers,  dag@wieers.com,  http://dag.wieers.com/   --
[Any errors in spelling, tact or fact are transmission errors]


