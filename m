Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RA7g3-0000bJ-Dj
	for mharc-grub-devel@gnu.org; Sat, 01 Oct 2011 18:04:59 -0400
Received: from eggs.gnu.org ([140.186.70.92]:41660)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1RA7g0-0000YV-Va
	for grub-devel@gnu.org; Sat, 01 Oct 2011 18:04:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1RA7fz-0006u8-Uu
	for grub-devel@gnu.org; Sat, 01 Oct 2011 18:04:56 -0400
Received: from smtp-out3.iol.cz ([194.228.2.91]:51484)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1RA7fz-0006s7-Lu
	for grub-devel@gnu.org; Sat, 01 Oct 2011 18:04:55 -0400
Received: from antivir5.iol.cz (unknown [192.168.30.212])
	by smtp-out3.iol.cz (Postfix) with ESMTP id 42CDABC8024
	for <grub-devel@gnu.org>; Sat,  1 Oct 2011 22:04:53 +0000 (UTC)
Received: from localhost (antivir5.iol.cz [127.0.0.1])
	by antivir5.iol.cz (Postfix) with ESMTP id 308731E80AC
	for <grub-devel@gnu.org>; Sun,  2 Oct 2011 00:04:53 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir5.iol.cz ([127.0.0.1])
	by localhost (antivir5.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id WePVxFSeeorS for <grub-devel@gnu.org>;
	Sun,  2 Oct 2011 00:04:53 +0200 (CEST)
Received: from port8.iol.cz (unknown [192.168.30.98])
	by antivir5.iol.cz (Postfix) with ESMTP id 0E4911E80A5
	for <grub-devel@gnu.org>; Sun,  2 Oct 2011 00:04:53 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AqwEACSOh05VRnXk/2dsb2JhbABBhGV5hFSOdJAUgU4FAQEBAQMBAQEFAQEZDwEFHwEWEAYBAQMFAgEDEQQBAQMCBSECAhQBBAgGAQUGHAgGEwgCAQIDAYdsBKcCkEUDgS2EZDJhBJFKjDaHIg
Received: from 228.117.broadband3.iol.cz (HELO pracovna) ([85.70.117.228])
	by port8.iol.cz with ESMTP; 02 Oct 2011 00:04:52 +0200
Message-ID: <FAF925A27278453B8D64D44C129CD925@pracovna>
From: =?UTF-8?Q?Ale=C5=A1_Nesrsta?= <starous@volny.cz>
To: "The development of GNU GRUB" <grub-devel@gnu.org>
References: <1313876741.5634.49.camel@pracovna>
	<4E512DF6.1030807@gmail.com><1314352626.2642.10.camel@pracovna>
	<4E843BE4.5000407@gmail.com>
Subject: Re: [PATCH] Re: [Fwd: [Resolved] Grub2 can not detect usb disk]
Date: Sun, 2 Oct 2011 00:03:18 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="UTF-8"; reply-type=original
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook Express 6.00.2900.5931
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.6109
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
X-Received-From: 194.228.2.91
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
X-List-Received-Date: Sat, 01 Oct 2011 22:04:57 -0000

Hi Vladimir,

@Rock changes merged into trunk.

I did not find any author(s) information in file headers (in any USB rela=
ted=20
source file), so I put this information in ChangeLog file in this way:

2011-10-01  Ales Nesrsta <starous@volny.cz>

 * grub-core/bus/usb/uhci.c: Changes made by Rock Cui - thanks!
 (fixed problem related to using UHCI with coreboot).

Best regards
Ales

----- Original Message -----=20
From: "Vladimir '=CF=86-coder/phcoder' Serbinenko" <phcoder@gmail.com>
To: <grub-devel@gnu.org>
Sent: Thursday, September 29, 2011 11:35 AM
Subject: Re: [PATCH] Re: [Fwd: [Resolved] Grub2 can not detect usb disk]


> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20


