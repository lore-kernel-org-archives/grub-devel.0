Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LwVgb-0006oc-3N
	for mharc-grub-devel@gnu.org; Wed, 22 Apr 2009 02:11:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LwVgY-0006o7-EA
	for grub-devel@gnu.org; Wed, 22 Apr 2009 02:11:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LwVgT-0006nf-Nq
	for grub-devel@gnu.org; Wed, 22 Apr 2009 02:11:53 -0400
Received: from [199.232.76.173] (port=47274 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LwVgT-0006nc-IA
	for grub-devel@gnu.org; Wed, 22 Apr 2009 02:11:49 -0400
Received: from drak.ucw.cz ([212.71.128.78]:47503)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ebik@drak.ucw.cz>) id 1LwVgT-0007cs-1N
	for grub-devel@gnu.org; Wed, 22 Apr 2009 02:11:49 -0400
Received: from Logran.cub (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id C32665F
	for <grub-devel@gnu.org>; Wed, 22 Apr 2009 08:11:46 +0200 (CEST)
Date: Wed, 22 Apr 2009 08:11:44 +0200
From: ebik <ebik@drak.ucw.cz>
To: grub-devel@gnu.org
Message-ID: <20090422081144.17fdb638@Logran.cub>
In-Reply-To: <49ECF00D.4040000@asklandd.dk>
References: <49ECF00D.4040000@asklandd.dk>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.12.11; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Trouble booting CF card in PCMCIA port from GRUB2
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
X-List-Received-Date: Wed, 22 Apr 2009 06:11:54 -0000

On Mon, 20 Apr 2009 23:58:37 +0200
Stephan Henningsen <stephan-grub2@asklandd.dk> wrote:

>[...]
> no working USB flash or PCMCIA CF boot support from BIOS,
>[...]
> The PCMCIA slot or the card in it isn't shown!

This coincides, the PCMCIA slot can be shown only if BIOS has support
for it, because AFAIK grub2 does not (yet?) include PCMCIA drivers.

Maybe using linux+kexec as bootloader may help you.

--=20
                                 Tom=C3=A1=C5=A1 'eb=C3=ADk' Ebenlendr
                                 http://get.to/ebik
                                 PF 2009.30503599061



