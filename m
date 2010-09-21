Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oy9Id-0005Oe-FI
	for mharc-grub-devel@gnu.org; Tue, 21 Sep 2010 16:18:47 -0400
Received: from [140.186.70.92] (port=38510 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oy9IZ-0005NH-VH
	for grub-devel@gnu.org; Tue, 21 Sep 2010 16:18:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1Oy9IY-0006p1-Sd
	for grub-devel@gnu.org; Tue, 21 Sep 2010 16:18:43 -0400
Received: from smtp-out4.iol.cz ([194.228.2.92]:32906)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1Oy9IY-0006oN-EL
	for grub-devel@gnu.org; Tue, 21 Sep 2010 16:18:42 -0400
Received: from antivir6.iol.cz (unknown [192.168.30.215])
	by smtp-out4.iol.cz (Postfix) with ESMTP id AA561CE466F
	for <grub-devel@gnu.org>; Tue, 21 Sep 2010 20:18:39 +0000 (UTC)
Received: from localhost (antivir6.iol.cz [127.0.0.1])
	by antivir6.iol.cz (Postfix) with ESMTP id 9671C720058
	for <grub-devel@gnu.org>; Tue, 21 Sep 2010 22:18:39 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir6.iol.cz ([127.0.0.1])
	by localhost (antivir6.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id Z6ORQT92TqPb for <grub-devel@gnu.org>;
	Tue, 21 Sep 2010 22:18:39 +0200 (CEST)
Received: from port6.iol.cz (unknown [192.168.30.96])
	by antivir6.iol.cz (Postfix) with ESMTP id 6FFAD720057
	for <grub-devel@gnu.org>; Tue, 21 Sep 2010 22:18:39 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AukLANevmExVRnXk/2dsb2JhbAAHgxWBAdEskjmBIoMscwSJTA
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port6.iol.cz with ESMTP; 21 Sep 2010 22:18:38 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4C95F825.9050603@gmail.com>
References: <4C7519E8.90907@gmail.com> <20100826230527.GA26246@pina.cat>
	<4C76F58D.6020304@gmail.com> <1282995082.14285.4.camel@pracovna>
	<4C7AF2BB.2040606@gmail.com> <4C7AF7E1.7020204@gmail.com>
	<1283551348.27688.89.camel@pracovna>	<1283621655.4824.25.camel@pracovna>
	<1284312512.5714.83.camel@pracovna>	<1284378479.13334.53.camel@pracovna>
	<1284401606.5929.3.camel@pracovna> <1284530296.6578.24.camel@pracovna>
	<4C95F825.9050603@gmail.com>
Content-Type: text/plain; charset=utf-8
Date: Tue, 21 Sep 2010 22:18:37 +0200
Message-Id: <1285100318.2112.13.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: [PATCH] USB serial - missing configuration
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
X-List-Received-Date: Tue, 21 Sep 2010 20:18:45 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 09/15/2010 07:58 AM, Ale=C5=A1 Nesrsta wrote:
> > Hi,
> >
> > I did not find configuration of USB serial device, so I made this sma=
ll
> > patch.
> >
> >  =20
> Go ahead for trunk

Done (trunk revision 2843).

(I had to do it two times - unfortunately there was some error during
committing into trunk and it makes revision 2842 which is "empty", i.e.
without changes. I don't know how to rollback such change on remote
repository and I do not want to do some more damage in repository..., so
I kept it here - I am sorry...)

Regards
Ales

> > Regards
> > Ales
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


