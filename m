Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PlZhC-0000Y8-IN
	for mharc-grub-devel@gnu.org; Fri, 04 Feb 2011 23:24:26 -0500
Received: from [140.186.70.92] (port=36235 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PlZhA-0000Xp-Gk
	for grub-devel@gnu.org; Fri, 04 Feb 2011 23:24:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cheng75@purdue.edu>) id 1PlZh8-0003Gf-I7
	for grub-devel@gnu.org; Fri, 04 Feb 2011 23:24:24 -0500
Received: from mailhub129.itcs.purdue.edu ([128.210.5.129]:49873)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cheng75@purdue.edu>) id 1PlZh8-0003GV-Co
	for grub-devel@gnu.org; Fri, 04 Feb 2011 23:24:22 -0500
Received: from mailhub039.itcs.purdue.edu (mailhub039.itcs.purdue.edu
	[128.210.5.39])
	by mailhub129.itcs.purdue.edu (8.14.4/8.14.4/mta-nopmx.smtp.purdue.edu)
	with ESMTP id p154OLTY013525
	for <grub-devel@gnu.org>; Fri, 4 Feb 2011 23:24:21 -0500
Date: Fri, 4 Feb 2011 23:24:21 -0500 (EST)
From: Cheng Cheng <chengcheng@purdue.edu>
To: grub-devel@gnu.org
Message-ID: <1603765598.96869.1296879861400.JavaMail.root@mailhub039.itcs.purdue.edu>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Originating-IP: [128.210.5.223]
X-Mailer: Zimbra 6.0.10_GA_2692 (ZimbraWebClient - SAF3 (Linux)/6.0.10_GA_2692)
X-PMX-Version: 5.5.9.388399
X-PerlMx-Virus-Scanned: Yes
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 128.210.5.129
Subject: PXE failure, alway enter rescue mode
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 05 Feb 2011 04:24:25 -0000

Hi all, 

I want to use PXE to boot GRUB. And I already have grub1.99rc1 on my computer.

The command I used to produce the pxe image is:
    grub-mkimage --fromat=i386-pc-pxe --prefix='(pxe)/boot/grub' --output=pxe.boot pxe pxecmd

But every time, I can only enter rescue mode. The error shows "file not found"

I think this is because the prefix has some problem, and grub cannot resolve the path on tftp.

Can anyone tell me how to correctly set the prefix? I would really appreciate it.

Cheng

