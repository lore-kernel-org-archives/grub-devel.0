Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OWBnn-0006sM-EI
	for mharc-grub-devel@gnu.org; Tue, 06 Jul 2010 13:19:23 -0400
Received: from [140.186.70.92] (port=40457 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OWBnh-0006nE-Js
	for grub-devel@gnu.org; Tue, 06 Jul 2010 13:19:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OWBne-0000mz-P6
	for grub-devel@gnu.org; Tue, 06 Jul 2010 13:19:17 -0400
Received: from smtp-out3.iol.cz ([194.228.2.91]:34965)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OWBne-0000mY-9q
	for grub-devel@gnu.org; Tue, 06 Jul 2010 13:19:14 -0400
Received: from antivir5.iol.cz (unknown [192.168.30.212])
	by smtp-out3.iol.cz (Postfix) with ESMTP id E23ECBC949A
	for <grub-devel@gnu.org>; Tue,  6 Jul 2010 17:19:02 +0000 (UTC)
Received: from localhost (antivir5.iol.cz [127.0.0.1])
	by antivir5.iol.cz (Postfix) with ESMTP id D09E11E8031
	for <grub-devel@gnu.org>; Tue,  6 Jul 2010 19:19:02 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir5.iol.cz ([127.0.0.1])
	by localhost (antivir5.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id v4nTtqL0p42F for <grub-devel@gnu.org>;
	Tue,  6 Jul 2010 19:19:02 +0200 (CEST)
Received: from port2.iol.cz (unknown [192.168.30.92])
	by antivir5.iol.cz (Postfix) with ESMTP id A97F31E802F
	for <grub-devel@gnu.org>; Tue,  6 Jul 2010 19:19:02 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AlMEANoCM0xVRnXk/2dsb2JhbAAHgxaBAc1AkSWBKYMKcgSHZA
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port2.iol.cz with ESMTP; 06 Jul 2010 19:19:01 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4C327163.5000308@gmail.com>
References: <1277025782.4952.6.camel@pracovna> <4C250757.9030207@gmail.com>
	<1277503421.4714.39.camel@pracovna> <4C28D240.3000401@gmail.com>
	<1278349926.4721.20.camel@pracovna>  <4C327163.5000308@gmail.com>
Content-Type: text/plain; charset=UTF-8
Date: Tue, 06 Jul 2010 19:19:00 +0200
Message-Id: <1278436741.4618.58.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: [Patch] USB UHCI portstatus correction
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
X-List-Received-Date: Tue, 06 Jul 2010 17:19:22 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko :
> On 07/05/2010 07:12 PM, Ale=C5=A1 Nesrsta wrote:
> > Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> >  =20
> >> On 06/26/2010 12:03 AM, Ale=C5=A1 Nesrsta wrote:
> >>    =20
> >>> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> >>>  =20
> >>>      =20
> >>>> On 06/20/2010 11:23 AM, Ale=C5=A1 Nesrsta wrote:
> >>>>    =20
> >>>>        =20
> >>>>> Hi,
> >>>>>
> >>>>> I found some mistake in uhci.c in grub_uhci_portstatus when enabl=
e=3D0.
> >>>>> There is proposal of correction.
> >>>>>
> >>>>> Without correction portstatus reported false timeout when enable=3D=
0
> >>>>> because it is waiting for reset to be done but none is performed.=
..
> >>>>>
> >>>>>  =20
> >>>>>      =20
> >>>>>          =20
> >>>> This patch seems to change much more that you say. In particular
> >>>> enable=3D0 is a request to disable port and you seem to always ena=
ble it.
> >>>> This is likely to break other code.
> >>>>    =20
> >>>>        =20
> >>> Hi,
> >>> You are right according to some possible side-effects. But the line=
s
> >>> ...
> >>> if (!enable) /* We don't need reset port */
> >>>     {
> >>>       /* Disable the port.  */
> >>>       grub_uhci_writereg16 (u, reg, 0 << 2);
> >>> ...
> >>> should disable the port as the bit "Port Enable" is reset.
> >>>
> >>> Port reset should be not necessary when disabling port - according =
to
> >>> USB specification, reset of port should be done only to enable port=
 and
> >>> mainly to bring newly connected device to "Default" state (i.e. to =
state
> >>> when device accepts communication via address 0).
> >>>
> >>> Of course:
> >>> - I can be wrong
> >>> - it should be tested according to some side-effect
> >>>
> >>> But in original code is real bug - if this function is called with
> >>> enable=3D0, it reports false timeout as it is waiting for bit which=
 will
> >>> never set in this case.
> >>> This bug should be corrected in some way.
> >>>
> >>>  =20
> >>>      =20
> >> I have nothing against that change. I was mainly referring to:
> >>
> >> -  grub_uhci_writereg16 (u, reg, enable << 9);
> >> +  grub_uhci_writereg16 (u, reg, 1 << 9);
> >> Which seems to always enable the port.
> >>
> >>    =20
> > OK, I committed it into trunk as rev. 2522.
> > Regards, Ales
> >
> >  =20
> I'm about to revert your patch. I never approved the patch as whole. I
> think you misunderstood me. When I approve patch I explicitly say "Go
> ahead for mainline" or "Go ahead for experimental". In this case I
> explicitly don't understand why you change (enable << 9) to (1 << 9).
> Could you explain this?

Sorry about misunderstanding.

No problem to explain it - simply, this part code was changed only to
prevent misunderstanding... :-)


If "enable" is FALSE, then no reset of USB port is requested/necessary
and code goes via this way:
...
if (!enable) /* We don't need reset port */
    {
      /* Disable the port.  */
 ...
     return GRUB_ERR_NONE;
    }
I.e., Port Enable bit is cleared (and all another bits except WRC
bits... - it should be not relevant in case of port disabling).

If "enable" is TRUE, it is necessary to do port reset, i.e. it is
executed this code:
...
  /* Reset the port.  */
  grub_uhci_writereg16 (u, reg, 1 << 9);
...
  return GRUB_ERR_NONE;
}
But when this part of code is executed, "enable" is (should be..) always
TRUE, so why to use "enable" instead of 1...? It can be confusing...


Note 1:
In both cases (set or reset of Port Enable bit) is made some waiting -
it is because specification says: "Note that the bit status does not
change until the port state actually changes and that there may be a
delay in disabling or enabling a port if there is a transaction
currently in progress on the USB".


Note 2:
As I wrote, this patch corrects the problem when function
grub_uhci_portstatus is called with enable=3DFALSE.
What is maybe interesting, in "trunk" this function is never called with
enable=3DFALSE, it is called only from this part of usbhub.c
(grub_usb_root_hub):
...
 for (i =3D 0; i < ports; i++)
    {
      grub_usb_speed_t speed =3D controller->dev->detect_dev (controller,
i);

      if (speed !=3D GRUB_USB_SPEED_NONE)
	{
	  grub_usb_device_t dev;

	  /* Enable the port.  */
	  err =3D controller->dev->portstatus (controller, i, 1);
	  if (err)
	    continue;

	  /* Enable the port and create a device.  */
	  dev =3D grub_usb_hub_add_dev (controller, speed);
	  if (! dev)
	    continue;

	  /* If the device is a Hub, scan it for more devices.  */
	  if (dev->descdev.class =3D=3D 0x09)
	    grub_usb_add_hub (dev);
	}
    }
...

In "usb" branch looks the same function differently:
It calls new function "attach_root_port" which contains:
...
  /* Disable the port. XXX: Why? */
  err =3D controller->dev->portstatus (controller, portno, 0);
  if (err)
    return;

  /* Enable the port.  */
  err =3D controller->dev->portstatus (controller, portno, 1);
  if (err)
    return;

  /* Enable the port and create a device.  */
  dev =3D grub_usb_hub_add_dev (controller, speed);
  if (! dev)
    return;
...
I.e. this functions first disables the port (I don't know why - as I
wrote in text below from previous e-mail... - could it be some unwanted
rest of some experiments?) and this causes timeout problem which is
corrected in my patch.


Feel free to revert this patch or modify it as necessary...

Regards
Ales

> >>    =20
> >>> There is also question, why does the function attach_root_port (in
> >>> usbhub.c) disable and enable of port before initialize connected
> >>> device ?
> >>> Reset & enable of port (if new device is connected) should be enoug=
h,
> >>> because, according to USB specification:
> >>> - hub should automatically disable the port if device is disconnect=
ed or
> >>> port is not powered
> >>> - ports should be disabled by hub after power-up of hub
> >>> But maybe there are some special cases or buggy hubs/devices which =
needs
> >>> such behavior (?) - I don't know, so I didn't touch this part of co=
de.
> >>>
> >>>  =20
> >>>      =20
> >> It's the right strategy: if it doesn't bug and unlikely to, leave it=
 alone.
> >>    =20
> >>> Best regards
> >>> Ales
> >>>
> >>>  =20
> >>>      =20
> >>>>> Best regards
> >>>>> Ales
> >>>>>  =20
> >>>>>
> >>>>>
> >>>>> _______________________________________________
> >>>>> Grub-devel mailing list
> >>>>> Grub-devel@gnu.org
> >>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
> >>>>>  =20
> >>>>>      =20
> >>>>>          =20
> >>>> _______________________________________________
> >>>> Grub-devel mailing list
> >>>> Grub-devel@gnu.org
> >>>> http://lists.gnu.org/mailman/listinfo/grub-devel
> >>>>    =20
> >>>>        =20
> >>> _______________________________________________
> >>> Grub-devel mailing list
> >>> Grub-devel@gnu.org
> >>> http://lists.gnu.org/mailman/listinfo/grub-devel
> >>>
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


