Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHZf9-0004AB-33
	for mharc-grub-devel@gnu.org; Fri, 19 Jun 2009 04:41:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHZf7-00047W-0e
	for grub-devel@gnu.org; Fri, 19 Jun 2009 04:41:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHZf2-00045d-AG
	for grub-devel@gnu.org; Fri, 19 Jun 2009 04:41:28 -0400
Received: from [199.232.76.173] (port=45844 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHZf2-00045X-2w
	for grub-devel@gnu.org; Fri, 19 Jun 2009 04:41:24 -0400
Received: from smtp2e.orange.fr ([80.12.242.113]:22593)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hoan@wanadoo.fr>) id 1MHZf1-0004Ur-Nb
	for grub-devel@gnu.org; Fri, 19 Jun 2009 04:41:23 -0400
Received: from me-wanadoo.net (localhost [127.0.0.1])
	by mwinf2e16.orange.fr (SMTP Server) with ESMTP id E21078000070
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 10:41:21 +0200 (CEST)
Received: from [192.168.1.121]
	(ASte-Genev-Bois-153-1-10-5.w83-112.abo.wanadoo.fr [83.112.72.5])
	by mwinf2e16.orange.fr (SMTP Server) with ESMTP id A30EE8000045
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 10:41:21 +0200 (CEST)
X-ME-UUID: 20090619084121667.A30EE8000045@mwinf2e16.orange.fr
From: wangji <hoan@wanadoo.fr>
To: grub-devel@gnu.org
Content-Type: text/plain
Date: Fri, 19 Jun 2009 10:41:20 +0200
Message-Id: <1245400880.2496.6.camel@wangji-YellowFlagPc>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re:grub2 debugging with gdb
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
X-List-Received-Date: Fri, 19 Jun 2009 08:41:29 -0000

I have put the L Kundrak 's patches for grub2-gdb adjusted to svn
revision -due to genmk.rb changes. It works well with qemu -s , for
stepping into modules ...hello !
 http://wjhowto.googlepages.com/grub2-r2300-2340-elfgdb.patch

older svn are there too 
http://wjhowto.googlepages.com/grub2-r1742-2050-elfgdb.patch
http://wjhowto.googlepages.com/grub2-r2236-2250-elfgdb.patch
http://wjhowto.googlepages.com/grub2-r2260-2281-elfgdb.patch





