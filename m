Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NcRjm-00056r-36
	for mharc-grub-devel@gnu.org; Tue, 02 Feb 2010 18:00:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NcRjl-00056m-6x
	for grub-devel@gnu.org; Tue, 02 Feb 2010 18:00:49 -0500
Received: from [199.232.76.173] (port=39336 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NcRjk-00056c-L9
	for grub-devel@gnu.org; Tue, 02 Feb 2010 18:00:48 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <samuel.thibault@labri.fr>) id 1NcRjj-0005RO-DT
	for grub-devel@gnu.org; Tue, 02 Feb 2010 18:00:48 -0500
Received: from solo.fdn.fr ([80.67.169.19]:41294)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <samuel.thibault@labri.fr>) id 1NcRjj-0005RI-4P
	for grub-devel@gnu.org; Tue, 02 Feb 2010 18:00:47 -0500
Received: from const.ipv6 (youpi.is-a-geek.org [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTP id 2EF314443B
	for <grub-devel@gnu.org>; Wed,  3 Feb 2010 00:00:45 +0100 (CET)
Received: from samy by const.ipv6 with local (Exim 4.71)
	(envelope-from <samuel.thibault@labri.fr>) id 1NcRjf-000225-JE
	for grub-devel@gnu.org; Wed, 03 Feb 2010 00:00:43 +0100
Date: Wed, 3 Feb 2010 00:00:43 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100202230043.GA7619@const.famille.thibault.fr>
References: <20100202130916.GH6401@const.bordeaux.inria.fr>
	<1265119787.2605.2.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <1265119787.2605.2.camel@fz.local>
User-Agent: Mutt/1.5.12-2006-07-14
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: beep support?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Feb 2010 23:00:49 -0000

Felix Zielcke, le Tue 02 Feb 2010 15:09:47 +0100, a =E9crit :
> There's play command in commands/i386/pc/play.c but I still don't know
> what file format it actual plays.

Ok, reading the source code told me how it works.  I'm considering
adding to grub2/util/grub.d/00_header.in a BEEP option that the user can
very easily enable to get a beep at boot, does it seem OK?

Samuel


