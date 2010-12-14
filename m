Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PSb3A-0004HP-3w
	for mharc-grub-devel@gnu.org; Tue, 14 Dec 2010 15:00:40 -0500
Received: from [140.186.70.92] (port=46985 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PSb34-0004AE-Hm
	for grub-devel@gnu.org; Tue, 14 Dec 2010 15:00:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1PSb2i-0003VD-B9
	for grub-devel@gnu.org; Tue, 14 Dec 2010 15:00:34 -0500
Received: from lo.gmane.org ([80.91.229.12]:40020)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1PSb2i-0003UI-5d
	for grub-devel@gnu.org; Tue, 14 Dec 2010 15:00:12 -0500
Received: from list by lo.gmane.org with local (Exim 4.69)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1PSb2a-0000mu-F3
	for grub-devel@gnu.org; Tue, 14 Dec 2010 21:00:04 +0100
Received: from 188.134.70.131 ([188.134.70.131])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 14 Dec 2010 21:00:04 +0100
Received: from elephantenlein by 188.134.70.131 with local (Gmexim 0.1
	(Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 14 Dec 2010 21:00:04 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Kirill Kuprijanov <elephantenlein@gmail.com>
Date: Tue, 14 Dec 2010 22:54:57 +0300
Message-ID: <ie8i2h$rar$1@dough.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@dough.gmane.org
X-Gmane-NNTP-Posting-Host: 188.134.70.131
User-Agent: Mozilla-Thunderbird 2.0.0.24 (X11/20100328)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: LPT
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
X-List-Received-Date: Tue, 14 Dec 2010 20:00:39 -0000

Hello,

I have a motherboard with LCD indicator attached to it's LPT port. I would like to make grub show 
some early splash screen on it. All the things regarding protocol and pin assignments are ok, as I 
already have a programm to show stuff on LCD from OS (Debian). So the question is "how to make a 
grub module that is capable of setting levels on LPT pins?" and a second one is "how to make use of 
it during bootup procedure?

Thanks in advance,
Kirill


