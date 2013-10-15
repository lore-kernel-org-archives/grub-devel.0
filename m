Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VW02s-0003KO-5n
	for mharc-grub-devel@gnu.org; Tue, 15 Oct 2013 04:32:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50032)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VW02j-0003KD-Cq
	for grub-devel@gnu.org; Tue, 15 Oct 2013 04:32:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VW02c-00087d-6T
	for grub-devel@gnu.org; Tue, 15 Oct 2013 04:31:53 -0400
Received: from weald.air.saab.se ([136.163.212.3]:50072)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VW02b-00086h-T0
	for grub-devel@gnu.org; Tue, 15 Oct 2013 04:31:46 -0400
Received: from mailhub1.air.saab.se ([136.163.213.4])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id r9F8VYTG022900
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 15 Oct 2013 10:31:34 +0200
Received: from corpappl740.corp.saab.se ([136.163.101.15])
	by mailhub1.air.saab.se (8.13.8/8.13.8) with ESMTP id r9F8VAdu008010
	for <grub-devel@gnu.org>; Tue, 15 Oct 2013 10:31:10 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.152]) by
	corpappl740.corp.saab.se ([136.163.101.15]) with mapi id 14.03.0158.001;
	Tue, 15 Oct 2013 10:31:10 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: EHCI handoff & AMI BIOS EHCI Handoff support.
Thread-Topic: EHCI handoff & AMI BIOS EHCI Handoff support.
Thread-Index: Ac7IsXlpSNHNZD30RN2tf4lo7t9zOwAVw6kAAByT9fA=
Date: Tue, 15 Oct 2013 08:31:09 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F92AA10@corpappl747.corp.saab.se>
References: <BBCDB0B9B472124D9EED8CB900AA04CA1F92A97B@corpappl747.corp.saab.se>
	<525C4F7C.9000409@volny.cz>
In-Reply-To: <525C4F7C.9000409@volny.cz>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r9F8VAdu008010
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=2.593, required 5, BAYES_50 0.80,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1382430672.02852@NWTZHBrLg4nNOxBeoMA9Ag
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Tue, 15 Oct 2013 10:31:34 +0200 (CEST)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 136.163.212.3
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 15 Oct 2013 08:32:00 -0000

Ales,

This is a little bit exotic yes. :)
I have recommended the feature be turned off for machines that have this op=
tion in BIOS. Running GRUB (with EHCI module loaded), which is capable of p=
roper handover, this feature should not be turned on. I think regardless of=
 OS GRUB is booting. Since we leave the controller in OS_OWNED when booting=
, it should be safe for any OS to start using it. GRUB does not try to do h=
andback, even though I'd like such a feature. :) I have changed the code fl=
ow a bit and while it seems to help, I cannot guarantee that all BIOS code =
behaves the same. Im trying to get more information on the code from AMI. B=
ut you are right, changing this code without more information is likely to =
break more things than fixing it. Linux does not care about this case. The =
handover is quite identical as it stands now.

Regards,
Christian

> Hi Christian,
>=20
> yes, I have seen such BIOS feature somewhere some time ago.
> I think the best workaround is to disable this feature... :-) Of course, =
if you
> have installed some OS without proper support of EHCI handoff, you cannot
> do this - but, from the opposite side, do you need GRUB in this case?
> You are doing something little bit exotic, doesn't? :-) (OK, it may happe=
n e.g.
> in the case when you do some emergency/rescue boot from CD-ROM or USB
> on machine with some older OS.)
>=20
>=20
> More seriously (if I good understood your e-mail...):
>=20
> I am not sure that proposed change(s) will help. Did you try it?
> BIOS probably will not expect that the OS will "touch"/use the USBLEGSUP
> register in this case.
> There is also the question, if the USBLEGSUP ownership is really set to O=
S at
> the BIOS usage time when EHCI handoff feature is enabled.
>  From the opposite side - proposed EHCI code change(s) will probably don'=
t
> cause any harm on other "normal" machines - but, to be sure, I recommend
> to test first it on some different machines.
>=20
>=20
>  From my point of view - my guess:
> If this feature is enabled, BIOS have to detect the moment when "somebody
> else" accessed EHCI - to "unlink" BIOS from EHCI. So, I think we should f=
irst
> have to know the answer of the question: how the BIOS detects that OS
> wants to use EHCI - ?
> And, additionally - does it all BIOSes in the same way?
>=20
> Could be the OS access detection done e.g. by BIOS SMI - ? If yes, then w=
e
> probably should to do some access to EHCI register(s) first with SMI enab=
led
> and wait if happens some BIOS-itself handoff - ???
> But such code may be possibly dangerous and should be used only in relate=
d
> cases - can we reliably detect such case?
>=20
> I am afraid we cannot do anything useful if we don't have more detailed
> information about this BIOS feature. (Maybe we can try to look inside Lin=
ux
> EHCI driver if there is solved such case - ? There is lot of "quirks" - b=
ut I didn't
> mentioned something like "BIOS handoff support"
> there in past...)
>=20
> BR,
> Ales
>=20
> On 10/14/13 09:58, Melki Christian (consultant) wrote:
> > Hi.
> >
> > Im having trouble on one machine which has an AMI-BIOS with a function
> called "EHCI Handoff support". Sometimes the machine hangs in usb
> controller init.
> > Technically I think the function is meant to support OS without proper
> handoff support (windows xp pre sp2 or something). The problem is that I
> dont know how they do it.
> > USB Legacy support is meant to be disabled once OS gets EHCI control
> otherwise all hell will break loose with two drivers managing one EHCI
> controller.
> > This function (I think) makes BIOS set OS_OWNED bit and release the
> control once it thinks someone is trying to manage the controller besides
> BIOS.
> > The problem (again, I think) is that GRUB does not do anything if the
> OS_OWNED flag is set thereby sending no signal at all, relying on BIOS ge=
tting
> it right to stop playing with the controller.
> > A solution would be in EHCI initialization instead of doing:
> >
> > if (usblegsup & GRUB_EHCI_BIOS_OWNED)
> >
> > it should be:
> >
> > if (usblegsup & (GRUB_EHCI_BIOS_OWNED || GRUB_EHCI_OS_OWNED))
> >
> > because technically, GRUB is running and nothing really should matter.
> > We could even do:
> >
> > if (usblegsup) { ...}
> >
> > Because all cases are the same. We need to send a signal, no matter the
> state of the current settings.
> > The relevant part is to test the settings once the signal has been sent=
, it
> should contain GRUB_EHCI_OS_OWNED only.
> > But I think we cannot ignore to write the register even if it's already=
 set
> because of the above specified function.
> >
> > regards,
> > Christian
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

