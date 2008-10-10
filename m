Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KoT8v-0006nH-3Q
	for mharc-grub-devel@gnu.org; Fri, 10 Oct 2008 21:19:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KoT8t-0006nC-Oe
	for grub-devel@gnu.org; Fri, 10 Oct 2008 21:19:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KoT8s-0006mq-Ch
	for grub-devel@gnu.org; Fri, 10 Oct 2008 21:19:38 -0400
Received: from [199.232.76.173] (port=43226 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KoT8s-0006mn-7e
	for grub-devel@gnu.org; Fri, 10 Oct 2008 21:19:38 -0400
Received: from lax-green-bigip-5.dreamhost.com ([208.113.200.5]:40608
	helo=blingymail-a3.g.dreamhost.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jidanni@jidanni.org>) id 1KoT8r-0008Te-Qs
	for grub-devel@gnu.org; Fri, 10 Oct 2008 21:19:37 -0400
Received: from jidanni2.jidanni.org (122-127-45-217.dynamic.hinet.net
	[122.127.45.217]) (using TLSv1 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by blingymail-a3.g.dreamhost.com (Postfix) with ESMTP id 1896714D77D
	for <grub-devel@gnu.org>; Fri, 10 Oct 2008 18:19:37 -0700 (PDT)
To: grub-devel@gnu.org
From: jidanni@jidanni.org
Date: Sat, 11 Oct 2008 05:19:59 +0800
Message-ID: <874p3ki1vk.fsf@jidanni.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: grub-install message should mention --recheck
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
X-List-Received-Date: Sat, 11 Oct 2008 01:19:40 -0000

Please implement these changes in making this typical grub-install
message. Thanks.

     # grub-install /dev/hda
     Installation finished. No error reported.
     This is the contents of the device map /boot/grub/device.map.
-    Check if this is correct or not. If any of the lines is incorrect,
-    fix it and re-run the script `grub-install'.
+    If not correct try --recheck, or fix and rerun.

     (hd0)   /dev/hda


