Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JtTFQ-0002x6-Ju
	for mharc-grub-devel@gnu.org; Tue, 06 May 2008 15:54:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JtTFO-0002wa-R7
	for grub-devel@gnu.org; Tue, 06 May 2008 15:54:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JtTFM-0002vt-WB
	for grub-devel@gnu.org; Tue, 06 May 2008 15:54:46 -0400
Received: from [199.232.76.173] (port=47573 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JtTFM-0002vm-Q1
	for grub-devel@gnu.org; Tue, 06 May 2008 15:54:44 -0400
Received: from mx.gbnetc.it ([62.123.21.220] helo=firemaiden.gbnetc.it)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <vega+grub@gbnetc.it>) id 1JtTFM-00042Y-EH
	for grub-devel@gnu.org; Tue, 06 May 2008 15:54:44 -0400
Received: from localhost (localhost [127.0.0.1])
	by firemaiden.gbnetc.it (Postfix) with ESMTP id 38A8D937EAA
	for <grub-devel@gnu.org>; Tue,  6 May 2008 22:04:39 +0200 (CEST)
X-Virus-Scanned: amavisd-new at gbnetc.it
Received: from firemaiden.gbnetc.it ([127.0.0.1])
	by localhost (firemaiden.gbnetc.it [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id ewznvDw2gHMa for <grub-devel@gnu.org>;
	Tue,  6 May 2008 22:04:33 +0200 (CEST)
Received: from posta.micomnet.it (unknown [62.123.21.221])
	by firemaiden.gbnetc.it (Postfix) with ESMTP id 57C4447F4B8
	for <grub-devel@gnu.org>; Tue,  6 May 2008 22:04:33 +0200 (CEST)
MIME-Version: 1.0
Date: Tue, 06 May 2008 21:57:37 +0200
From: Marco "Vega" Trucillo <vega+grub@gbnetc.it>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080506150553.GD23773@thorin>
References: <bebc4b35e0b8a60a4675e1cb936e55ec@62.123.21.220>
	<1209855594.24895.5.camel@dv> <20080506150553.GD23773@thorin>
Message-ID: <85435b1d711ef483c0288b254c266918@62.123.21.220>
X-Sender: vega+grub@gbnetc.it
User-Agent: RoundCube Webmail/0.1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: ata.c and sata disks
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
X-List-Received-Date: Tue, 06 May 2008 19:54:47 -0000

On Tue, 6 May 2008 17:05:53 +0200, Robert Millan <rmh@aybabtu.com> wrote:

> Marco Gerards sent a patch to add PCI support to ata.c, but it had some
bugs that nobody has looked into yet.=20

Just few hors ago I've made a patch that probes pci bus for ide/ada devic=
es
(I've calles the iterate function in pci.h/pci.c) and it seems work well.=
..
I will take a look to Marco Gerards's patch. :) Marco



