Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FP8wr-0003QJ-Hq
	for mharc-grub-devel@gnu.org; Thu, 30 Mar 2006 21:01:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FP8wo-0003Pi-UZ
	for grub-devel@gnu.org; Thu, 30 Mar 2006 21:01:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FP8wn-0003PW-MQ
	for grub-devel@gnu.org; Thu, 30 Mar 2006 21:01:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FP8wn-0003PT-KH
	for grub-devel@gnu.org; Thu, 30 Mar 2006 21:01:09 -0500
Received: from [213.189.203.226] (helo=ns.riskinv.ru)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FP8z5-0001vm-9f
	for grub-devel@gnu.org; Thu, 30 Mar 2006 21:03:31 -0500
Received: from server007.seyko.psiline.ru (seyko.psiline.ru [213.247.237.107])
	by ns.riskinv.ru (8.13.4/8.13.4) with ESMTP id k2V214Ln061153
	for <grub-devel@gnu.org>; Fri, 31 Mar 2006 06:01:04 +0400 (MSD)
	(envelope-from seyko@opanki.ru)
Date: Fri, 31 Mar 2006 05:59:51 +0400
From: "Sergey Ya. Korshunoff" <seyko@opanki.ru>
X-Mailer: The Bat! (v1.62r) Personal
Organization: home
X-Priority: 3 (Normal)
Message-ID: <642564037.20060331055951@opanki.ru>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: ClamAV 0.88/1364/Fri Mar 31 00:05:50 2006 on ns.riskinv.ru
X-Virus-Status: Clean
Subject: grub 1.92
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
X-List-Received-Date: Fri, 31 Mar 2006 02:01:11 -0000

Hello, grub-devel.

grub 1.92 is already quite usefull.
I use it as a boot loader in my GENTOO partition.

But current version of GRUB2 (1.93 from CVS) reports about pointer misaligment and hangs
(no any text menu posiible). Any plans to fix this? (I use x86 hardware).

Suggestions about grub2 1.92

1) Make it possible to coexist with grub 0.97:
     -- /boot/grub2 intstead of /boot/grub as target for install scripts
     -- rename scripts to grub2-install etc...
     -- /usr/lib/grub2 and etc....

   Then user can select wich version of grub to install on some
   partition

2) It is nice to keep clean /boot/grub2 from modules (put them in
subdir like /boot/grub2/modules)

3) some grub-cfg.txt with sample menu for grub2-install to put into
/boot/grub2 (as it do with fs.lst and modules.lst)

Currenly user need to search sources to find default name for menu and
how is can look.

4) Minor error: when pager=1 then it works and in menu mode (when we
ask to edit some menu line or return back). And maybe pager=1 by
defaults?

-- 
Regards,
Sergey Ya. Korshunoff (Russia, Moscow)



