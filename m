Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CofOM-0005f5-RY
	for mharc-grub-devel@gnu.org; Wed, 12 Jan 2005 05:06:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CofOH-0005ev-QD
	for grub-devel@gnu.org; Wed, 12 Jan 2005 05:06:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CofJi-0005Kh-7J
	for grub-devel@gnu.org; Wed, 12 Jan 2005 05:02:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CofJg-0005In-3l
	for grub-devel@gnu.org; Wed, 12 Jan 2005 05:01:28 -0500
Received: from [193.65.45.232] (helo=youzen.ext.b2.fi)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Cof3C-00006Q-Ev
	for grub-devel@gnu.org; Wed, 12 Jan 2005 04:44:26 -0500
Received: from cmouse (helo=localhost)
	by youzen.ext.b2.fi with local-esmtp (Exim 3.35 #1 (Debian))
	id 1Cof3A-0002Pv-00
	for <grub-devel@gnu.org>; Wed, 12 Jan 2005 11:44:24 +0200
Date: Wed, 12 Jan 2005 11:44:24 +0200 (EET)
From: Aki Tossavainen <cmouse@desteem.org>
X-X-Sender: cmouse@youzen.ext.b2.fi
To: grub-devel@gnu.org
Message-ID: <Pine.LNX.4.58.0501121144040.9263@youzen.ext.b2.fi>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Sender: Aki Tossavainen <cmouse@youzen.ext.b2.fi>
Subject: Feature suggestion to grub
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
X-List-Received-Date: Wed, 12 Jan 2005 10:06:16 -0000

This is something I've been wondering a while, but would it be possible to
build a "failsafe" system for grub which would work as follows:

When grub loads an image and starts it, it'll write into a well-known
location value (say: 0), which means that the boot has not succeeded. Then
the booted system could write using a tool into the same location a value
(say: 1), which means that the boot succeeded. If the computer is booted
before the value has been changed, grub would choose next option or
failsafe
option to boot.

Does this sound like something that could be made?

---------------
Aki Tossavainen
cmouse@desteem.org


