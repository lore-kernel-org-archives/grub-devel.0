Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I5NPH-0007yN-2Q
	for mharc-grub-devel@gnu.org; Mon, 02 Jul 2007 11:01:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I5NPE-0007yD-JW
	for grub-devel@gnu.org; Mon, 02 Jul 2007 11:01:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I5NPB-0007xh-Gq
	for grub-devel@gnu.org; Mon, 02 Jul 2007 11:01:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I5NPB-0007xe-58
	for grub-devel@gnu.org; Mon, 02 Jul 2007 11:01:33 -0400
Received: from mtaout02-winn.ispmail.ntl.com ([81.103.221.48])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <steve.platt@ntlworld.com>) id 1I5NP8-0002qi-VZ
	for grub-devel@gnu.org; Mon, 02 Jul 2007 11:01:32 -0400
Received: from aamtaout03-winn.ispmail.ntl.com ([81.103.221.35])
	by mtaout02-winn.ispmail.ntl.com with ESMTP id
	<20070702150113.SBCL4.mtaout02-winn.ispmail.ntl.com@aamtaout03-winn.ispmail.ntl.com>
	for <grub-devel@gnu.org>; Mon, 2 Jul 2007 16:01:13 +0100
Received: from smtp.ntlworld.com ([81.103.221.25])
	by aamtaout03-winn.ispmail.ntl.com with SMTP id
	<20070702150113.FEAX26699.aamtaout03-winn.ispmail.ntl.com@smtp.ntlworld.com>
	for <grub-devel@gnu.org>; Mon, 2 Jul 2007 16:01:13 +0100
X-Mailer: Openwave WebEngine, version 2.8.19 (webedge20-101-1110-20050615)
X-Originating-IP: [193.60.86.19]
From: <steve.platt@ntlworld.com>
To: <grub-devel@gnu.org>
Date: Mon, 2 Jul 2007 15:01:13 +0000
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Message-Id: <20070702150113.FEAX26699.aamtaout03-winn.ispmail.ntl.com@smtp.ntlworld.com>
X-detected-kernel: Solaris 10 (beta)
Subject: How to set "prefix" in grub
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
X-List-Received-Date: Mon, 02 Jul 2007 15:01:37 -0000

Please excuse me if this query is off-topic.

I decided to try Grub2 under the mistaken impression that Grub "legacy" was a thing of the past and to be avoided ... anyway, I hope my feedback will be of some use.

I had a problem with it that seems so basic that I must have made an obvious mistake, or it might just be that I mis-read the Fine Manual ;-)

I have a PC with two hard drives. It has windows 2000 on hd0 and linux  on hd1 (root on partition 1, no separate /boot).

I ran "grub-install --debug /dev/hda" and upon reboot I get "welcome to GRUB" and "rescue mode". It seems to me that GRUB cannot load the normal.mod module nor find the grub.cfg file.

I type "set" and find :-

prefix=(hd0,1)/boot/grub
root=hd0,1

Should not these say hd1 and not hd0?

If I then manually set them to hd1,1 I can then "insmod normal" and then enter "normal" and my menu appears and I can boot linux.

Reading the source (a dangerous thing) I see that grub seems to start by prepending the BIOS "boot" device name to the prefix string, which was previously just "/boot/grub".

Surely it should prepend the setting of the "root" device?

I have tried running grub-setup by hand, specifying the root-device as (hd1,1) but this didn't make any difference: indeed, output from the verbose option suggests it guessed "hdb1" was my root device anyway.

Thanks,
Steve Platt

-----------------------------------------
Email sent from www.virginmedia.com/email
Virus-checked using McAfee(R) Software and scanned for spam



