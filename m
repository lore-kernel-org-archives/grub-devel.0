Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OVpD1-00053O-Mh
	for mharc-grub-devel@gnu.org; Mon, 05 Jul 2010 13:11:55 -0400
Received: from [140.186.70.92] (port=32923 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OVpCz-00052t-A1
	for grub-devel@gnu.org; Mon, 05 Jul 2010 13:11:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OVpCx-0001Zs-R7
	for grub-devel@gnu.org; Mon, 05 Jul 2010 13:11:53 -0400
Received: from smtp-out3.iol.cz ([194.228.2.91]:39472)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OVpCx-0001ZG-IP
	for grub-devel@gnu.org; Mon, 05 Jul 2010 13:11:51 -0400
Received: from antivir5.iol.cz (unknown [192.168.30.212])
	by smtp-out3.iol.cz (Postfix) with ESMTP id 1B987BC8C1A
	for <grub-devel@gnu.org>; Mon,  5 Jul 2010 17:11:49 +0000 (UTC)
Received: from localhost (antivir5.iol.cz [127.0.0.1])
	by antivir5.iol.cz (Postfix) with ESMTP id 09F5C1E802F
	for <grub-devel@gnu.org>; Mon,  5 Jul 2010 19:11:49 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir5.iol.cz ([127.0.0.1])
	by localhost (antivir5.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id 2OL+eBiY08O9 for <grub-devel@gnu.org>;
	Mon,  5 Jul 2010 19:11:48 +0200 (CEST)
Received: from port7.iol.cz (unknown [192.168.30.97])
	by antivir5.iol.cz (Postfix) with ESMTP id DF3901E8032
	for <grub-devel@gnu.org>; Mon,  5 Jul 2010 19:11:48 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AsIBAD+vMUxVRnXk/2dsb2JhbAAHgxaBAcoykHyBKYMKcgSHZA
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port7.iol.cz with ESMTP; 05 Jul 2010 19:11:48 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4C28D186.5040406@gmail.com>
References: <1277025716.4952.4.camel@pracovna>  <4C28D186.5040406@gmail.com>
Content-Type: text/plain; charset=utf-8
Date: Mon, 05 Jul 2010 19:11:46 +0200
Message-Id: <1278349907.4721.18.camel@pracovna>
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
X-List-Received-Date: Mon, 05 Jul 2010 17:11:54 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko p=C3=AD=C5=A1e v Po 28. 06. 20=
10 v 18:44
+0200:
> On 06/20/2010 11:21 AM, Ale=C5=A1 Nesrsta wrote:
> > Hi,
> >
> > included patch should make USB hubs operational.
> >
> > It works in the same simple way as whole GRUB2 USB support, i.e. USB =
hub
> > and device must be connected to computer BEFORE uhci/ohci module is
> > loaded.
> >
> >  =20
> You can go ahead nd commit to mainline

OK, I committed it into trunk as rev. 2521.
Regards, Ales

> > Note (mainly for Vladimir):
> > Via hub are normally working also devices which I reported to be not
> > functional on UHCI. So, from my point of view it looks like there is
> > surely some problem in powering of UHCI root hubs on my computer. But=
 I
> > still don't know why only some devices are sensitive to this problem
> > (all of them are not big consumers of power).
> >
> > Best regards
> > Ales
> >
> >  =20
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >  =20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


