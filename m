Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kmy8Y-0005uz-5Q
	for mharc-grub-devel@gnu.org; Mon, 06 Oct 2008 18:01:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kmy8W-0005ut-3L
	for grub-devel@gnu.org; Mon, 06 Oct 2008 18:01:04 -0400
Received: from [199.232.76.173] (port=43499 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kmy8U-0005ui-KU
	for grub-devel@gnu.org; Mon, 06 Oct 2008 18:01:02 -0400
Received: from smtp.aircanopy.net ([66.160.208.25]:60870)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <unununium@aircanopy.net>) id 1Kmy8U-0006S8-7X
	for grub-devel@gnu.org; Mon, 06 Oct 2008 18:01:02 -0400
X-ASG-Debug-ID: 1223330459-649000e50000-Td4drV
X-Barracuda-URL: http://66.160.208.25:8000/cgi-bin/mark.cgi
Received: from aczmr1.aircanopy.net (aczmr1.aircanopy.net [66.160.208.172])
	by smtp.aircanopy.net (Spam Firewall) with ESMTP id 55154717B72
	for <grub-devel@gnu.org>; Mon,  6 Oct 2008 17:00:59 -0500 (CDT)
Received: from aczmr1.aircanopy.net (aczmr1.aircanopy.net [66.160.208.172]) by
	smtp.aircanopy.net with ESMTP id 2dR6OwEGFogn17i6 for
	<grub-devel@gnu.org>; Mon, 06 Oct 2008 17:00:59 -0500 (CDT)
Received: from localhost (localhost [127.0.0.1])
	by aczmr1.aircanopy.net (Postfix) with ESMTP id 32A0A1DA5B
	for <grub-devel@gnu.org>; Mon,  6 Oct 2008 17:00:59 -0500 (CDT)
X-Virus-Scanned: amavisd-new at 
X-Spam-Score: -1.57
Received: from aczmr1.aircanopy.net ([127.0.0.1])
	by localhost (aczmr1.aircanopy.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id rBOBGJeranyi for <grub-devel@gnu.org>;
	Mon,  6 Oct 2008 17:00:58 -0500 (CDT)
Received: from aczmb1.aircanopy.net (aczmb1.aircanopy.net [66.160.208.170])
	by aczmr1.aircanopy.net (Postfix) with ESMTP id DD0BE1D24F
	for <grub-devel@gnu.org>; Mon,  6 Oct 2008 17:00:58 -0500 (CDT)
Date: Mon, 6 Oct 2008 17:00:58 -0500 (CDT)
From: Andy Goth <unununium@aircanopy.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <1920677820.63551223330458704.JavaMail.root@aczmb1>
In-Reply-To: <87y711o7z5.fsf@jidanni.org>
X-ASG-Orig-Subj: Re: too many commands, "help" output rolls of screen
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Originating-IP: [68.208.133.49]
X-Mailer: Zimbra 5.0.8_GA_2462.SLES10_64 (zclient/5.0.8_GA_2462.SLES10_64)
X-Barracuda-Connect: aczmr1.aircanopy.net[66.160.208.172]
X-Barracuda-Start-Time: 1223330459
X-Barracuda-Virus-Scanned: by Aircanopy Spam Firewall at aircanopy.net
X-Barracuda-Spam-Score: 0.00
X-Barracuda-Spam-Status: No, SCORE=0.00 using global scores of TAG_LEVEL=1000.0
	QUARANTINE_LEVEL=1000.0 KILL_LEVEL=9.0 tests=
X-Barracuda-Spam-Report: Code version 3.2, rules version 3.2.1.7420
	Rule breakdown below
	pts rule name              description
	---- ----------------------
	--------------------------------------------------
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: too many commands, "help" output rolls of screen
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
X-List-Received-Date: Mon, 06 Oct 2008 22:01:04 -0000

jidanni@jidanni.org wrote:
> The top two lines of
> grub> help
> output will roll off the standard sized console. Please remove some
> commands so there aren't so many that they roll off the screen.

You should be able to remove testing commands (like "hello" and "play") from the build.  At the moment I don't have the ability to research how.

I recently found a related problem that I'll post more information on after doing some research.  It's the opposite issue: scrolling doesn't always happen when I want it to.
 
> P.S., What if I forget my password and I cannot login to my machine?

Presuming Linux, you can add "init=/bin/sh" to the kernel command line.  This will give you a shell without asking for a password.  From this shell you can edit your password file.

I sometimes use this trick to give myself an account. :^)  Seriously, if you don't password-protect your GRUB or LILO prompt (or anything else that edits the kernel command line), your system is open to anyone who has access to the keyboard.  Then again, unless you take extraordinary measures, your system is open to anyone with a screwdriver and physical access to the machine.

Warning 1: If support for your keyboard isn't compiled into the kernel, you won't be able to type, since the init scripts (which would load modules and do other configuration) will be bypassed.  I suggest using a PS/2 keyboard in this case.

Warning 2: You won't have job control, so Ctrl-C and so on won't work.  Issue a command that takes a long time to complete, and you will have to wait.  Issue a command that never completes, and you will have to reboot.  I suggest running screen so as to give yourself a workaround.

Warning 3: The root filesystem might be mounted read-only.  Test this by using touch to create a file, then use ls to see if the file was created.  If not, type "mount" to get a listing of filesystems, then remount / with the device name taken from mount's output and the -oremount,rw option.  Or add "rw" to the kernel command line, removing "ro" if it is present.

Warning 4: Initrd scripts might change everything.

> Could you supply ed(1) in the commands perhaps?

I could be wrong, but I don't think grub was, is, or ever will be meant to modify filesystems.  Oh wait, I think it can be configured to remember the selected menu item as a new default, but I don't know how that's implemented.

-- 
Andy Goth | http://andy.junkdrome.org/
unununium@{aircanopy.net,openverse.com}


