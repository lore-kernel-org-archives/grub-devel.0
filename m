Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OWBjY-0002lO-0D
	for mharc-grub-devel@gnu.org; Tue, 06 Jul 2010 13:15:00 -0400
Received: from [140.186.70.92] (port=42225 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OWBjT-0002gn-2G
	for grub-devel@gnu.org; Tue, 06 Jul 2010 13:14:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OWBjQ-0008UE-TG
	for grub-devel@gnu.org; Tue, 06 Jul 2010 13:14:54 -0400
Received: from smtp-out4.iol.cz ([194.228.2.92]:33285)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OWBjQ-0008U6-Ix
	for grub-devel@gnu.org; Tue, 06 Jul 2010 13:14:52 -0400
Received: from antivir6.iol.cz (unknown [192.168.30.215])
	by smtp-out4.iol.cz (Postfix) with ESMTP id BCE9ECE43B0
	for <grub-devel@gnu.org>; Tue,  6 Jul 2010 17:14:49 +0000 (UTC)
Received: from localhost (antivir6.iol.cz [127.0.0.1])
	by antivir6.iol.cz (Postfix) with ESMTP id A9881720057
	for <grub-devel@gnu.org>; Tue,  6 Jul 2010 19:14:49 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir6.iol.cz ([127.0.0.1])
	by localhost (antivir6.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id 4MVdofKxvWFp for <grub-devel@gnu.org>;
	Tue,  6 Jul 2010 19:14:49 +0200 (CEST)
Received: from port4.iol.cz (unknown [192.168.30.94])
	by antivir6.iol.cz (Postfix) with ESMTP id 5519D720055
	for <grub-devel@gnu.org>; Tue,  6 Jul 2010 19:14:49 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AlMEAPsAM0xVRnXk/2dsb2JhbAAHgxaBAc02kSaBKYMKcgSHZA
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port4.iol.cz with ESMTP; 06 Jul 2010 19:14:49 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4C3271CD.2010205@gmail.com>
References: <1277025716.4952.4.camel@pracovna> <4C28D186.5040406@gmail.com>
	<1278349907.4721.18.camel@pracovna>  <4C3271CD.2010205@gmail.com>
Content-Type: text/plain; charset=UTF-8
Date: Tue, 06 Jul 2010 19:14:47 +0200
Message-Id: <1278436488.4618.54.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: [Patch] Simple USB hub support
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
X-List-Received-Date: Tue, 06 Jul 2010 17:14:57 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko p=C3=AD=C5=A1e v =C3=9At 06. 0=
7. 2010 v 01:59
+0200:
> On 07/05/2010 07:11 PM, Ale=C5=A1 Nesrsta wrote:
> > Vladimir '=CF=86-coder/phcoder' Serbinenko p=C3=AD=C5=A1e v Po 28. 06=
. 2010 v 18:44
> > +0200:
> >  =20
> >> On 06/20/2010 11:21 AM, Ale=C5=A1 Nesrsta wrote:
> >>    =20
> >>> Hi,
> >>>
> >>> included patch should make USB hubs operational.
> >>>
> >>> It works in the same simple way as whole GRUB2 USB support, i.e. US=
B hub
> >>> and device must be connected to computer BEFORE uhci/ohci module is
> >>> loaded.
> >>>
> >>>  =20
> >>>      =20
> >> You can go ahead nd commit to mainline
> >>    =20
> > OK, I committed it into trunk as rev. 2521.
> >  =20
> Apparently your commit has gone wrong. The only change it did was to
> include time.h. Could you recommit?

Hmmm, I pulled current revision 2528 and it looks like changes are
included...?

Maybe I made little bit mess because I did not wrote changes in
ChangeLog (for revisions 2521 and 2522) and I was warned by Colin Watson
that it is needed.
So, I added text into Change log and additionally corrected usbhub.c
(because I forgot include "#include <grub/time.h>" in changes committed
into revision 2521) and committed this as revision 2523.
Now, if you look into changes of revision 2523, you will see only
Changelog and "include" changes...

There is overview of my commits:
2521 - Simple USB hub support (with mistake - missing "include")
2522 - USB UHCI portstatus correction
2523 - ChangeLog and correction of "include" in usbhub.c

Sorry for such troubles... I am still newbee and occasional programmer
only... :-)

Regards
Ales

> > Regards, Ales
> >
> >  =20
> >>> Note (mainly for Vladimir):
> >>> Via hub are normally working also devices which I reported to be no=
t
> >>> functional on UHCI. So, from my point of view it looks like there i=
s
> >>> surely some problem in powering of UHCI root hubs on my computer. B=
ut I
> >>> still don't know why only some devices are sensitive to this proble=
m
> >>> (all of them are not big consumers of power).
> >>>
> >>> Best regards
> >>> Ales
> >>>
> >>>  =20
> >>>
> >>>
> >>> _______________________________________________
> >>> Grub-devel mailing list
> >>> Grub-devel@gnu.org
> >>> http://lists.gnu.org/mailman/listinfo/grub-devel
> >>>  =20
> >>>      =20
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> http://lists.gnu.org/mailman/listinfo/grub-devel
> >>    =20
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >  =20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


