Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQbCY-0007AI-Jx
	for mharc-grub-devel@gnu.org; Wed, 06 Aug 2008 01:04:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQbCX-0007AD-5p
	for grub-devel@gnu.org; Wed, 06 Aug 2008 01:04:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQbCU-0007A0-1U
	for grub-devel@gnu.org; Wed, 06 Aug 2008 01:04:44 -0400
Received: from [199.232.76.173] (port=47971 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQbCT-00079x-R7
	for grub-devel@gnu.org; Wed, 06 Aug 2008 01:04:41 -0400
Received: from m13-93.163.com ([220.181.13.93]:35046)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <f22_storm@163.com>) id 1KQbCS-0002Dg-Nh
	for grub-devel@gnu.org; Wed, 06 Aug 2008 01:04:41 -0400
Received: from 221.218.31.193 ( 221.218.31.193 [221.218.31.193] ) by
	ajax-webmail-wmsvr93 (Coremail) ; Wed, 6 Aug 2008 12:19:18 +0800 (CST)
Date: Wed, 6 Aug 2008 12:19:18 +0800 (CST)
From: Albert <f22_storm@163.com>
To: grub-devel@gnu.org
Message-ID: <16894976.606971217996358418.JavaMail.coremail@bj163app93.163.com>
In-Reply-To: <4898D7E5.2B9E34.12415@m12-73.163.com>
References: <4898D7E5.2B9E34.12415@m12-73.163.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_162294_24256094.1217996358417"
X-Originating-IP: [192.168.208.60 (221.218.31.193)]
X-Priority: 3
X-Mailer: Coremail Webmail Server Version XT_Ux_snapshot build
	080718(5706.1785.1782) Copyright (c) 2002-2008 www.mailtech.cn 163com
X-CM-SenderInfo: zisss2pwruzqqrwthudrp/xtbBcgNIV0gYsqyHegAAsd
X-Coremail-Antispam: 1U50xBIdaVrnGkC62BYpTIE1TZKA3svLVAKvSnIqfZI6r4lFV
	CF04k20xvEw2I207IF0wCS07vEb7Iv0xC_Jr1lV2xY6c02F40EFcxC0VAKzVAqx4xG6I80
	ewCS07vEYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lV2xY6cIj6I8E87Iv67AKxVWUJVW8JwCS07
	vE7I0Y64k_MIAIbVCY1Ik26cxK6x8YrwCS07vEc7Ca8VAvwVCFzxkY4VCF77xAMIAIbVCY
	0x0Ix7I2Y4AK64vIr4UvcSsGvfC2KfnxnUU==
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
X-Greylist: delayed 2717 seconds by postgrey-1.27 at monty-python;
	Wed, 06 Aug 2008 01:04:36 EDT
Subject: `initrd' grub2's mods or not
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
X-List-Received-Date: Wed, 06 Aug 2008 05:04:45 -0000

------=_Part_162294_24256094.1217996358417
Content-Type: text/plain; charset=gbk
Content-Transfer-Encoding: 7bit

hi all,

    i have an idea about loading grub2' file (.mod, fonts, images) from disk: since core.img is the kernel why not make related stuffs into a 'initrd' file? the reason is, so many files will be loaded from media, we may need more time to do this from a cd/dvd.

    is there any possible?

------=_Part_162294_24256094.1217996358417
Content-Type: text/html; charset=gbk
Content-Transfer-Encoding: 7bit

hi all,<br><br>&nbsp;&nbsp;&nbsp; i have an idea about loading grub2' file (.mod, fonts, images) from disk: since core.img is the kernel why not make related stuffs into a 'initrd' file? the reason is, so many files will be loaded from media, we may need more time to do this from a cd/dvd.<br><br>&nbsp;&nbsp;&nbsp; is there any possible?<br>
------=_Part_162294_24256094.1217996358417--



