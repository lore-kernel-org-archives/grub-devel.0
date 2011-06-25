Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QaZ0A-0001qc-Uj
	for mharc-grub-devel@gnu.org; Sat, 25 Jun 2011 15:58:47 -0400
Received: from eggs.gnu.org ([140.186.70.92]:49858)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <szymon@janc.net.pl>) id 1QaZ07-0001qS-Bm
	for grub-devel@gnu.org; Sat, 25 Jun 2011 15:58:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <szymon@janc.net.pl>) id 1QaZ06-0001ma-5d
	for grub-devel@gnu.org; Sat, 25 Jun 2011 15:58:43 -0400
Received: from cox.rootnode.net ([89.248.165.14]:49043)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <szymon@janc.net.pl>) id 1QaZ05-0001mS-U9
	for grub-devel@gnu.org; Sat, 25 Jun 2011 15:58:42 -0400
Received: from DSPAM-Daemon (localhost [127.0.0.1])
	by cox.rootnode.net (Postfix) with SMTP id 060BC801483E
	for <grub-devel@gnu.org>; Sat, 25 Jun 2011 21:51:10 +0200 (CEST)
Received: from athlon.localnet (93-181-164-64.internetia.net.pl
	[93.181.164.64])
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by cox.rootnode.net (Postfix) with ESMTPSA id C9F89801480B;
	Sat, 25 Jun 2011 21:51:10 +0200 (CEST)
From: Szymon Janc <szymon@janc.net.pl>
To: grub-devel@gnu.org
Subject: Re: [PATCH] EHCI driver - USB 2.0 support
Date: Sat, 25 Jun 2011 21:51:12 +0200
User-Agent: KMail/1.13.7 (Linux/2.6.39-2-686-pae; KDE/4.6.4; i686; ; )
References: <1309029199.2532.35.camel@pracovna>
In-Reply-To: <1309029199.2532.35.camel@pracovna>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="iso-8859-2"
Message-Id: <201106252151.12483.szymon@janc.net.pl>
X-Greylist: Sender succeeded SMTP AUTH, not delayed by milter-greylist-4.3.8
	(cox.rootnode.net [0.0.0.0]);
	Sat, 25 Jun 2011 21:51:10 +0200 (CEST)
X-DSPAM-Result: Whitelisted
X-DSPAM-Processed: Sat Jun 25 21:51:10 2011
X-DSPAM-Confidence: 0.9920
X-DSPAM-Probability: 0.0000
X-DSPAM-Signature: 4e063c2e317041804284693
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 89.248.165.14
Cc: =?iso-8859-2?q?Ale=B9_Nesrsta?= <starous@volny.cz>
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
X-List-Received-Date: Sat, 25 Jun 2011 19:58:44 -0000

On Saturday 25 June 2011 21:13:19 Ale=B9 Nesrsta wrote:
> Hi,

Hi Ale=B9,
=20
> because I still see no EHCI driver in GRUB for long time, I slowly
> prepared myself something what looks to be working...
> EHCI driver code is based on UHCI (OHCI) GRUB driver, no other source
> code was used (copied).

This is a really cool news :)

> I shortly tested main functions:
> - high speed device connected directly to EHCI port - working, OK
> - low/full speed device connected directly to EHCI port - not working
> but it is OK (it cannot work according to specification)

In such case EHCI should handover port to a companion 1.1 controller.
(see section 4.2 of EHCI specification)

--=20
Szymon K. Janc
szymon@janc.net.pl // GG: 1383435


