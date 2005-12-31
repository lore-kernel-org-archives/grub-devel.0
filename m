Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Esot1-0003y7-QP
	for mharc-grub-devel@gnu.org; Sat, 31 Dec 2005 17:07:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Esot0-0003xC-3W
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:07:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Esosz-0003x0-LE
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:07:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Esosz-0003wx-Gj
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:07:37 -0500
Received: from [209.86.89.61] (helo=smtpauth01.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Esotk-0003Rk-Vc
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:08:25 -0500
Received: from [63.246.184.80] (helo=[192.168.0.100])
	by smtpauth01.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EsorU-0004Qi-DA
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:06:04 -0500
Mime-Version: 1.0 (Apple Message framework v623)
Content-Transfer-Encoding: 7bit
Message-Id: <b9996b6461298d013b17b2707199a571@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 31 Dec 2005 16:05:56 -0600
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7911fa9804d43c1c2ae308f01b97b53c4e350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: geninit.sh uniq problem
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
X-List-Received-Date: Sat, 31 Dec 2005 22:07:38 -0000

uniq -W, found in geninit.sh, is not a valid switch for uniq version 
5.2.1, which is the version in SUSE Linux Enterprise Server 9.

-Hollis



