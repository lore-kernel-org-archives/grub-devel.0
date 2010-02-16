Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhTaI-0000vI-T4
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2010 14:59:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhTaH-0000t9-E9
	for grub-devel@gnu.org; Tue, 16 Feb 2010 14:59:49 -0500
Received: from [140.186.70.92] (port=60672 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhTaG-0000rF-CU
	for grub-devel@gnu.org; Tue, 16 Feb 2010 14:59:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <szymon@janc.net.pl>) id 1NhTaF-0002sc-Gh
	for grub-devel@gnu.org; Tue, 16 Feb 2010 14:59:48 -0500
Received: from stallman.rootnode.net ([89.248.165.10]:45490)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <szymon@janc.net.pl>) id 1NhTaF-0002sU-6l
	for grub-devel@gnu.org; Tue, 16 Feb 2010 14:59:47 -0500
Received: from athlon.localnet (chello087207210055.chello.pl [87.207.210.55])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by stallman.rootnode.net (Exchange) with ESMTP id 86FD65D118
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 20:59:45 +0100 (CET)
From: Szymon Janc <szymon@janc.net.pl>
To: grub-devel@gnu.org
Date: Tue, 16 Feb 2010 21:00:09 +0100
User-Agent: KMail/1.12.4 (Linux/2.6.32-trunk-686; KDE/4.3.4; i686; ; )
References: <201002161906.07800.szymon@janc.net.pl>
	<alpine.GSO.2.00.1002161137470.16579@oretfbsg.Jrfg.Fha.PBZ>
In-Reply-To: <alpine.GSO.2.00.1002161137470.16579@oretfbsg.Jrfg.Fha.PBZ>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="utf-8"
Message-Id: <201002162100.09215.szymon@janc.net.pl>
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] transparent file reader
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
X-List-Received-Date: Tue, 16 Feb 2010 19:59:49 -0000

Dnia wtorek 16 luty 2010 o 20:38:28 Seth Goldberg napisa=C5=82(a):
>   How do consumers of this interface determine the underlying cause of =
the
> problem?  Sometimes, more layering creates more problems than it solves=
.
> Think about how you determine the message to display when getting a ret=
urn
> value from a function.

Right, should check grub_errno when filter returns null file handler.
I'll add that in next version of patch.

--=20
Szymon K. Janc
szymon@janc.net.pl // GG: 1383435


