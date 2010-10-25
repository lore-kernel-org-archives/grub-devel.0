Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PAIOq-0008Sy-7l
	for mharc-grub-devel@gnu.org; Mon, 25 Oct 2010 04:27:24 -0400
Received: from [140.186.70.92] (port=60448 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PAIOh-00085h-OW
	for grub-devel@gnu.org; Mon, 25 Oct 2010 04:27:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1PAIIP-00075f-Fn
	for grub-devel@gnu.org; Mon, 25 Oct 2010 04:20:47 -0400
Received: from mailto2.verwaltung.uni-muenchen.de ([141.84.149.7]:16687)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1PAIIP-000741-AW; Mon, 25 Oct 2010 04:20:45 -0400
X-IronPort-AV: E=McAfee;i="5400,1158,6146"; a="1663173"
X-IronPort-AV: E=Sophos;i="4.58,235,1286143200"; 
   d="scan'208";a="1663173"
Received: from ex2.zuv.uni-muenchen.de ([172.23.2.108])
	by smtpout2.verwaltung.uni-muenchen.de with ESMTP;
	25 Oct 2010 10:20:42 +0200
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Mon, 25 Oct 2010 10:20:41 +0200
Message-ID: <239CEBDEE83EB949A48B6DB812AA19F601B54EA8@ex2.zuv.uni-muenchen.de>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: Again: Future of grub commands setup and install ? 
Thread-Index: Act0HYLLhqJPbc36QwiYT8HZBqat0g==
From: "Treutwein Bernhard" <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>
To: <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: Again: Future of grub commands setup and install ? 
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 Oct 2010 08:27:22 -0000

about 1.5 months ago, I asked about the "Future of grub commands setup =
and
install" (sorrily I have put that thread below some other thread), see:
http://lists.gnu.org/archive/html/grub-devel/2010-09/msg00096.html

The reason for asking is that I rarely have an installed linux on =
systems
with grub and therefore have difficulties to do the simple

	grub-install /dev/sda

but I also see that there is no reason at all to reinvent/program things
again and again.=20

I summarize the replies with and ask for comments for a request for
enhancement:

I think it would be very desirable to have (at least optionally) a micro
linux distribution (e.g. linux-libre with busybox or something similar) =
or at
least have some instructions how to setup such an micro distribution for
almost sole use by grub. It would allow for "escaping" grub as boot =
loader
into a boot-loader configuration environment.

any opinions?

regards
--
  Bernhard=20

