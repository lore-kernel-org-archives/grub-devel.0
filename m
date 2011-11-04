Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RMRCt-0001wo-Hx
	for mharc-grub-devel@gnu.org; Fri, 04 Nov 2011 17:21:47 -0400
Received: from eggs.gnu.org ([140.186.70.92]:35622)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1RMRCr-0001wi-7i
	for grub-devel@gnu.org; Fri, 04 Nov 2011 17:21:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1RMRCp-0006yQ-Lw
	for grub-devel@gnu.org; Fri, 04 Nov 2011 17:21:45 -0400
Received: from [178.17.94.131] (port=38555 helo=mail.generalnet.cz)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1RMRCp-0006xE-FB
	for grub-devel@gnu.org; Fri, 04 Nov 2011 17:21:43 -0400
Received: from [192.168.4.2] (unknown [192.168.200.11])
	by mail.generalnet.cz (Postfix) with ESMTP id 9C438318D
	for <grub-devel@gnu.org>; Fri,  4 Nov 2011 22:21:29 +0100 (CET)
Subject: Re: Stall due to babble when reading card ATR from CCID device
	using UHCI
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <337158B407DC184B80C1AAF740ABE8A701B2BD@corpappl747.corp.saab.se>
References: <337158B407DC184B80C1AAF740ABE8A701B2BD@corpappl747.corp.saab.se>
Content-Type: text/plain; charset="UTF-8"
Date: Fri, 04 Nov 2011 22:21:29 +0100
Message-ID: <1320441689.19968.52.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 178.17.94.131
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
X-List-Received-Date: Fri, 04 Nov 2011 21:21:46 -0000

Hi,

AFAIK, the babble is fatal bus error which should not normally occur, so
if You get it regularly, there is probably something wrong in protocol
data / parameters / request sent into device.
I expect that only reset of the device or some class-specific reset can
help in recovery. Try see into related CCID class specification or USB
1.1 specification for bubble recovery.
Unfortunately I don't know USB CCID class device protocol (and I have no
time to study it yet...), so I cannot help You more.

BR,
Ales

Lenthamre Johan p=C3=AD=C5=A1e v =C4=8Ct 03. 11. 2011 v 10:04 +0000:
> Hi,
>=20
> When reading card ATR from a CCID device (RDR_to_PC_DataBlock), the bul=
k-in endpoint is stalled due to babble. I still get the complete ATR thou=
gh. I've successfully issued other commands, such as PC_to_RDR_GetSlotSta=
tus and read back the result ok. The reader is a 2.0 device plugged into =
a 1.1 controller using GRUB's UHCI driver. The TD status is 0x18500009; s=
tall + babble. I am not really sure where to go from here or where to sta=
rt looking. Any hints are appreciated.
>=20
> Clear halt doesn't solve the issue.
>=20
> BR
>=20
> /Johan
>=20
> ---------------------------------------
> Johan Lenthamre
> Software Engineer
> Command and Control Systems Division
> Security and Defence Solutions
> Telephone: +46 8 5808 4818
> Mobile: +46 73 437 4818
> johan.lenthamre@saabgroup.com=20
> Saab
> Nettov=C3=A4gen 6
> SE-175 88 J=C3=A4rf=C3=A4lla
> www.saabgroup.com=20
> ---------------------------------------
> This e-mail is private and confidential between the sender and the addr=
essee. In the event of misdirection, the recipient is prohibited from usi=
ng, copying or disseminating it or any information in it. Please notify t=
he above of any such misdirection.
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



