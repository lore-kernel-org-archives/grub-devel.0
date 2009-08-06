Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZ6Hw-0004HZ-Am
	for mharc-grub-devel@gnu.org; Thu, 06 Aug 2009 12:58:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZ6Hu-0004HU-Kc
	for grub-devel@gnu.org; Thu, 06 Aug 2009 12:57:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZ6Ho-0004C9-Vi
	for grub-devel@gnu.org; Thu, 06 Aug 2009 12:57:57 -0400
Received: from [199.232.76.173] (port=35619 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZ6Ho-0004Bq-OW
	for grub-devel@gnu.org; Thu, 06 Aug 2009 12:57:52 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:53103)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MZ6Hn-00072i-UB
	for grub-devel@gnu.org; Thu, 06 Aug 2009 12:57:52 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 7A8374C8163
	for <grub-devel@gnu.org>; Thu,  6 Aug 2009 18:57:45 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 8AD7A4C8123
	for <grub-devel@gnu.org>; Thu,  6 Aug 2009 18:57:43 +0200 (CEST)
Message-Id: <59C8A3DA-F090-403D-B9A4-882B75190439@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Thu, 6 Aug 2009 18:57:43 +0200
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: bootmgr support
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
X-List-Received-Date: Thu, 06 Aug 2009 16:57:59 -0000

Hi all,

it will be great to have bootmgr support because we can boot directly  
windows recovery environement image files (wim).

We don't need a bootblock, only a valid boot/BCD file so it's possible  
to put several WIM files in the same partition like we do with iso  
files.

Best Regards,
Yves Blusseau


