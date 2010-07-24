Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcjG7-0004o3-MU
	for mharc-grub-devel@gnu.org; Sat, 24 Jul 2010 14:15:39 -0400
Received: from [140.186.70.92] (port=42723 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcjG4-0004mw-5g
	for grub-devel@gnu.org; Sat, 24 Jul 2010 14:15:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OcjG3-0003Cr-2x
	for grub-devel@gnu.org; Sat, 24 Jul 2010 14:15:36 -0400
Received: from smtp-out4.iol.cz ([194.228.2.92]:51640)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OcjG2-0003Cc-L7
	for grub-devel@gnu.org; Sat, 24 Jul 2010 14:15:35 -0400
Received: from antivir6.iol.cz (unknown [192.168.30.215])
	by smtp-out4.iol.cz (Postfix) with ESMTP id 72B80CE46B3
	for <grub-devel@gnu.org>; Sat, 24 Jul 2010 18:15:33 +0000 (UTC)
Received: from localhost (antivir6.iol.cz [127.0.0.1])
	by antivir6.iol.cz (Postfix) with ESMTP id 5F6DE720055
	for <grub-devel@gnu.org>; Sat, 24 Jul 2010 20:15:33 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir6.iol.cz ([127.0.0.1])
	by localhost (antivir6.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id 9zbHtGtywRDI for <grub-devel@gnu.org>;
	Sat, 24 Jul 2010 20:15:33 +0200 (CEST)
Received: from port3.iol.cz (unknown [192.168.30.93])
	by antivir6.iol.cz (Postfix) with ESMTP id 3B7F9720058
	for <grub-devel@gnu.org>; Sat, 24 Jul 2010 20:15:33 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AjACAL/KSkxVRnXk/2dsb2JhbAAHgw2BAcp4kGGBJoMdcwQ
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port3.iol.cz with ESMTP; 24 Jul 2010 20:15:32 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4C419636.6080306@gmail.com>
References: <1277025716.4952.4.camel@pracovna> <4C28D186.5040406@gmail.com>
	<1278349907.4721.18.camel@pracovna> <4C3271CD.2010205@gmail.com>
	<1278457590.14675.35.camel@pracovna>  <4C419636.6080306@gmail.com>
Content-Type: text/plain; charset=utf-8
Date: Sat, 24 Jul 2010 20:15:31 +0200
Message-Id: <1279995332.4817.135.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: [Patch] USB hot-plugging support - usb branch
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
X-List-Received-Date: Sat, 24 Jul 2010 18:15:38 -0000

Hi Vladimir,

Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> > ...
> "statically" allocated EDs:
> >   -- number of EDs could be increased in ohci.c
> >   -- de-allocation of EDs should be added in ohci.c
> >
> >  =20
> You can have at most 255 devices on one controller. The easiest way is
> to allocate enough EDs for 255 devices

Yes, it is one of possible and simplest ways... In first try we can
increase number of EDs to approx. 255 + 1 control and 2*255 bulk EDs per
OHCI/UHCI controller. (We need one control ED and two bulk EDs per one
mass storage device plus one control zero ED for new connected device.)
I.e. currently we can simply change in ohci.c:
#define GRUB_OHCI_CTRL_EDS 256
#define GRUB_OHCI_BULK_EDS 510
and it should be enough...

But it will be better to finally implement also some ED de-allocating in
OHCI. I want to try to implement device-port information into usbdevice
structure and together with it add de-allocating of OHCI EDs - see
below.

> ...
> > There is missing handling of disconnected devices. For this we will
> need
> > to know on which port which device is attached - it is currently not
> > known
> But it can be easily stored in usbdevice structure.

I have similar idea, do you mean this structure ?

usb.h: struct grub_usb_device

(I am thinking how to simply implement recursive structure of USB bus -
root hub, hubs, devices on hubs at any level... Exists some similar
problems/structures somewhere in GRUB (to use the same or similar
implementation or, at least, to be inspired) ?)

But as I wrote in another today's e-mail to jonatan perry, I will
probably too busy in next weeks/months, so it may take some longer
time... ( BTW - What do you mean about EHCI driver and its priority in
GRUB development ? But it is probably theme for another mail thread...)

Regards
Ales


