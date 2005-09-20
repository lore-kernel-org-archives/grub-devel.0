Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EHgZR-0004L5-Vl
	for mharc-grub-devel@gnu.org; Tue, 20 Sep 2005 07:45:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EHgZP-0004JV-CG
	for grub-devel@gnu.org; Tue, 20 Sep 2005 07:45:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EHgZM-0004I3-9x
	for grub-devel@gnu.org; Tue, 20 Sep 2005 07:45:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EHgUI-0002AS-BG
	for grub-devel@gnu.org; Tue, 20 Sep 2005 07:40:38 -0400
Received: from [193.144.10.29] (helo=relay1.udl.es)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EHg1n-0000Ro-Hg
	for grub-devel@gnu.org; Tue, 20 Sep 2005 07:11:11 -0400
Received: from jupiter.udl.net (jupiter.udl.net [172.16.2.2])
	by relay1.udl.es (8.13.4/8.13.4) with ESMTP id j8KBAXgh013926
	for <grub-devel@gnu.org>; Tue, 20 Sep 2005 13:10:58 +0200
Received: from epssu-30 (eupsu_30 [172.16.3.210])
	by jupiter.udl.net (8.11.7p1+Sun/8.11.6) with ESMTP id j8KAxDZ17463
	for <grub-devel@gnu.org>; Tue, 20 Sep 2005 12:59:14 +0200 (MET DST)
Date: Tue, 20 Sep 2005 12:59:12 +0200
From: "adrian15" <adrian15@raulete.net>
To: grub-devel@gnu.org
In-Reply-To: <200509192343.j8JNhKiU019608@dell01.dinaserver.com>
References: <200509192343.j8JNhKiU019608@dell01.dinaserver.com>
Message-ID: <jbm.20050920125912.c66282a4@epssu-30>
X-Mailer: JBMail 3.2
X-Virus-Scanned: ClamAV 0.86.1/1090/Mon Sep 19 23:29:31 2005 on relay1.udl.es
X-Virus-Status: Clean
Subject: Disabling pause after an error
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
X-List-Received-Date: Tue, 20 Sep 2005 11:45:56 -0000

This is a question about 0.x series, the legacy grub.

I want to make an option in Grub Super Disk called "Auto Load your Lost 
Linux" that what in fact does is:

configfile (hd0,0)/boot/grub/menu.lst
configfile (hd0,1)/boot/grub/menu.lst
configfile (hd0,0)/grub/menu.lst
configfile (hd0,1)/grub/menu.lst

and so on.

What i do not want is the user to have to press a key when menu.lst from 
hd0,0 or hd0,1 is not loaded because there's no such menu.lst

Is there any HALT_ON_ERRORS variable in grub itself or should I hack the 
source code in order to disable pauses after errors?

Thank you,

adrian15

P.D.: This option will be useful when your windows xp rewrites your MBR and 
you cannnot boot into your appreciated Linux.



