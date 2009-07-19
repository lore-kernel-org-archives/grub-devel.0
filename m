Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSTtq-0003A4-HI
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2009 06:45:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSTtn-000386-L8
	for grub-devel@gnu.org; Sun, 19 Jul 2009 06:45:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSTti-00033a-VC
	for grub-devel@gnu.org; Sun, 19 Jul 2009 06:45:43 -0400
Received: from [199.232.76.173] (port=57054 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSTti-00033Q-Mz
	for grub-devel@gnu.org; Sun, 19 Jul 2009 06:45:38 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:48944)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MSTth-0001gn-Sr
	for grub-devel@gnu.org; Sun, 19 Jul 2009 06:45:38 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 2AC534C810F
	for <grub-devel@gnu.org>; Sun, 19 Jul 2009 12:45:06 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id DEA9C4C80D9
	for <grub-devel@gnu.org>; Sun, 19 Jul 2009 12:45:03 +0200 (CEST)
Message-Id: <3D642450-0689-43A3-AC95-9711066FDDF3@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Sun, 19 Jul 2009 12:45:03 +0200
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH] Support for OSX (replace the old one)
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
X-List-Received-Date: Sun, 19 Jul 2009 10:45:43 -0000

Hi,

here's a patch so grub-setup can be compiled and work on MacOSX.

The only problem remaining is trampoline (nested functions), because  
OSX don't want
to execute code in the heap.

This patch is a rewriting of the last patch with good identation and  
no misleading variables.

Best Regards
Yves Blusseau




