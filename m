Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FPBcY-0002Q8-S1
	for mharc-grub-devel@gnu.org; Thu, 30 Mar 2006 23:52:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FPBcW-0002Nz-RV
	for grub-devel@gnu.org; Thu, 30 Mar 2006 23:52:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FPBcV-0002Nh-0c
	for grub-devel@gnu.org; Thu, 30 Mar 2006 23:52:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FPBcU-0002Ne-SY
	for grub-devel@gnu.org; Thu, 30 Mar 2006 23:52:22 -0500
Received: from [213.189.203.226] (helo=ns.riskinv.ru)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FPBeo-0004lz-7u
	for grub-devel@gnu.org; Thu, 30 Mar 2006 23:54:46 -0500
Received: from server007.seyko.psiline.ru (seyko.psiline.ru [213.247.237.107])
	by ns.riskinv.ru (8.13.4/8.13.4) with ESMTP id k2V4qHXi068352
	for <grub-devel@gnu.org>; Fri, 31 Mar 2006 08:52:18 +0400 (MSD)
	(envelope-from seyko@opanki.ru)
Date: Fri, 31 Mar 2006 08:52:12 +0400
From: "Sergey Ya. Korshunoff" <seyko@opanki.ru>
X-Mailer: The Bat! (v1.62r) Personal
Organization: home
X-Priority: 3 (Normal)
Message-ID: <548022359.20060331085212@opanki.ru>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: ClamAV 0.88/1364/Fri Mar 31 00:05:50 2006 on ns.riskinv.ru
X-Virus-Status: Clean
Subject: grub 1.93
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
X-List-Received-Date: Fri, 31 Mar 2006 04:52:25 -0000

Hello grub-devel,

1) current version of GRUB2 (1.93 from CVS) reports about pointer misaligment and hangs
(no any text menu posiible). Any plans to fix this? (I use x86 hardware).

   Yes, it is because of grub.cfg from 1.92 (old menu stile).
   While there is no support for this style in current GRUB2?
   Read all non empty lines after this command and execute them.
   Is is hard to implement?

2) cursor keys do not work in menu (can not move selection bar). But
keys work in edit menu mode.

     Is there plans to add ^N ^P ^A ^D (or some other like this) as navigation keys?

3) long menu lines (linux .......................... with parameters)
are truncated (but it is possible to add more chars in edit mode)

4) default 1
   This command do not select right menu item as in 1.92 (always 0)

-- 
Best regards,
 Sergey



