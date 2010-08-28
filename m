Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OpJdL-0004N3-Bz
	for mharc-grub-devel@gnu.org; Sat, 28 Aug 2010 07:31:39 -0400
Received: from [140.186.70.92] (port=46236 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OpJdE-0004MK-Bq
	for grub-devel@gnu.org; Sat, 28 Aug 2010 07:31:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OpJd9-0007FS-9c
	for grub-devel@gnu.org; Sat, 28 Aug 2010 07:31:32 -0400
Received: from smtp-out3.iol.cz ([194.228.2.91]:43971)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OpJd8-0007FB-UT
	for grub-devel@gnu.org; Sat, 28 Aug 2010 07:31:27 -0400
Received: from antivir5.iol.cz (unknown [192.168.30.212])
	by smtp-out3.iol.cz (Postfix) with ESMTP id 371DDBC82BB
	for <grub-devel@gnu.org>; Sat, 28 Aug 2010 11:31:24 +0000 (UTC)
Received: from localhost (antivir5.iol.cz [127.0.0.1])
	by antivir5.iol.cz (Postfix) with ESMTP id 23C2E1E8032
	for <grub-devel@gnu.org>; Sat, 28 Aug 2010 13:31:24 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir5.iol.cz ([127.0.0.1])
	by localhost (antivir5.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id Fkg3g-syDFSn for <grub-devel@gnu.org>;
	Sat, 28 Aug 2010 13:31:24 +0200 (CEST)
Received: from port7.iol.cz (unknown [192.168.30.97])
	by antivir5.iol.cz (Postfix) with ESMTP id 0459E1E802F
	for <grub-devel@gnu.org>; Sat, 28 Aug 2010 13:31:24 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AosLANuPeExVRnXk/2dsb2JhbAAHgw6BAcQskUaBIoMicwSJIg
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port7.iol.cz with ESMTP; 28 Aug 2010 13:31:23 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4C76F58D.6020304@gmail.com>
References: <4C7519E8.90907@gmail.com> <20100826230527.GA26246@pina.cat>
	<4C76F58D.6020304@gmail.com>
Content-Type: text/plain; charset=utf-8
Date: Sat, 28 Aug 2010 13:31:22 +0200
Message-Id: <1282995082.14285.4.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: Plans on 1.99 release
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
X-List-Received-Date: Sat, 28 Aug 2010 11:31:37 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 08/27/2010 01:05 AM, Carles Pina i Estany wrote:
> > > 3) Keyboard layouts and related USB improvements
> >  =20
> > Maybe I've missed something. When I did it some months ago was workin=
g
> > fine, but we had some design issue (I think that Vladimir wanted to
> > change something, I don't remember if I changed or I didn't).
> >
> > In any case: if nobody has done anything after that, I'll try to catc=
hup
> > and make the required changes.
> >
> >  =20
> It's sitting in
> sftp://bzr.savannah.gnu.org/srv/bzr/grub/branches/kbdlayouts/. I alread=
y
> did most of the necessary changes. There are still issues with
> grub-kbcomp, some USB issues (hub code,

Hi Vladimir,
what is the issue(s) with USB (hub code) ?
Could I help You with it - at least with testing ?
Regards
Ales

>  I have solution but it needs
> more testing) and some AT issues (have solution, needs testing)
> > Probably more news soon.
> >
> >  =20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


