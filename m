Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Km9QZ-0003mV-Pz
	for mharc-grub-devel@gnu.org; Sat, 04 Oct 2008 11:52:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Km9QY-0003lL-12
	for grub-devel@gnu.org; Sat, 04 Oct 2008 11:52:18 -0400
Received: from [199.232.76.173] (port=35515 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Km9QX-0003kw-1m
	for grub-devel@gnu.org; Sat, 04 Oct 2008 11:52:17 -0400
Received: from smtp.aircanopy.net ([66.160.208.25]:45849)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <unununium@aircanopy.net>) id 1Km9QW-00039F-9h
	for grub-devel@gnu.org; Sat, 04 Oct 2008 11:52:16 -0400
X-ASG-Debug-ID: 1223135533-7fdd00350000-Td4drV
X-Barracuda-URL: http://66.160.208.25:8000/cgi-bin/mark.cgi
Received: from aczmr1.aircanopy.net (aczmr1.aircanopy.net [66.160.208.172])
	by smtp.aircanopy.net (Spam Firewall) with ESMTP id 0A06D802E21
	for <grub-devel@gnu.org>; Sat,  4 Oct 2008 10:52:13 -0500 (CDT)
Received: from aczmr1.aircanopy.net (aczmr1.aircanopy.net [66.160.208.172]) by
	smtp.aircanopy.net with ESMTP id ubH7hCTk8sGaOGaT for
	<grub-devel@gnu.org>; Sat, 04 Oct 2008 10:52:13 -0500 (CDT)
Received: from localhost (localhost [127.0.0.1])
	by aczmr1.aircanopy.net (Postfix) with ESMTP id EE0BB1D9F7
	for <grub-devel@gnu.org>; Sat,  4 Oct 2008 10:52:13 -0500 (CDT)
X-Virus-Scanned: amavisd-new at 
X-Spam-Score: -2.914
Received: from aczmr1.aircanopy.net ([127.0.0.1])
	by localhost (aczmr1.aircanopy.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id ZeomcMGYO7lf for <grub-devel@gnu.org>;
	Sat,  4 Oct 2008 10:52:13 -0500 (CDT)
Received: from aczmb1.aircanopy.net (aczmb1.aircanopy.net [66.160.208.170])
	by aczmr1.aircanopy.net (Postfix) with ESMTP id 668351D9CF
	for <grub-devel@gnu.org>; Sat,  4 Oct 2008 10:52:13 -0500 (CDT)
Date: Sat, 4 Oct 2008 10:52:13 -0500 (CDT)
From: Andy Goth <unununium@aircanopy.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <1191751462.32701223135533223.JavaMail.root@aczmb1>
In-Reply-To: <a03a0f1a0810040752k5f779bferb95015a2f6e4c4b3@mail.gmail.com>
X-ASG-Orig-Subj: Re: grub2 /boot on lvm on ubuntu - incorrect magic number
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Originating-IP: [66.160.219.98]
X-Mailer: Zimbra 5.0.8_GA_2462.SLES10_64 (ZimbraWebClient - FF2.0
	(Linux)/5.0.8_GA_2462.SLES10_64)
X-Barracuda-Connect: aczmr1.aircanopy.net[66.160.208.172]
X-Barracuda-Start-Time: 1223135534
X-Barracuda-Virus-Scanned: by Aircanopy Spam Firewall at aircanopy.net
X-Barracuda-Spam-Score: 0.00
X-Barracuda-Spam-Status: No, SCORE=0.00 using global scores of TAG_LEVEL=1000.0
	QUARANTINE_LEVEL=1000.0 KILL_LEVEL=9.0 tests=
X-Barracuda-Spam-Report: Code version 3.2, rules version 3.2.1.7224
	Rule breakdown below
	pts rule name              description
	---- ----------------------
	--------------------------------------------------
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: grub2 /boot on lvm on ubuntu - incorrect magic number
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
X-List-Received-Date: Sat, 04 Oct 2008 15:52:18 -0000

"Cameron Braid" <cameron@braid.com.au> wrote:
> I found that grub-install exists after the "grub-probe" command is
> unable to resolve a filesystem for this device. So, I ran the same
> probe command with the verbosity increased. see attached
> grub-probe.txt

The attachment seems to be missing.

-- 
Andy Goth | http://andy.junkdrome.org/
unununium@{aircanopy.net,openverse.com}


