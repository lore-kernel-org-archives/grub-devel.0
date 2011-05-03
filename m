Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QHBWj-0000PP-Gp
	for mharc-grub-devel@gnu.org; Tue, 03 May 2011 05:04:17 -0400
Received: from eggs.gnu.org ([140.186.70.92]:36177)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1QHBWg-0000Ow-76
	for grub-devel@gnu.org; Tue, 03 May 2011 05:04:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1QHBWd-00018N-9G
	for grub-devel@gnu.org; Tue, 03 May 2011 05:04:14 -0400
Received: from mailto1.verwaltung.uni-muenchen.de ([141.84.149.5]:42411)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1QHBWd-00017n-1S; Tue, 03 May 2011 05:04:11 -0400
X-IronPort-AV: E=McAfee;i="5400,1158,6334"; a="11404207"
X-IronPort-AV: E=Sophos;i="4.64,308,1301868000"; d="scan'208";a="11404207"
Received: from ex2.zuv.uni-muenchen.de ([172.23.2.108])
	by smtpout1.verwaltung.uni-muenchen.de with ESMTP;
	03 May 2011 11:04:07 +0200
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-MimeOLE: Produced By Microsoft Exchange V6.5
Subject: grub-mklayout - Unknown key KP_Comma (was: Keyboard layouts &
	previously: Re: GRUB 1.99~rc2 released)
Date: Tue, 3 May 2011 11:04:07 +0200
Message-ID: <239CEBDEE83EB949A48B6DB812AA19F60308413C@ex2.zuv.uni-muenchen.de>
In-Reply-To: <4DB2026F.20309@gmail.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: grub-mklayout - Unknown key KP_Comma (was: Keyboard layouts &
	previously: Re: GRUB 1.99~rc2 released)
Thread-Index: AcwJcQ7HoCayquy6Tx2+HYIY8Wiqvw==
From: "Treutwein Bernhard" <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>
To: "The development of GNU GRUB" <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 141.84.149.5
Cc: bug-grub@gnu.org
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
X-List-Received-Date: Tue, 03 May 2011 09:04:15 -0000

Dear Vladimir,

thanks for your quick reply and sorry for my late answer (I've been off =
for
Easter vacations) ...

[...]
> >
>  ckbcomp /usr/share/X11/xkb/symbols/ch | grub-mklayout -o /boot/ch.gkb

I'm getting (after fetching, ./configure && make) when I'm trying to use =
it:

ckbcomp /usr/share/X11/xkb/symbols/de | ./grub-mklayout -o de.gkb
Unknown key KP_Comma
Unknown key KP_Comma
Unknown key KP_Comma
Unknown key KP_Comma

These error messages appear to come from grub-mklayout, since=20
ckbcomp /usr/share/X11/xkb/symbols/de > /dev/null
doesn't produce them.

May I ignore these messages?

BTW: I tried the whole with a HD installed grml (Hello Wien,=20
see http://www.grml.org, kernel 2.6.31 glibc 2.9).
--=20
 Regards
      Bernhard
=20

