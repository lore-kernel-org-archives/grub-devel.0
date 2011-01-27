Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pikbt-0004c1-0G
	for mharc-grub-devel@gnu.org; Fri, 28 Jan 2011 04:27:17 -0500
Received: from [140.186.70.92] (port=60341 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pikbo-0004Zr-7I
	for grub-devel@gnu.org; Fri, 28 Jan 2011 04:27:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1Pikbm-0006JN-VP
	for grub-devel@gnu.org; Fri, 28 Jan 2011 04:27:12 -0500
Received: from lo.gmane.org ([80.91.229.12]:38671)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1Pikbm-0006Ij-Py
	for grub-devel@gnu.org; Fri, 28 Jan 2011 04:27:10 -0500
Received: from list by lo.gmane.org with local (Exim 4.69)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1Pib7W-0004FV-Si
	for grub-devel@gnu.org; Fri, 28 Jan 2011 00:19:18 +0100
Received: from adsl-69-234-176-245.dsl.irvnca.pacbell.net ([69.234.176.245])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Fri, 28 Jan 2011 00:19:18 +0100
Received: from w41ter by adsl-69-234-176-245.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Fri, 28 Jan 2011 00:19:18 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <w41ter@gmail.com>
Date: Thu, 27 Jan 2011 15:19:06 -0800
Message-ID: <ihsuhb$r0c$1@dough.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@dough.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-176-245.dsl.irvnca.pacbell.net
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:2.0b10pre) Gecko/20110121 Thunderbird/3.3a2
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 80.91.229.12
Subject: 'search' is ignoring the -n flag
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
X-List-Received-Date: Fri, 28 Jan 2011 09:27:13 -0000

Hi grub2 team.

I'm having good results with the latest from the grub2 bzr repo, except
that "search -n -l foo" always probes the floppy just before it returns
with the correct device name.

I've also tried using --no-floppy instead of -n but grub still probes the
floppy drive anyway.

Is anyone else seeing the same?


