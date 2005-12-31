Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Esj5f-0001CG-Dm
	for mharc-grub-devel@gnu.org; Sat, 31 Dec 2005 10:56:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Esj5b-0001AU-1V
	for grub-devel@gnu.org; Sat, 31 Dec 2005 10:56:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Esj5Y-00019I-Lp
	for grub-devel@gnu.org; Sat, 31 Dec 2005 10:56:14 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Esj5V-000190-KH
	for grub-devel@gnu.org; Sat, 31 Dec 2005 10:56:11 -0500
Received: from [209.86.89.62] (helo=smtpauth02.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Esj6E-0007Fb-9E
	for grub-devel@gnu.org; Sat, 31 Dec 2005 10:56:54 -0500
Received: from [63.246.184.80] (helo=[192.168.0.100])
	by smtpauth02.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1Esj40-0005kh-Im
	for grub-devel@gnu.org; Sat, 31 Dec 2005 10:54:36 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <43B5E16A.8090505@nic.fi>
References: <43B5E16A.8090505@nic.fi>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Message-Id: <3911fb20a1eccbcddc30915ffc1046fd@penguinppc.org>
Content-Transfer-Encoding: quoted-printable
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 31 Dec 2005 09:54:29 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7919f5b9dd32515b6072db6b27d952ac3c350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: Update on video subsystem draft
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
X-List-Received-Date: Sat, 31 Dec 2005 15:56:17 -0000

On Dec 30, 2005, at 7:39 PM, Vesa J=E4=E4skel=E4inen wrote:

> - What would be a good way to debug code like this :)... I have VMware
> running here and could use one of it's devices to get debug messages=20=

> but
> at the moment there is no code to support this.

The best way to debug video drivers is with a serial console. You could=20=

make grub_serial_putchar() non-static, then call it directly from the=20
code you're trying to debug.

Of course it would also be cool if you could output to two consoles at=20=

once, but I'm not sure if that's currently possible or how to do that.

-Hollis=



