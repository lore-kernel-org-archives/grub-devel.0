Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QOV5h-00012c-7E
	for mharc-grub-devel@gnu.org; Mon, 23 May 2011 09:22:37 -0400
Received: from eggs.gnu.org ([140.186.70.92]:46605)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1QOV5e-0000yW-Jk
	for grub-devel@gnu.org; Mon, 23 May 2011 09:22:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1QOV5d-0002bU-2E
	for grub-devel@gnu.org; Mon, 23 May 2011 09:22:34 -0400
Received: from mailto1.verwaltung.uni-muenchen.de ([141.84.149.5]:22197)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1QOV5c-0002aY-Ta
	for grub-devel@gnu.org; Mon, 23 May 2011 09:22:33 -0400
X-IronPort-AV: E=McAfee;i="5400,1158,6354"; a="11548203"
X-IronPort-AV: E=Sophos;i="4.65,256,1304287200"; d="scan'208";a="11548203"
Received: from ex2.zuv.uni-muenchen.de ([172.23.2.108])
	by smtpout1.verwaltung.uni-muenchen.de with ESMTP;
	23 May 2011 15:22:30 +0200
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-MimeOLE: Produced By Microsoft Exchange V6.5
Subject: RE: Keyboard layouts
Date: Mon, 23 May 2011 15:22:29 +0200
Message-ID: <239CEBDEE83EB949A48B6DB812AA19F6032D88F3@ex2.zuv.uni-muenchen.de>
In-Reply-To: <4DB2026F.20309@gmail.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: Keyboard layouts
Thread-Index: AcwZTHdB6fiImQ56SMyFglwG2JP62w==
From: "Treutwein Bernhard" <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>
To: "The development of GNU GRUB" <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 141.84.149.5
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
X-List-Received-Date: Mon, 23 May 2011 13:22:35 -0000

Hi Vladimir,

now I had success in using

>  ckbcomp /usr/share/X11/xkb/symbols/de | grub-mklayout -o /boot/de.gkb

and=20

> in grub.cfg:
> keymap /boot/ch.gkb
> terminal_input at_keyboard

but I had to boot grml (a Debian sid based recovery distro) to create
the de.gkb file. Normally I'm using TinyCore for testing Grub-2, but=20
TinyCore only has the BusyBox kmap file format. There are hints (see:
http://forum.tinycorelinux.net/index.php?topic=3D9730.msg52949#msg52949)
that the kmap format is essentially the loadkeys format in a more=20
compact form.=20

Do you know a way to convert the kmap format used by BusyBox to the=20
format expected by Grub-2?=20

regards
--
  Bernhard=20


