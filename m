Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JtUE9-00043y-2B
	for mharc-grub-devel@gnu.org; Tue, 06 May 2008 16:57:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JtUE7-00043P-6G
	for grub-devel@gnu.org; Tue, 06 May 2008 16:57:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JtUE5-00042z-No
	for grub-devel@gnu.org; Tue, 06 May 2008 16:57:30 -0400
Received: from [199.232.76.173] (port=43383 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JtUE5-00042u-IZ
	for grub-devel@gnu.org; Tue, 06 May 2008 16:57:29 -0400
Received: from mx.gbnetc.it ([62.123.21.220] helo=firemaiden.gbnetc.it)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <vega+grub@gbnetc.it>) id 1JtUE5-00020Z-0L
	for grub-devel@gnu.org; Tue, 06 May 2008 16:57:29 -0400
Received: from localhost (localhost [127.0.0.1])
	by firemaiden.gbnetc.it (Postfix) with ESMTP id 14780936F26
	for <grub-devel@gnu.org>; Tue,  6 May 2008 23:07:25 +0200 (CEST)
X-Virus-Scanned: amavisd-new at gbnetc.it
Received: from firemaiden.gbnetc.it ([127.0.0.1])
	by localhost (firemaiden.gbnetc.it [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id uetpf5VHR6+U for <grub-devel@gnu.org>;
	Tue,  6 May 2008 23:07:19 +0200 (CEST)
Received: from posta.micomnet.it (unknown [62.123.21.221])
	by firemaiden.gbnetc.it (Postfix) with ESMTP id CB8CE88CC9F
	for <grub-devel@gnu.org>; Tue,  6 May 2008 23:07:19 +0200 (CEST)
MIME-Version: 1.0
Date: Tue, 06 May 2008 23:00:24 +0200
From: Marco "Vega" Trucillo <vega+grub@gbnetc.it>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <85435b1d711ef483c0288b254c266918@62.123.21.220>
References: <bebc4b35e0b8a60a4675e1cb936e55ec@62.123.21.220>
	<1209855594.24895.5.camel@dv> <20080506150553.GD23773@thorin>
	<85435b1d711ef483c0288b254c266918@62.123.21.220>
Message-ID: <5b3bc376dffa6f027b8537baf9bdade3@62.123.21.220>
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
X-List-Received-Date: Tue, 06 May 2008 20:57:31 -0000

On Tue, 06 May 2008 21:57:37 +0200, Marco "Vega" Trucillo
<vega+grub@gbnetc.it> wrote:
> On Tue, 6 May 2008 17:05:53 +0200, Robert Millan <rmh@aybabtu.com> wrot=
e:
>=20
>> Marco Gerards sent a patch to add PCI support to ata.c, but it had som=
e
> bugs that nobody has looked into yet.=20
>=20

I looked on Gerard's code and seems that if there is bug is it on origina=
l
code of ata.c not in patch. However I've not tried yet Gerard's pach
beacuse I can't now, I only looked his code and
compared with my. My code is still very disorganised
(http://62.123.21.220/ata.c). I think that
tomorrow I'll try to modify Gerard's code that is written well.



