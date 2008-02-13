Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JPKPw-0004Tb-9i
	for mharc-grub-devel@gnu.org; Wed, 13 Feb 2008 11:25:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JPKPv-0004SE-AA
	for grub-devel@gnu.org; Wed, 13 Feb 2008 11:25:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JPKPt-0004Ps-Hu
	for grub-devel@gnu.org; Wed, 13 Feb 2008 11:25:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JPKPs-0004PN-V0
	for grub-devel@gnu.org; Wed, 13 Feb 2008 11:25:01 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JPKPs-0000yD-CO
	for grub-devel@gnu.org; Wed, 13 Feb 2008 11:25:00 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JPKPk-0004z3-MB
	for grub-devel@gnu.org; Wed, 13 Feb 2008 16:24:53 +0000
Received: from cpe-58-170-108-206.sa.bigpond.net.au ([58.170.108.206])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 13 Feb 2008 16:24:52 +0000
Received: from arthur.marsh by cpe-58-170-108-206.sa.bigpond.net.au with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 13 Feb 2008 16:24:52 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Thu, 14 Feb 2008 02:49:50 +1030
Message-ID: <cuhb85-797.ln1@CPE-124-182-119-184.sa.bigpond.net.au>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: cpe-58-170-108-206.sa.bigpond.net.au
User-Agent: Mozilla-Thunderbird 2.0.0.9 (X11/20080110)
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Starting grub 2 from grub legacy?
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
X-List-Received-Date: Wed, 13 Feb 2008 16:25:03 -0000

  Hi, I am running Debian unstable on i386 (Pentium II) and have:

grub-pc 1.96+20080210-1 installed, although the grub menu I am presented 
with is from grub-legacy.

It used to be possible to boot grub 2 from a menu entry in 
/boot/grub/menu.lst of grub-legacy but that entry was removed by a 
recent upgrade and I didn't save a copy )-:.

What entry should be put in grub-legacy's menu.lst to present the option 
to run grub 2?

Regards,

Arthur.



