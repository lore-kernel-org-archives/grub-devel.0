Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VEZj1-0006Hp-Df
	for mharc-grub-devel@gnu.org; Wed, 28 Aug 2013 02:59:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41973)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VEZir-0006Fe-GS
	for grub-devel@gnu.org; Wed, 28 Aug 2013 02:59:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VEZig-0007wf-9v
	for grub-devel@gnu.org; Wed, 28 Aug 2013 02:59:21 -0400
Received: from weald.air.saab.se ([136.163.212.3]:43107)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VEZif-0007w6-Vj
	for grub-devel@gnu.org; Wed, 28 Aug 2013 02:59:10 -0400
Received: from mailhub2.air.saab.se ([136.163.213.5])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id r7S6x7DB016143
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 28 Aug 2013 08:59:08 +0200
Received: from corpappl742.corp.saab.se ([136.163.101.17])
	by mailhub2.air.saab.se (8.13.8/8.13.8) with ESMTP id r7S6x2UM028726
	for <grub-devel@gnu.org>; Wed, 28 Aug 2013 08:59:02 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.137]) by
	corpappl742.corp.saab.se ([136.163.101.17]) with mapi id 14.03.0158.001;
	Wed, 28 Aug 2013 08:59:02 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: Missing USB devices.
Thread-Topic: Missing USB devices.
Thread-Index: Ac6TQeSPsiRvd5OnQnWx8mdmtClr3gANiLaAACPQaiAARYXFAAAIRQKAA3ZfHzAADpMkgAAaL+HA
Date: Wed, 28 Aug 2013 06:59:01 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C35E@corpappl747.corp.saab.se>
References: <BBCDB0B9B472124D9EED8CB900AA04CA1420D64F@corpappl747.corp.saab.se>
	<20130807201137.08332daf@opensuse.site>
	<BBCDB0B9B472124D9EED8CB900AA04CA1420D68D@corpappl747.corp.saab.se>
	<520534A0.4030009@volny.cz> <52056C1F.5070003@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F91C30C@corpappl747.corp.saab.se>
	<521D0A45.5000407@volny.cz>
In-Reply-To: <521D0A45.5000407@volny.cz>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r7S6x2UM028726
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.293, required 5, BAYES_00 -0.50,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1378277942.84303@JvvyBQGRGDWaDeoDDK1W0g
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Wed, 28 Aug 2013 08:59:08 +0200 (CEST)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 136.163.212.3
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
X-List-Received-Date: Wed, 28 Aug 2013 06:59:30 -0000

Ales,

I'm thinking of the EHCI hand-over. In the case of EHCI handover beeing suc=
cessful within the timeout, you never clear the USBLEGCTLSTS register (SMI'=
s). You do that in the other cases however. Why? I can not think of any cas=
e of a successful handover with SMI's still enabled. To what purpose? A bug=
gy BIOS would maybe act upon such stuff? Maybe thats a case for lost device=
s etc?
Also, I've been toying with the black magic EHCI hand-back. I've gotten it =
to work for some machines. The problem with GRUB and USB is that if you ena=
ble USB you have no more control over USB in case a OS needs input before l=
oading it's own USB stack. Do you have any experience with this? Could we m=
ake such code execution optional on environment etc (because hand back is e=
ven more buggy than everything else.. :)) Maybe users can use it in corner =
cases when they need USB-input with usb-support in GRUB... if it'll work on=
 their hardware that is.

Regards,
Christian=20

