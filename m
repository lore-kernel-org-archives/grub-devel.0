Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOG2Y-00028H-W3
	for mharc-grub-devel@gnu.org; Wed, 30 Jul 2008 14:04:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOG2X-00027z-5P
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:04:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOG2V-00027b-Nq
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:04:44 -0400
Received: from [199.232.76.173] (port=59087 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOG2V-00027Y-Jr
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:04:43 -0400
Received: from moutng.kundenserver.de ([212.227.126.174]:57471)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KOG2V-0001LL-2a
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:04:43 -0400
Received: from [85.180.34.54] (e180034054.adsl.alicedsl.de [85.180.34.54])
	by mrelayeu.kundenserver.de (node=mrelayeu4) with ESMTP (Nemesis)
	id 0ML21M-1KOG2U0c8v-0000jQ; Wed, 30 Jul 2008 20:04:42 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1217440797.23034.7.camel@fz-deb.local>
References: <1217440797.23034.7.camel@fz-deb.local>
Content-Type: text/plain
Date: Wed, 30 Jul 2008 20:04:43 +0200
Message-Id: <1217441083.23034.9.camel@fz-deb.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18EMaX5rR6bawXoqzdadX+5HjsvbyLU7/xcs40
	8eXo96Pxpl68Km6gllwfGbgsLbvuOkcIQdZV0gBn43V2QfvSXx
	wJVP2QhSkIMoP362pOtoSPwanwJHI/W
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: booting grub2's core.img from grub2 or grub-legacy leads to a
	double prefix with mdraid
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
X-List-Received-Date: Wed, 30 Jul 2008 18:04:45 -0000

Am Mittwoch, den 30.07.2008, 19:59 +0200 schrieb Felix Zielcke:

> If the System is on a mdraid 1 so the core.img prefix is (md0)/boot/grub
> then loading it from grub-legacy it becomes to (hd0,1)/boot/grub/

Urgs, sorry I meant (hd0,1)(md0)/boot/grub



