Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KnGYF-0002a6-Ii
	for mharc-grub-devel@gnu.org; Tue, 07 Oct 2008 13:40:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KnGYD-0002Ys-Qw
	for grub-devel@gnu.org; Tue, 07 Oct 2008 13:40:49 -0400
Received: from [199.232.76.173] (port=37290 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KnGYD-0002Y7-AZ
	for grub-devel@gnu.org; Tue, 07 Oct 2008 13:40:49 -0400
Received: from smtp.aircanopy.net ([66.160.208.25]:35487)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <unununium@aircanopy.net>) id 1KnGYC-0005b8-Sb
	for grub-devel@gnu.org; Tue, 07 Oct 2008 13:40:49 -0400
X-ASG-Debug-ID: 1223401247-13da00710000-Td4drV
X-Barracuda-URL: http://66.160.208.25:8000/cgi-bin/mark.cgi
Received: from aczmr1.aircanopy.net (aczmr1.aircanopy.net [66.160.208.172])
	by smtp.aircanopy.net (Spam Firewall) with ESMTP id 656E287B746
	for <grub-devel@gnu.org>; Tue,  7 Oct 2008 12:40:47 -0500 (CDT)
Received: from aczmr1.aircanopy.net (aczmr1.aircanopy.net [66.160.208.172]) by
	smtp.aircanopy.net with ESMTP id 0O6B8NynBJmrBvlU for
	<grub-devel@gnu.org>; Tue, 07 Oct 2008 12:40:47 -0500 (CDT)
Received: from localhost (localhost [127.0.0.1])
	by aczmr1.aircanopy.net (Postfix) with ESMTP id 550791DAAA
	for <grub-devel@gnu.org>; Tue,  7 Oct 2008 12:40:47 -0500 (CDT)
X-Virus-Scanned: amavisd-new at 
X-Spam-Score: -3.784
Received: from aczmr1.aircanopy.net ([127.0.0.1])
	by localhost (aczmr1.aircanopy.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id aYWAJo2VhD-n for <grub-devel@gnu.org>;
	Tue,  7 Oct 2008 12:40:47 -0500 (CDT)
Received: from aczmb1.aircanopy.net (aczmb1.aircanopy.net [66.160.208.170])
	by aczmr1.aircanopy.net (Postfix) with ESMTP id 117861D24F
	for <grub-devel@gnu.org>; Tue,  7 Oct 2008 12:40:47 -0500 (CDT)
Date: Tue, 7 Oct 2008 12:40:46 -0500 (CDT)
From: Andy Goth <unununium@aircanopy.net>
To: grub-devel@gnu.org
Message-ID: <1720038063.77061223401246968.JavaMail.root@aczmb1>
X-ASG-Orig-Subj: No scrolling for long input lines
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Originating-IP: [66.160.208.172]
X-Mailer: Zimbra 5.0.8_GA_2462.SLES10_64 (zclient/5.0.8_GA_2462.SLES10_64)
X-Barracuda-Connect: aczmr1.aircanopy.net[66.160.208.172]
X-Barracuda-Start-Time: 1223401247
X-Barracuda-Virus-Scanned: by Aircanopy Spam Firewall at aircanopy.net
X-Barracuda-Spam-Score: 0.00
X-Barracuda-Spam-Status: No, SCORE=0.00 using global scores of TAG_LEVEL=1000.0
	QUARANTINE_LEVEL=1000.0 KILL_LEVEL=9.0 tests=
X-Barracuda-Spam-Report: Code version 3.2, rules version 3.2.1.7492
	Rule breakdown below
	pts rule name              description
	---- ----------------------
	--------------------------------------------------
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: No scrolling for long input lines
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
X-List-Received-Date: Tue, 07 Oct 2008 17:40:50 -0000

(I said I would research this some more, but I haven't had a chance, and I won't get one for a couple days, so rather than wait, I am simply posting what I know.)

In GRUB 1.96, typing an input line longer than the screen is wide does not cause the screen to scroll.  Effectively this means once I get to the bottom of the screen, anything I type that's longer than 80 characters (less prompt) I have to type blind.  Aside from not being able to see what I type, everything behaves normally.

My GRUB configuration is plain vanilla.  GRUB's on a FAT12 floppy read in using biosdisk, there's no grub.cfg file, and I directly type in insmod, ls, linux, initrd, boot, and all that jazz.  I haven't made any modifications to the source, and I'm using the 1.96 release I found on alpha.gnu.org.  I have the biosdisk and fat modules compiled into the GRUB image.

-- 
Andy Goth | http://andy.junkdrome.org/
unununium@{aircanopy.net,openverse.com}


