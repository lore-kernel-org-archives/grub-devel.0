Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JtTsp-0003N7-KZ
	for mharc-grub-devel@gnu.org; Tue, 06 May 2008 16:35:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JtTsn-0003MS-Tg
	for grub-devel@gnu.org; Tue, 06 May 2008 16:35:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JtTsm-0003Lr-Nu
	for grub-devel@gnu.org; Tue, 06 May 2008 16:35:29 -0400
Received: from [199.232.76.173] (port=37924 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JtTsm-0003Lo-Lf
	for grub-devel@gnu.org; Tue, 06 May 2008 16:35:28 -0400
Received: from mx.gbnetc.it ([62.123.21.220] helo=firemaiden.gbnetc.it)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <vega+grub@gbnetc.it>) id 1JtTsl-00052Y-Qh
	for grub-devel@gnu.org; Tue, 06 May 2008 16:35:28 -0400
Received: from localhost (localhost [127.0.0.1])
	by firemaiden.gbnetc.it (Postfix) with ESMTP id 0526A937EAA
	for <grub-devel@gnu.org>; Tue,  6 May 2008 22:45:24 +0200 (CEST)
X-Virus-Scanned: amavisd-new at gbnetc.it
Received: from firemaiden.gbnetc.it ([127.0.0.1])
	by localhost (firemaiden.gbnetc.it [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id XMMgPdxHAzT6 for <grub-devel@gnu.org>;
	Tue,  6 May 2008 22:45:13 +0200 (CEST)
Received: from posta.micomnet.it (unknown [62.123.21.221])
	by firemaiden.gbnetc.it (Postfix) with ESMTP id 68DB293575F
	for <grub-devel@gnu.org>; Tue,  6 May 2008 22:45:13 +0200 (CEST)
MIME-Version: 1.0
Date: Tue, 06 May 2008 22:38:17 +0200
From: Marco "Vega" Trucillo <vega+grub@gbnetc.it>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <85435b1d711ef483c0288b254c266918@62.123.21.220>
References: <bebc4b35e0b8a60a4675e1cb936e55ec@62.123.21.220>
	<1209855594.24895.5.camel@dv> <20080506150553.GD23773@thorin>
	<85435b1d711ef483c0288b254c266918@62.123.21.220>
Message-ID: <4501e5bdd201ee3e71b6dae616b684d3@62.123.21.220>
X-Sender: vega+grub@gbnetc.it
User-Agent: RoundCube Webmail/0.1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: PCI+ATA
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
X-List-Received-Date: Tue, 06 May 2008 20:35:30 -0000

I've realised a similar patch there are some difference:

Marco Gerards  check if this class and subclass ID matches that of a PCI
IDE Controller.
I instead check only class so I recognize even my sata disk that have the
same class of PCI IDE  Controller but different subclass (for example 0x0=
4
and 0x00).
Marco Gerards  try to indentify devices only on address of 0x10 and 0x14
registers (BAR0 and BAR1)... I scan even 0x18 and 0x1c registers (BAR2 an=
d
BAR3).=20

The remaining code is very similar.
I read that someone had problems of hangs:  neither I nor Gerars changed
the access code to the device but only recognition. For now about my two
hardware I did not have hangs (on both I have 3 drive, two in fake-raid a=
nd
one single, and I recognize and access all of three).

forgive me again for my bad english.



