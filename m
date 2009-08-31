Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mi33k-0004At-F0
	for mharc-grub-devel@gnu.org; Mon, 31 Aug 2009 05:20:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mi33g-0004AT-BF
	for grub-devel@gnu.org; Mon, 31 Aug 2009 05:20:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mi33a-0004AH-MQ
	for grub-devel@gnu.org; Mon, 31 Aug 2009 05:20:14 -0400
Received: from [199.232.76.173] (port=52489 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mi33a-0004AE-Ej
	for grub-devel@gnu.org; Mon, 31 Aug 2009 05:20:10 -0400
Received: from mx20.gnu.org ([199.232.41.8]:7587)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1Mi33a-00052t-3r
	for grub-devel@gnu.org; Mon, 31 Aug 2009 05:20:10 -0400
Received: from lo.gmane.org ([80.91.229.12])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1Mi33W-0003Qq-06
	for grub-devel@gnu.org; Mon, 31 Aug 2009 05:20:06 -0400
Received: from list by lo.gmane.org with local (Exim 4.50) id 1Mi33S-0002n6-QV
	for grub-devel@gnu.org; Mon, 31 Aug 2009 11:20:02 +0200
Received: from e180007180.adsl.alicedsl.de ([85.180.7.180])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 31 Aug 2009 11:20:02 +0200
Received: from jochen3941 by e180007180.adsl.alicedsl.de with local (Gmexim
	0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 31 Aug 2009 11:20:02 +0200
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Jochen <jochen3941@gmail.com>
Date: Mon, 31 Aug 2009 11:15:03 +0200
Message-ID: <h7g4am$6q8$1@ger.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: e180007180.adsl.alicedsl.de
User-Agent: Unison/1.8.1
Sender: news <news@ger.gmane.org>
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: 64bit division/remainder in fsys_*.c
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
X-List-Received-Date: Mon, 31 Aug 2009 09:20:17 -0000

Hi,

I'm trying to port Edward Shishkin's btrfs patch to Gentoo. However, 
when trying to compile, I get the following errors:

undefined reference to "__udivdi3"
undefined reference to "__udivdi3"

This is because the code is doing 64bit divisions. What can I use to do 
those in grub?

Regards,
Jochen




