Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NzzG8-0006Sd-52
	for mharc-grub-devel@gnu.org; Thu, 08 Apr 2010 17:27:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NzzG5-0006Qi-BW
	for grub-devel@gnu.org; Thu, 08 Apr 2010 17:27:29 -0400
Received: from [140.186.70.92] (port=44704 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NzzG3-0006P1-1s
	for grub-devel@gnu.org; Thu, 08 Apr 2010 17:27:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1NzzG1-0008BR-Cj
	for grub-devel@gnu.org; Thu, 08 Apr 2010 17:27:26 -0400
Received: from smtp-out4.iol.cz ([194.228.2.92]:55476)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1NzzG0-0008BA-V3
	for grub-devel@gnu.org; Thu, 08 Apr 2010 17:27:25 -0400
Received: from antivir6.iol.cz (unknown [192.168.30.215])
	by smtp-out4.iol.cz (Postfix) with ESMTP id 932CBCE4B6D
	for <grub-devel@gnu.org>; Thu,  8 Apr 2010 21:27:22 +0000 (UTC)
Received: from localhost (antivir6.iol.cz [127.0.0.1])
	by antivir6.iol.cz (Postfix) with ESMTP id 7F7CB720058
	for <grub-devel@gnu.org>; Thu,  8 Apr 2010 23:27:22 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir6.iol.cz ([127.0.0.1])
	by localhost (antivir6.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id eZEctTueZprV for <grub-devel@gnu.org>;
	Thu,  8 Apr 2010 23:27:22 +0200 (CEST)
Received: from port7.iol.cz (unknown [192.168.30.97])
	by antivir6.iol.cz (Postfix) with ESMTP id 60612720055
	for <grub-devel@gnu.org>; Thu,  8 Apr 2010 23:27:22 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: At4DAHvnvUtVRnXk/2dsb2JhbAAHgwuBAsNTkG2BLIJvbgQ
Received: from 228.117.broadband3.iol.cz (HELO [192.168.4.222])
	([85.70.117.228])
	by port7.iol.cz with ESMTP; 08 Apr 2010 23:27:19 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4BBCED68.3080900@gmail.com>
References: <1268605383.2839.26.camel@homenes1> <4BB657BB.60801@gmail.com>
	<1270669741.2732.129.camel@homenes1>  <4BBCED68.3080900@gmail.com>
Content-Type: text/plain; charset=utf-8
Date: Thu, 08 Apr 2010 23:27:18 +0200
Message-Id: <1270762038.2730.37.camel@homenes1>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: [Patch] [bug #26237] multiple problems with usb devices
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 08 Apr 2010 21:27:30 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> > I am not so far oriented in such kind of development, so I am asking:
> > Will You correct my patch yourself (as maintainer of code) or should =
I
> > prepare new corrected code and related patch? And against which versi=
on
> > - I noted that in meantime new official version was released...
> >  =20
> Normally we ask contributors to clean their patches themselves. But
> given the great importance of your changes I'll cleaned them up myself.
> You can find the partially cleaned version in attachment.
> I recommend using bzr trunk but USB code hasn't changed since few month=
s
> due to lack of dev time

Thanks.

> > Did You tests on OHCI/UHCI and what was the result?
> > What HW are You using for testing - some real PC or qemu ?
> >  =20
> I have a computer with integrated UHCI and OHCI+EHCI PCI card.
> Testing on it showed that your patch fixed UHCI but had no effect on
> OHCI. with OHCI grub_ohci_detect_dev always sees status =3D 0. I see th=
e
> similar behaviour when testing usb on grub-yeeloong-firmware (but not
> when chinloaded by pmon). I guess some register initialisation is missi=
ng.

I will test the usb.diff soon and than I try to more study EHCI
specification. On my PC is OHCI detected properly but I have very old
machine Toshiba Satellite 2140CDS (i586 at 450MHz) with one OHCI only
interface. I.e. it looks like problem appears only on combined OHCI-EHCI
interfaces. I have also plan to debug GRUB2 USB support on other, newer
machine with OHCI-EHCI interfaces.
I will inform You there if I will discover something interesting...

Best regards
Ales



