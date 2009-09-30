Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Msnk6-0001cC-Lz
	for mharc-grub-devel@gnu.org; Tue, 29 Sep 2009 21:12:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Msnk3-0001YW-B7
	for grub-devel@gnu.org; Tue, 29 Sep 2009 21:12:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Msnk1-0001WL-Cu
	for grub-devel@gnu.org; Tue, 29 Sep 2009 21:12:26 -0400
Received: from [199.232.76.173] (port=33739 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Msnk1-0001W4-64
	for grub-devel@gnu.org; Tue, 29 Sep 2009 21:12:25 -0400
Received: from eta-ori.net ([91.121.142.51]:53562 helo=orion.eta-ori.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <impulze@impulze.org>) id 1Msnk0-0001PT-Uf
	for grub-devel@gnu.org; Tue, 29 Sep 2009 21:12:25 -0400
Received: from [10.0.0.151] (p4FEDECC6.dip.t-dialin.net [79.237.236.198])
	by orion.eta-ori.net (Postfix) with ESMTPSA id 130F1606295
	for <grub-devel@gnu.org>; Wed, 30 Sep 2009 03:12:22 +0200 (CEST)
Message-ID: <4AC2B06F.5020302@impulze.org>
Date: Wed, 30 Sep 2009 03:12:15 +0200
From: Daniel Mierswa <impulze@impulze.org>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.4pre) Gecko/20090930 Thunderbird/3.0pre
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Faulty BIOS or GRUB issue (USB Stick won't boot)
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
X-List-Received-Date: Wed, 30 Sep 2009 01:12:28 -0000

Hey list,
in January this year I got my hands dirty with a laptop and tried 
booting it via USB stick. The thing is that, when installed to the MBR 
of the stick, the BIOS just won't detect it and print "Operating system 
not found" and skips to reading the MBR from HDD. If I install it into 
the active boot partition of the stick, it will show me the "GRUB " 
notification_string (boot/i386/pc/boot.S). I'm currently booting this 
stick via syslinux which then loads a GRUB image I created with 
lnxboot.img. However I find this very impractical, as I need to find the 
UUID of the stick (which GRUB then sees as fd0) and load a configuration 
which itself loads the real GRUB configuration. I received quite a few 
help during that time of year by Robert and daChaac via IRC, and I also 
posted this on help-grub@ but got no answer there. I bring this up 
again, because someone else faced the same issue with another USB stick 
(until that point I seemed to be the only one facing it). I "debug"ed as 
good as I could by putting the output of the notification string in the 
boot.S file to several places and reboot. It comes to the point where it 
executes `jmp *(kernel_address)`.
If anyone has any idea how to go on with this issue, I'd welcome it.
Thanks in advance.

-- 
Mierswa, Daniel

If you still don't like it, that's ok: that's why I'm boss. I simply 
know better than you do.
                --- Linus Torvalds, comp.os.linux.advocacy, 1996/07/22


