Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1BGrhb-0005KF-G9
	for mharc-grub-devel@gnu.org; Thu, 22 Apr 2004 23:50:11 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1BGrhY-0005Jo-PG
	for grub-devel@gnu.org; Thu, 22 Apr 2004 23:50:08 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1BGrh1-00053k-Uj
	for grub-devel@gnu.org; Thu, 22 Apr 2004 23:50:07 -0400
Received: from [150.164.32.252] (helo=falcao.cpdee.ufmg.br)
	by monty-python.gnu.org with smtp (Exim 4.30) id 1BGrh0-00052Z-Uo
	for grub-devel@gnu.org; Thu, 22 Apr 2004 23:49:35 -0400
Received: (qmail 16029 invoked by uid 95); 23 Apr 2004 03:42:50 -0000
Received: from nwerneck@cefala.org by falcao by uid 42 with qmail-scanner-1.21
	(clamuko: 0.65. spamassassin: 2.55.  Clear:RC:1(10.0.5.5):. 
	Processed in 0.036737 secs); 23 Apr 2004 03:42:50 -0000
Received: from speech.cefalanet.cpdee.ufmg.br (HELO
	speech.cefala.cpdee.ufmg.br) (10.0.5.5)
	by falcao.cpdee.ufmg.br with SMTP; 23 Apr 2004 03:42:50 -0000
Received: by speech.cefala.cpdee.ufmg.br (sSMTP sendmail emulation);
	Fri, 23 Apr 2004 00:42:50 -0300
From: nwerneck@cefala.org
Date: Fri, 23 Apr 2004 00:42:50 -0300
To: grub-devel@gnu.org
Message-ID: <20040423034250.GA9407@cefala.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
User-Agent: Mutt/1.5.5.1+cvs20040105i
Subject: creating a new ethernet driver
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: Nicolau Werneck <nwerneck@cefala.org>,
	The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 23 Apr 2004 03:50:09 -0000

Hello.

If I adapt a Linux driver for an ethernet card to Etherboot´s
specifications, how easy is it to make it work with GRUB?  I have 8
machines with ASUS a7n8x-e mainboards, and I´m willing to try the
challange...

-- 
Nicolau Werneck <nwerneck@cefala.org>         9F99 25AB E47E 8724 2F71
http://cefala.org/~nwerneck                   EA40 DC23 42CE 6B76 B07F
"The great tragedy of science -- the slaying of a beautiful hypothesis by an ugly fact. "
-- Thomas Huxley



