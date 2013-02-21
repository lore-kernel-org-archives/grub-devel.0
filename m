Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U8T0W-00068S-Ra
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2013 05:04:04 -0500
Received: from eggs.gnu.org ([208.118.235.92]:36302)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1U8T0O-00067X-5k
	for grub-devel@gnu.org; Thu, 21 Feb 2013 05:04:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1U8T0H-0003Uz-QL
	for grub-devel@gnu.org; Thu, 21 Feb 2013 05:03:56 -0500
Received: from collab.rosalab.ru ([217.199.216.181]:50484)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1U8T0H-0003UE-Ip
	for grub-devel@gnu.org; Thu, 21 Feb 2013 05:03:49 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by collab.rosalab.ru (Postfix) with ESMTP id 1A8E829C287
	for <grub-devel@gnu.org>; Thu, 21 Feb 2013 14:03:47 +0400 (MSK)
X-Virus-Scanned: amavisd-new at rosalab.ru
Received: from collab.rosalab.ru ([127.0.0.1])
	by localhost (collab.rosalab.ru [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 9Vuxz8O1U8xt for <grub-devel@gnu.org>;
	Thu, 21 Feb 2013 14:03:46 +0400 (MSK)
Received: from icedphoenix.localnet (unknown [10.168.1.56])
	by collab.rosalab.ru (Postfix) with ESMTPSA id 79BB929C249
	for <grub-devel@gnu.org>; Thu, 21 Feb 2013 14:03:46 +0400 (MSK)
From: Vladimir Testov <vladimir.testov@rosalab.ru>
To: grub-devel@gnu.org
Subject: Once again, about unset parameter in circular progress bar.
Date: Thu, 21 Feb 2013 14:03:46 +0400
Message-ID: <1377473.GTu5nuBXb5@icedphoenix>
User-Agent: KMail/4.9.4 (Linux/3.5.0-23-generic; KDE/4.9.4; x86_64; ; )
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
X-List-Received-Date: Thu, 21 Feb 2013 10:04:03 -0000

1)
I've send message to grub-devel some time ago, but received no answer.
I've opened update-request on bugzilla
https://savannah.gnu.org/bugs/index.php?38363

2)
Also I want to discuss some thoughts about the boot menu list. I've written a 
message about than (one long message) but it also wasn't answered.

The last is about gfxmenu/gui_list.c
I see two ways of the modifications I did mention - either make item_height a 
overall item's height (with boxing) or make some corrections to selected 
item's height (now it's item_height-1 ), function get_num_shown_items (now 
it's incorrect, see previous message) and overall menu boxing (now it's drawn 
inside selected rectangle, but not outside - so we don't have "boxing" effect)

I would gladly make patches for either way.

3)
Am I beeing ignored? Or did I say something wrong? I'm just wish to help.

Waiting for feedback.

-- 
With best regards,
_______________________________
Vladimir Testov, ROSA Laboratory.
www.rosalab.ru

