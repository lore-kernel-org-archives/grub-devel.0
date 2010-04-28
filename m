Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O72Va-0004zR-Rg
	for mharc-grub-devel@gnu.org; Wed, 28 Apr 2010 04:20:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O72VY-0004y6-Tr
	for grub-devel@gnu.org; Wed, 28 Apr 2010 04:20:37 -0400
Received: from [140.186.70.92] (port=55958 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O72VW-0004wU-5j
	for grub-devel@gnu.org; Wed, 28 Apr 2010 04:20:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1O72VV-0004nZ-2B
	for grub-devel@gnu.org; Wed, 28 Apr 2010 04:20:34 -0400
Received: from smtp-out4.iol.cz ([194.228.2.92]:34431)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1O72VU-0004nM-JW
	for grub-devel@gnu.org; Wed, 28 Apr 2010 04:20:33 -0400
Received: from antivir6.iol.cz (unknown [192.168.30.215])
	by smtp-out4.iol.cz (Postfix) with ESMTP id 55894CE4F46
	for <grub-devel@gnu.org>; Wed, 28 Apr 2010 08:20:30 +0000 (UTC)
Received: from localhost (antivir6.iol.cz [127.0.0.1])
	by antivir6.iol.cz (Postfix) with ESMTP id 210C3720058
	for <grub-devel@gnu.org>; Wed, 28 Apr 2010 10:20:30 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir6.iol.cz ([127.0.0.1])
	by localhost (antivir6.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id mPPa-smmPs5U for <grub-devel@gnu.org>;
	Wed, 28 Apr 2010 10:20:29 +0200 (CEST)
Received: from port4.iol.cz (unknown [192.168.30.94])
	by antivir6.iol.cz (Postfix) with ESMTP id 80AAC72006C
	for <grub-devel@gnu.org>; Wed, 28 Apr 2010 10:20:28 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: ApEGAMuM10tVRnXk/2dsb2JhbACDFoEChFiUaa0AkTeBJYJ8bQQ
Received: from 228.117.broadband3.iol.cz (HELO pracovna) ([85.70.117.228])
	by port4.iol.cz with ESMTP; 28 Apr 2010 10:20:20 +0200
Message-ID: <5E5E52BFA90345D3AFD840B586167C96@pracovna>
From: =?UTF-8?Q?Ale=C5=A1_Nesrsta?= <starous@volny.cz>
To: "The development of GNU GRUB" <grub-devel@gnu.org>
References: <1268605383.2839.26.camel@homenes1><4BB657BB.60801@gmail.com>	<1270669741.2732.129.camel@homenes1><4BBCED68.3080900@gmail.com>	<1270762038.2730.37.camel@homenes1><4BC892C3.3090507@gmail.com>
	<1271794445.4221.93.camel@pracovna> <4BD34B76.9010202@gmail.com>
Date: Wed, 28 Apr 2010 10:20:19 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="UTF-8"; reply-type=original
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook Express 6.00.2900.5843
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.5579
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
X-List-Received-Date: Wed, 28 Apr 2010 08:20:37 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> Problem is that if firmware didn't set this register correctly we'll
> have problems with it. Additionaly the advantage of always using the
> same values is to avoid having different behaviour on different chipset=
s
> which is a plus from debugging perspective.
> ...
> But I doubt it's a case for OHCI expansion card if BIOS fails to execut=
e
> option ROM.
I agree, it will be better if FSMPS value will be set by GRUB itself beca=
use
on some platforms or add-on cards etc. it is high possibility that FSMPS=20
will be
bad / not set.

>> Additionally, specification says that bit 31 (FIT) should be set to on=
e
>> if any change of FRAME_INTERVAL occurs - but I think it is necessary
>> only if OHCI is in operational state - which is not in our case.
> It can be done. Thanks.
As I wrote, it is most probably not our case, (GRUB is setting controller
in STOP state and nobody takes care about immediate impact of such settin=
g,
there are delays between set of FRAME_INTERVAL register and real
start of first communication transaction) so don't hurry with such=20
change...:-)
(Because if you set FIT bit, you should also wait for FRT bit in register
FRAME_REMAINING to be set by OHCI controller as the reaction.
But it should happen in next start of frame, i.e. max. after 1ms.)

>> I tested your patch usb.diff from previous e-mail - it works fine.
> Thanks. When legal part will be done I'll apply it to trunk.
>
Mr. Donald R. Robertson wrote:
> Hello,
>
> I'm not sure what that error is. I received your request and am mailing
> your assignment form. If you are employed to do programming, then pleas=
e
> have your employer fill out that disclaimer form found in the previous
> message I just sent.
So, I am awaiting the mail... Till now it is not there (after approx. one=
=20
week.).
I expect it can be normal post delay (as it is little bit far from USA to=
=20
us...
And, additionally, there was the problem with Eyjafjallaj=C3=B6kull volca=
no...).

>   ...
> I think the real problem are channels. I have suspicion that only first
> channel of UHCI works. Another possible problem are the legacy support
> bits in EHCI controller.
It looks like good idea. I also told myself that I have to first discover=
=20
how are
GRUB modules usb and usbms working with USB ports of USB controller,
how are they looking for connected USB mass storage device.
So I try first to more study actual related source code.

Another source of problem could be not only legacy support itself but
EHCI set up made by BIOS. If I good understood leading part of EHCI
specification, if EHCI is enabled - working, all USB 2.0 capable devices
are not "seen" on UHCI/OHCI but on EHCI only. So, if BIOS enables EHCI
to be working, none USB mass storage device will be reported on UHCI
or OHCI ports. And all USB mass storage that I have are USB 2.0
capable...
If it is in this way, I don't see any simple way how to avoid it (maybe=20
except
disabling USB 2.0 support in BIOS if it is possible).
But maybe it is my misunderstanding only.

(If you will be find something sooner than me, inform me, please,
thanks in advance.)

Best regards
Ales



