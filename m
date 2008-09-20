Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kh7qM-0002O5-5w
	for mharc-grub-devel@gnu.org; Sat, 20 Sep 2008 15:10:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kh7qJ-0002NJ-Sq
	for grub-devel@gnu.org; Sat, 20 Sep 2008 15:10:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kh7qI-0002Mp-2s
	for grub-devel@gnu.org; Sat, 20 Sep 2008 15:10:07 -0400
Received: from [199.232.76.173] (port=59313 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kh7qH-0002Mg-Tb
	for grub-devel@gnu.org; Sat, 20 Sep 2008 15:10:05 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:55704
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1Kh7qH-0006Bj-Pw
	for grub-devel@gnu.org; Sat, 20 Sep 2008 15:10:06 -0400
Received: from pinux (unknown [192.168.0.68])
	by mail.pina.cat (Postfix) with ESMTP id DABDE288FBA19
	for <grub-devel@gnu.org>; Sat, 20 Sep 2008 21:10:02 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id 9D07A8050; Sat, 20 Sep 2008 21:10:02 +0200 (CEST)
Date: Sat, 20 Sep 2008 21:10:02 +0200
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20080920191002.GA23784@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH] Correcting GRUB_CONSOLE_KEY_NPAGE/PPAGE (2)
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
X-List-Received-Date: Sat, 20 Sep 2008 19:10:08 -0000


Hello,

I'm resuming some things that I was doing in Grub2.

I need one thing: GRUB_CONSOLE_KEY_NPAGE fixed, I sent it one month ago:
http://lists.gnu.org/archive/html/grub-devel/2008-08/msg00585.html

I think that we could fix it (just patch with the attached patch from
above message, someone wants to patch it? feel free to change the
ChangeLog entry date :-) )

I will try to handle the other remaining topics that we discussed in
that emails in the future (like, if we could remove some macros from
some files, etc.)

Thank you,

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


