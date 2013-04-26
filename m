Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UVj6K-0002l0-R7
	for mharc-grub-devel@gnu.org; Fri, 26 Apr 2013 09:54:12 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33257)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UVj6I-0002kJ-KX
	for grub-devel@gnu.org; Fri, 26 Apr 2013 09:54:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UVj6H-0005eB-EK
	for grub-devel@gnu.org; Fri, 26 Apr 2013 09:54:10 -0400
Received: from collab.rosalab.ru ([217.199.216.181]:33641)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UVj6H-0005do-6V
	for grub-devel@gnu.org; Fri, 26 Apr 2013 09:54:09 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by collab.rosalab.ru (Postfix) with ESMTP id 8CB7729C264
	for <grub-devel@gnu.org>; Fri, 26 Apr 2013 17:54:07 +0400 (MSK)
X-Virus-Scanned: amavisd-new at rosalab.ru
Received: from collab.rosalab.ru ([127.0.0.1])
	by localhost (collab.rosalab.ru [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id Pcexybv5SUrJ for <grub-devel@gnu.org>;
	Fri, 26 Apr 2013 17:54:07 +0400 (MSK)
Received: from icedphoenix.localnet (unknown [10.168.1.56])
	by collab.rosalab.ru (Postfix) with ESMTPSA id 0F05429C260
	for <grub-devel@gnu.org>; Fri, 26 Apr 2013 17:54:06 +0400 (MSK)
From: Vladimir Testov <vladimir.testov@rosalab.ru>
To: grub-devel@gnu.org
Subject: 15 Patches, which aren't commented or accepted yet
Date: Fri, 26 Apr 2013 17:54:06 +0400
Message-ID: <1473558.NjSsOkerik@icedphoenix>
User-Agent: KMail/4.10.2 (Linux/3.8.0-19-generic; KDE/4.10.2; x86_64; ; )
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
X-List-Received-Date: Fri, 26 Apr 2013 13:54:12 -0000

Hello again!

I write this letter only for purpose of combining information in one place and 
to make sure the patches I wrote weren't lost or forgotten.

So, you can close this message if you don't need this information.

1 (from March, 27)
[PATCH][BUGFIX] wrong determination of first printed entry in some cases
http://lists.gnu.org/archive/html/grub-devel/2013-03/msg00112.html

2-11
[gfxmenu/list] patches (except 9th)

12-15
4 new patches:

-start_angle patch
-documentation update
-remove outdated code
-terminal window moving options

and unresolved question about multistring support:
I can't make it work with existing line-breaking mechanism and need some help 
to understand why.


Thanks to all!

-- 
With best regards,
_______________________________
Vladimir Testov, ROSA Laboratory.
www.rosalab.ru

