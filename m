Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J9GGh-00007X-UY
	for mharc-grub-devel@gnu.org; Mon, 31 Dec 2007 03:45:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J9GGg-00005B-MT
	for grub-devel@gnu.org; Mon, 31 Dec 2007 03:45:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J9GGf-0008Sw-9Z
	for grub-devel@gnu.org; Mon, 31 Dec 2007 03:45:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J9GGe-0008Sb-SL
	for grub-devel@gnu.org; Mon, 31 Dec 2007 03:45:04 -0500
Received: from smtp-vbr17.xs4all.nl ([194.109.24.37])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <janneke-list@xs4all.nl>) id 1J9GGe-00084b-F8
	for grub-devel@gnu.org; Mon, 31 Dec 2007 03:45:04 -0500
Received: from peder.flower (peder.xs4all.nl [82.93.198.126])
	by smtp-vbr17.xs4all.nl (8.13.8/8.13.8) with ESMTP id lBV8j0kU055624;
	Mon, 31 Dec 2007 09:45:00 +0100 (CET)
	(envelope-from janneke-list@xs4all.nl)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by peder.flower (Postfix) with ESMTP id A3388AC5D8;
	Mon, 31 Dec 2007 09:45:00 +0100 (CET)
From: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20071231031229.1ilqcnpcwkc0oww8@webmail.spamcop.net>
References: <20071231031229.1ilqcnpcwkc0oww8@webmail.spamcop.net>
Content-Type: text/plain
Organization: lilypond-design.org
Date: Mon, 31 Dec 2007 09:45:00 +0100
Message-Id: <1199090700.15525.17.camel@peder.flower>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.0 
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: Testing on PowerMac G4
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
X-List-Received-Date: Mon, 31 Dec 2007 08:45:07 -0000

Pavel Roskin writes:

> However, GRUB starts in the rescue mode,  
> and I cannot do anything in that mode.

In rescue mode, type
 
    insmod normal
    normal

That will print the error why the menu is not started, because
this should have been automatic, or else it will starts the menu.

Greetings,
Jan.

-- 
Jan Nieuwenhuizen <janneke@gnu.org> | GNU LilyPond - The music typesetter
http://www.xs4all.nl/~jantien       | http://www.lilypond.org



