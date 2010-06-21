Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OQnXR-0003Ye-US
	for mharc-grub-devel@gnu.org; Mon, 21 Jun 2010 16:24:13 -0400
Received: from [140.186.70.92] (port=33762 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OQnXP-0003Xg-G9
	for grub-devel@gnu.org; Mon, 21 Jun 2010 16:24:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OQnXO-0000N3-8J
	for grub-devel@gnu.org; Mon, 21 Jun 2010 16:24:11 -0400
Received: from smtp-out3.iol.cz ([194.228.2.91]:47725)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OQnXN-0000Mg-UY
	for grub-devel@gnu.org; Mon, 21 Jun 2010 16:24:10 -0400
Received: from antivir5.iol.cz (unknown [192.168.30.212])
	by smtp-out3.iol.cz (Postfix) with ESMTP id 09E53BC9011
	for <grub-devel@gnu.org>; Mon, 21 Jun 2010 20:24:08 +0000 (UTC)
Received: from localhost (antivir5.iol.cz [127.0.0.1])
	by antivir5.iol.cz (Postfix) with ESMTP id EE5B828007
	for <grub-devel@gnu.org>; Mon, 21 Jun 2010 22:24:07 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir5.iol.cz ([127.0.0.1])
	by localhost (antivir5.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id JAT3EnLJMK9n for <grub-devel@gnu.org>;
	Mon, 21 Jun 2010 22:24:07 +0200 (CEST)
Received: from port6.iol.cz (unknown [192.168.30.96])
	by antivir5.iol.cz (Postfix) with ESMTP id CEFE428005
	for <grub-devel@gnu.org>; Mon, 21 Jun 2010 22:24:07 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: Ag4CAANnH0xVRnXk/2dsb2JhbAAHgxaBAc5JkRmBJYMGcASHGg
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port6.iol.cz with ESMTP; 21 Jun 2010 22:24:07 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <1276451277.4592.6.camel@pracovna>
References: <1268605383.2839.26.camel@homenes1> <4BB657BB.60801@gmail.com>
	<1270669741.2732.129.camel@homenes1> <4BBCED68.3080900@gmail.com>
	<1270762038.2730.37.camel@homenes1> <4BC892C3.3090507@gmail.com>
	<1271794445.4221.93.camel@pracovna>	<1274485618.18038.56.camel@pracovna>
	<4BF86523.4090509@gmail.com> <1274610426.5231.67.camel@pracovna>
	<4BF93F58.3080307@gmail.com> <1274634978.6742.13.camel@pracovna>
	<4BF9839A.2030704@gmail.com> <1274813892.18826.36.camel@pracovna>
	<1275238274.6704.21.camel@pracovna> <4C02E60A.3060407@gmail.com>
	<4C03AA29.2020807@gmail.com> <1275342853.4170.133.camel@pracovna>
	<4C0451C4.90409@gmail.com> <1275426853.4968.64.camel@pracovna>
	<4C05A579.7080106@gmail.com> <4C05C9AB.4010209@gmail.com>
	<1275507597.4401.71.camel@pracovna>  <4C06BB8D.3040300@gmail.com>
	<1276451277.4592.6.camel@pracovna>
Content-Type: text/plain; charset=utf-8
Date: Mon, 21 Jun 2010 22:24:06 +0200
Message-Id: <1277151846.14815.41.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: [RFT] Re: [Patch] [bug #26237] multiple problems with usb
	devices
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
X-List-Received-Date: Mon, 21 Jun 2010 20:24:12 -0000

Hi Vladimir,

now I have working SSH, so I committed my last work into usb branch
(commented as "Faster OHCI, USB hub support, UHCI portstatus corr.",
revision 2427).

(Sorry if it is not the right way how to cooperate - should I make
another, my own branch? Or wait first for your agreement about notified
patches? Or...?)

Best regards
Ales

> Hi Vladimir,
>=20
> one more idea:
>=20
> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> > Hello, Ale=C5=A1. Today I merged usb branch into mainline. Now I've s=
tarted
> > some work towards hotplugging and module autoloading. Currently it ju=
st
> > checks portsstatus to see newly connected devices. Touble is that if =
you
> > disconnect a device and plug a new one at its place this routine won'=
t
> > notice anything because ports are polled only when enumerating
> > usbdevices. We need a more reliable way to detect new devices. Perhap=
s
> > we should try to assign addresses to any device without address and s=
ee
> > if it responds to configuration request. If noone responds assume tha=
t
> > no devices were newly connected.
> > On Yeeloong 'usb' command lists hotplugged devices correctly but bulk
> > transfer fails with donehead=3D0.
>=20
> It can be result of bad toggling. If device does not accept
> configuration, it does not reset toggle bits in its bulk endpoints.
> But function grub_usb_set_configuration does reset of toggle bits in an=
y
> case. Perhaps function grub_usb_set_configuration should reset toggling
> only if configuration is accepted by device.
>=20
> Best regards
> Ales
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>=20


