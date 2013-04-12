Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UQYOP-0005Tk-KT
	for mharc-grub-devel@gnu.org; Fri, 12 Apr 2013 03:27:29 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42700)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UQYOM-0005TD-2R
	for grub-devel@gnu.org; Fri, 12 Apr 2013 03:27:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UQYOK-0004oh-Hw
	for grub-devel@gnu.org; Fri, 12 Apr 2013 03:27:25 -0400
Received: from collab.rosalab.ru ([217.199.216.181]:58469)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UQYOK-0004oU-AD
	for grub-devel@gnu.org; Fri, 12 Apr 2013 03:27:24 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by collab.rosalab.ru (Postfix) with ESMTP id C955829C28E
	for <grub-devel@gnu.org>; Fri, 12 Apr 2013 11:27:22 +0400 (MSK)
X-Virus-Scanned: amavisd-new at rosalab.ru
Received: from collab.rosalab.ru ([127.0.0.1])
	by localhost (collab.rosalab.ru [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id XHOMpuQiusGr for <grub-devel@gnu.org>;
	Fri, 12 Apr 2013 11:27:22 +0400 (MSK)
Received: from icedphoenix.localnet (unknown [10.168.1.56])
	by collab.rosalab.ru (Postfix) with ESMTPSA id 3FF8129C28C
	for <grub-devel@gnu.org>; Fri, 12 Apr 2013 11:27:22 +0400 (MSK)
From: Vladimir Testov <vladimir.testov@rosalab.ru>
To: grub-devel@gnu.org
Subject: Re: [3/4] [PATCH] start angle (option of circular_progress) is
	measured in unusual quantities
Date: Fri, 12 Apr 2013 11:27:21 +0400
Message-ID: <2436865.mmQVWtOiim@icedphoenix>
User-Agent: KMail/4.9.5 (Linux/3.5.0-26-generic; KDE/4.9.5; x86_64; ; )
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="us-ascii"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 217.199.216.181
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Apr 2013 07:27:28 -0000

>I think "XXX deg" is enough. It avoids confusion with single/plural
>forms and we just need something to distinguish from plain number.

Maybe we should use all three keywords - "deg", "degree", "degrees" ?

>Please add also documentation for it.

Ok. Please tell me where and how should I do it. :)

-- 
With best regards,
_______________________________
Vladimir Testov, ROSA Laboratory.
www.rosalab.ru

