Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O4Ukf-0000Md-OQ
	for mharc-grub-devel@gnu.org; Wed, 21 Apr 2010 03:53:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O4UkZ-0000Lf-QN
	for grub-devel@gnu.org; Wed, 21 Apr 2010 03:53:36 -0400
Received: from [140.186.70.92] (port=53722 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O4UkV-0000Kc-19
	for grub-devel@gnu.org; Wed, 21 Apr 2010 03:53:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <gburanov@gmail.com>) id 1O4UkT-0001pr-7F
	for grub-devel@gnu.org; Wed, 21 Apr 2010 03:53:30 -0400
Received: from aa.81.b6.static.xlhost.com ([207.182.129.170]:49892
	helo=wombat.diezmil.com) by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <gburanov@gmail.com>) id 1O4UkT-0001pd-1X
	for grub-devel@gnu.org; Wed, 21 Apr 2010 03:53:29 -0400
Received: from wombat (wombat [127.0.0.1])
	by wombat.diezmil.com (8.14.2/8.14.2) with ESMTP id o3L7rRTd029748
	for <grub-devel@gnu.org>; Wed, 21 Apr 2010 03:53:27 -0400
Date: Wed, 21 Apr 2010 03:53:27 -0400
From: gburanov@gmail.com
To: grub-devel@gnu.org
Message-ID: <22824150.11271836407741.JavaMail.root@wombat>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: GRUB2 for UEFI crashes at startup when we got 8 gigabyte of memory
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 21 Apr 2010 07:53:36 -0000

In Febryary I was testing GRUB for UEFI and noticed that it was simply crashing.

See topic
http://lists.gnu.org/archive/html/grub-devel/2010-02/msg00000.html

At that time I blamed incorrect UEFI implementation on that computer (cause it worked fine on another one), but now I noticed that when I took off one memory stick, everything is working fine on that special computer!!!!

So, it seems that GRUB2 is crashing on computers with  8 gb of memory (or more?)

Is it known bug? Are there workarounds?


--
This message was sent on behalf of gburanov@gmail.com at openSubscriber.com
http://www.opensubscriber.com/messages/grub-devel@gnu.org/topic.html


