Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JBy12-0007Mi-0p
	for mharc-grub-devel@gnu.org; Mon, 07 Jan 2008 14:52:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JBy10-0007MH-LW
	for grub-devel@gnu.org; Mon, 07 Jan 2008 14:52:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JBy0v-0007LU-0l
	for grub-devel@gnu.org; Mon, 07 Jan 2008 14:52:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JBy0u-0007LR-UP
	for grub-devel@gnu.org; Mon, 07 Jan 2008 14:52:00 -0500
Received: from ironport-smtp02.maxnet.net.nz ([123.100.71.102])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daniel@centurion.net.nz>) id 1JBy0u-0001NJ-Gu
	for grub-devel@gnu.org; Mon, 07 Jan 2008 14:52:00 -0500
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: Ao8CAPsQgkfKWSAG/2dsb2JhbACoLA
Received: from smtp01.maxnet.net.nz ([202.89.32.6])
	by ironport-smtp02.maxnet.net.nz with ESMTP; 08 Jan 2008 08:51:51 +1300
Received: from [192.168.2.90] (port166-126.ubs.maxnet.net.nz [203.89.166.126])
	by smtp01.maxnet.net.nz (Postfix) with ESMTP id 8E50A672251
	for <grub-devel@gnu.org>; Tue,  8 Jan 2008 08:51:50 +1300 (NZDT)
From: "Centurion Computer Technology (2005) Ltd" <daniel@centurion.net.nz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Organization: Centurion Computer Technology (2005) Ltd
Date: Tue, 08 Jan 2008 08:51:49 +1300
Message-Id: <1199735509.7308.68.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.0 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Debian Packaging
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
X-List-Received-Date: Mon, 07 Jan 2008 19:52:07 -0000

Hi,

I plan to spend some time working on the raid/lvm support which seems
rather broken at the moment.  To make this happen I need to be able to
build debian packages directly out of git as the test machines don't
have a dev environment, and I don't want to mess with my workstations
boot process.

Robert, Can you please add the debian packaging specific stuff to the
git repo.

Thanks,
-- 
Daniel Reurich

Centurion Computer Technology (2005) Limited.
Ph: 021 797 722



