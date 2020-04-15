Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jOkvw-0007vP-2H
	for mharc-grub-devel@gnu.org; Wed, 15 Apr 2020 12:30:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35494)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <starous@volny.cz>) id 1jOkvr-0007uR-Qr
 for grub-devel@gnu.org; Wed, 15 Apr 2020 12:30:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <starous@volny.cz>) id 1jOkvq-0002LP-2M
 for grub-devel@gnu.org; Wed, 15 Apr 2020 12:30:35 -0400
Received: from gmmr3.centrum.cz ([2a00:da80:0:502::3]:33757)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <starous@volny.cz>) id 1jOkvp-0002Kd-K5
 for grub-devel@gnu.org; Wed, 15 Apr 2020 12:30:33 -0400
Received: from gmmr-2.centrum.cz (unknown [10.255.254.33])
 by gmmr3.centrum.cz (Postfix) with ESMTP id 788D018009317
 for <grub-devel@gnu.org>; Wed, 15 Apr 2020 18:30:29 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=volny.cz; s=mail;
 t=1586968229; bh=Hq2M0IvyI5bgbWJnnD8wNCDvRcy4O3G2er9jDDyIYw4=;
 h=Date:From:To:Subject:In-Reply-To:References:From;
 b=POkhqlSr5Yh2nSb95gr1+fwUld4DCsstun4eolNrQyN+JRLBICaHpSgS+WcPAbcNJ
 9PLW7FaN8fHrjssA55skMiaqujD2rsTk1j4tUtcsG9kJw89alXlulrapgkYkoMEPSN
 j63wU9tsudXasfDInREufP4uAR4ifbtMxSWc7lFo=
Received: from out2.virusfree.cz (out2.virusfree.cz [79.133.37.42])
 by gmmr-2.centrum.cz (Postfix) with QMQP id 722705FA4
 for <grub-devel@gnu.org>; Wed, 15 Apr 2020 18:30:29 +0200 (CEST)
Received: from out2.virusfree.cz by out2.virusfree.cz
 (VF-Scanner: Clear:RC:0(46.255.225.203):SC:0(0.8/5.0):CC:0:;
 processed in 0.6 s); 15 Apr 2020 16:30:29 +0000
X-VF-Scanner-ID: 20200415163028.841734.4736.out2.virusfree.cz.0
Received: from gmmr-1.centrum.cz (46.255.225.203)
 by out2.virusfree.cz with ESMTPS (TLSv1.3, TLS_AES_256_GCM_SHA384);
 15 Apr 2020 18:30:28 +0200
Received: from gm-smtp5.centrum.cz (unknown [10.255.254.20])
 by gmmr-1.centrum.cz (Postfix) with ESMTP id A44522005A6DE
 for <grub-devel@gnu.org>; Wed, 15 Apr 2020 18:30:28 +0200 (CEST)
Received: from pracovna.jenpiliny.cz (unknown [185.199.86.34])
 by gm-smtp5.centrum.cz (Postfix) with ESMTPA id 6168684000D0
 for <grub-devel@gnu.org>; Wed, 15 Apr 2020 18:30:28 +0200 (CEST)
Date: Wed, 15 Apr 2020 18:30:23 +0200
From: =?UTF-8?B?QWxlxaE=?= Nesrsta <starous@volny.cz>
To: grub-devel@gnu.org
Subject: Re: XHCI support for grub2
Message-Id: <20200415183023.8553745daa4890b1963e4e3c@volny.cz>
In-Reply-To: <20200414182443.bhojdeajsk7imgfu@tomti.i.net-space.pl>
References: <816158c967854e65afca7b10b3cf45ad@Eltsrv03.Eltan.local>
 <20200414182443.bhojdeajsk7imgfu@tomti.i.net-space.pl>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.32; x86_64-unknown-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 2a00:da80:0:502::3
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 15 Apr 2020 16:30:38 -0000

Hi,

just note:

There was done some work mainly by Bj=C3=B8rn Forsman - but, AFAIK, it is=
 probably unfinished, see e.g. here:
https://lists.gnu.org/archive/html/grub-devel/2017-03/msg00009.html

From my point of view, the main problem is how to adapt advanced properti=
es/functions of XHCI controller to very specific GRUB USB interface subsy=
stem, which was created long, long time ago and originally was related ju=
st to UHCI controller...

Best regards,
Ales

On Tue, 14 Apr 2020 20:24:43 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> Hi,
>=20
> On Wed, Apr 08, 2020 at 12:57:50PM +0000, Wim Vervoorn wrote:
> > Hello,
> >
> > We are trying to use grub2 as a coreboot payload.
> >
> > I noticed there is no XHCI support in the current grub tree. Is this =
a
> > driver that will be added in the future or is the only way to use it
> > to either have a UEFI or SeaBIOS payload as well to provide the
> > runtime support for XHCI?
>=20
> We have not heard about any plans for adding XHCI driver into the GRUB.
> However, if somebody is willing to write it then we are happy to review
> the patches and take them.
>=20
> Daniel
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

