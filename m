Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Cgovj-0007l1-J5
	for mharc-grub-devel@gnu.org; Tue, 21 Dec 2004 13:40:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Cgovf-0007kc-Un
	for grub-devel@gnu.org; Tue, 21 Dec 2004 13:40:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Cgove-0007kK-Pb
	for grub-devel@gnu.org; Tue, 21 Dec 2004 13:40:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Cgove-0007kA-IX
	for grub-devel@gnu.org; Tue, 21 Dec 2004 13:40:14 -0500
Received: from [195.113.5.3] (helo=ebed.etf.cuni.cz)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1Cgol0-0003Yu-9n
	for grub-devel@gnu.org; Tue, 21 Dec 2004 13:29:15 -0500
Received: from localhost (localhost [127.0.0.1])
	by ebed.etf.cuni.cz (8.12.10/8.12.10/SuSE Linux 0.7) with ESMTP id
	iBLIY8da005455
	for <grub-devel@gnu.org>; Tue, 21 Dec 2004 19:34:12 +0100
Received: from ebed.etf.cuni.cz (localhost [127.0.0.1])
	by localhost (AvMailGate-2.0.1.10) id 28052-0950C51E;
	Tue, 21 Dec 2004 19:33:04 +0100
Received: (from tomasek@localhost)
	by ebed.etf.cuni.cz (8.12.10/8.12.10/Submit) id iBLIUQMT009973
	for grub-devel@gnu.org; Tue, 21 Dec 2004 19:30:26 +0100
Date: Tue, 21 Dec 2004 19:30:26 +0100
From: Petr Tomasek <tomasek@etf.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20041221183026.GA24393@ebed.etf.cuni.cz>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.4.1i
X-Homepage: http://www.etf.cuni.cz/~tomasek/
X-Echelon: bomb Arafat Intifada bus kach drugs mafia boss heroin spy Semtex
	Saddam Al-Qaida Usama bin Ladin Bush Sharon
X-AntiVirus: checked by AntiVir MailGate (version: 2.0.1.10; AVE: 6.29.0.5;
	VDF: 6.29.0.27; host: ebed)
Subject: Grub and IR remote control?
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
X-List-Received-Date: Tue, 21 Dec 2004 18:40:16 -0000


Hello!

I've build microchip based IR remote control receiver,
that can wake my PC (it's connected via the RS232
and it utilizes the RIng line that can be used with
WOR capables motherboards).

Now the receiver knows by wich IR code was the PC
waked (it can be programmed to which codes to listen
or not to), so I thought it would be nice, if
grub could grab this code from the receiver
(it's just simple sending a command to the RS232
and reading the response) and choose what to start
accordingly.

Now my question: could someone point me, where could
start trying hacking? Should I use grub2, or grub1?
Is there some framework already, that I could reuse?

Thank's a lot!

Petr Tomasek

P.S. I haven't published the schematics and firmware
for the receiver yet, but I hope to do that in the
future.

-- 
Petr Tomasek, http://www.etf.cuni.cz/~tomasek/




