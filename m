Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JbMK6-0006UE-Qz
	for mharc-grub-devel@gnu.org; Mon, 17 Mar 2008 16:52:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JbMK4-0006Tv-NR
	for grub-devel@gnu.org; Mon, 17 Mar 2008 16:52:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JbMK2-0006Th-2U
	for grub-devel@gnu.org; Mon, 17 Mar 2008 16:52:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JbMK1-0006Te-Uc
	for grub-devel@gnu.org; Mon, 17 Mar 2008 16:52:41 -0400
Received: from [67.55.143.10] (helo=thinix-laptop.local.rdi1.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <albrecht@rdi1.com>) id 1JbMK1-0003An-Dm
	for grub-devel@gnu.org; Mon, 17 Mar 2008 16:52:41 -0400
Received: from thinix-laptop.local.rdi1.com (localhost [127.0.0.1])
	by thinix-laptop.local.rdi1.com (8.14.1/8.14.1/Debian-8ubuntu1) with
	ESMTP id m2HKQWmi012489
	for <grub-devel@gnu.org>; Mon, 17 Mar 2008 15:26:32 -0500
Received: (from thinix@localhost)
	by thinix-laptop.local.rdi1.com (8.14.1/8.14.1/Submit) id
	m2HKQW2I012488
	for grub-devel@gnu.org; Mon, 17 Mar 2008 15:26:32 -0500
X-Authentication-Warning: thinix-laptop.local.rdi1.com: thinix set sender to
	albrecht@rdi1.com using -f
From: Paul Albrecht <albrecht@rdi1.com>
To: grub-devel@gnu.org
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
Date: Mon, 17 Mar 2008 15:26:32 -0500
Message-Id: <1205785592.12352.1.camel@thinix-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.1 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 1)
X-Greylist: delayed 1569 seconds by postgrey-1.27 at monty-python;
	Mon, 17 Mar 2008 16:52:41 EDT
Subject: Does grub have to write to the boot device to boot a system?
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
X-List-Received-Date: Mon, 17 Mar 2008 20:52:45 -0000

Hi,

A question: Does grub have to write to the boot device to boot a system?
If not, is there an option to inhibit grub from writing to the boot
device?

-- 

Paul Albrecht


