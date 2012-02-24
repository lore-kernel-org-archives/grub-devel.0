Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0vIl-0008S7-He
	for mharc-grub-devel@gnu.org; Fri, 24 Feb 2012 08:35:11 -0500
Received: from eggs.gnu.org ([140.186.70.92]:60956)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ryuo@frugalware.org>) id 1S0vIa-0008LP-8N
	for grub-devel@gnu.org; Fri, 24 Feb 2012 08:35:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ryuo@frugalware.org>) id 1S0vIP-0002ci-T7
	for grub-devel@gnu.org; Fri, 24 Feb 2012 08:34:59 -0500
Received: from virgo.iok.hu ([212.40.97.103]:48880)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ryuo@frugalware.org>) id 1S0vIP-0002b9-Ny
	for grub-devel@gnu.org; Fri, 24 Feb 2012 08:34:49 -0500
Received: from kag.elte.hu (kag.elte.hu [157.181.177.1])
	by virgo.iok.hu (Postfix) with ESMTP id DCDE6580B3
	for <grub-devel@gnu.org>; Fri, 24 Feb 2012 14:34:40 +0100 (CET)
Received: from genesis.frugalware.org (frugalware.elte.hu [157.181.177.34])
	by kag.elte.hu (Postfix) with ESMTP id CBA4844945
	for <grub-devel@gnu.org>; Fri, 24 Feb 2012 14:34:40 +0100 (CET)
Received: from webmail.frugalware.org (frugalware.elte.hu [157.181.177.34])
	by genesis.frugalware.org (Postfix) with ESMTP id 73F13224CBE5
	for <grub-devel@gnu.org>; Fri, 24 Feb 2012 14:34:13 +0100 (CET)
Received: from 70.94.80.251 (SquirrelMail authenticated user ryuo)
	by webmail.frugalware.org with HTTP; Fri, 24 Feb 2012 14:34:13 +0100
Message-ID: <45938f70b1cae3723ed180bab0b00896.squirrel@webmail.frugalware.org>
In-Reply-To: <CAHh2SOT0mX9DajUSiHcwSBfSH_2aFFOE_mLpoWSS0zyN82rRPA@mail.gmail.com>
References: <fc00e67ec8f0e787bdad4d23f9a1e0bb.squirrel@webmail.frugalware.org>
	<4F45D228.5030409@gmail.com>
	<CAHh2SOT0mX9DajUSiHcwSBfSH_2aFFOE_mLpoWSS0zyN82rRPA@mail.gmail.com>
Date: Fri, 24 Feb 2012 14:34:13 +0100
Subject: Re: grub legacy to grub2 upgrade path
From: ryuo@frugalware.org
To: "The development of GNU GRUB" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.22
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.40.97.103
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 24 Feb 2012 13:35:09 -0000

> And ryuo, I assume that phcoder's recent request there for testing of
> a patch for this applies to you as well.

Interesting patch, but I realize now grub2 isn't the one at fault. The
problem is in an innate flaw in the 0.90 metadata. Even mdadm can get
confused. This happens if I try to setup the RAID with its UUID. I did
find a potential conversion method by telling mdadm to zero out the old
superblock and reconstruct it using metadata version 1.0. This doesn't
have the ambiguity problem. Thanks for the help.




