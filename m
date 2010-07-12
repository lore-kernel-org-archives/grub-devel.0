Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OYHCU-0001f5-UV
	for mharc-grub-devel@gnu.org; Mon, 12 Jul 2010 07:29:30 -0400
Received: from [140.186.70.92] (port=45371 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OYHCR-0001ey-Hx
	for grub-devel@gnu.org; Mon, 12 Jul 2010 07:29:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jonatan44@gmail.com>) id 1OYHCP-000555-PF
	for grub-devel@gnu.org; Mon, 12 Jul 2010 07:29:27 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:38166)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <jonatan44@gmail.com>) id 1OYHCP-00054v-C0
	for grub-devel@gnu.org; Mon, 12 Jul 2010 07:29:25 -0400
Received: by wyj26 with SMTP id 26so3665472wyj.0
	for <grub-devel@gnu.org>; Mon, 12 Jul 2010 04:29:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=p2lijTcwLLvWSuzlGn+8GY9sWHKKASglCs4DziqtgnI=;
	b=qqQniwCDtz9twDhq0AXi72s6Sy1t6J/1/PdEBPUouXfwso6kzuYu3FbQAJO9BTqfoN
	XrujDc5DQHX/MpyihAsKZ3ErOavn68noTyVmX9vTC55Qrm6LpCE/Z4XSAFtFbgzdgyDC
	3vS8CKDAR6cQwYqgz/IZDENY6JAYpC6X4+N8g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=dP+K1l3jHp+9BVpg2L1hw2TgYhTe3QmcR1i+EggccSBRJPIUClWUPaTeAVjzivGoUn
	CYdyFu22woXRiYjoKXlci+u27if96z2s3w/L2DtNvP7gDFshiPO0Wu+Bz3uqqZpp5/VI
	7vHK7QBbGPwXFtYsxfzK2K6/dNfIjY36NC5Yk=
MIME-Version: 1.0
Received: by 10.216.79.69 with SMTP id h47mr3416026wee.68.1278934163577; Mon, 
	12 Jul 2010 04:29:23 -0700 (PDT)
Received: by 10.216.21.213 with HTTP; Mon, 12 Jul 2010 04:29:23 -0700 (PDT)
In-Reply-To: <AANLkTikqCyoC25wUWw3IaLxNiyMkHfqg1cs9KPh6an8a@mail.gmail.com>
References: <AANLkTinNa5Z14lEDVGlQzrQErNNrfD1saC_KBELung2q@mail.gmail.com>
	<4C2E1FCA.2000300@gmail.com> <1278350082.4721.23.camel@pracovna>
	<AANLkTin2uxCW8DljqN4VzXER9jzvzelf_gECviyGPprF@mail.gmail.com>
	<1278359918.4721.131.camel@pracovna>
	<AANLkTikqCyoC25wUWw3IaLxNiyMkHfqg1cs9KPh6an8a@mail.gmail.com>
Date: Mon, 12 Jul 2010 13:29:23 +0200
Message-ID: <AANLkTikjgeEWMbcdmxFM6MU7blFf9H_Xm1T0qEpUxd6L@mail.gmail.com>
From: jonatan perry <jonatan44@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0ce0cda682da8a048b2f10fb
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: USB Driver uhci.c legacy mode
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
X-List-Received-Date: Mon, 12 Jul 2010 11:29:29 -0000

--000e0ce0cda682da8a048b2f10fb
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

i have another question regarding grub usb ehci support - is such support
under development? is such support are planned to be? what is the current
status?

thanks.

On Sat, Jul 10, 2010 at 7:18 AM, jonatan perry <jonatan44@gmail.com> wrote:

> hello ales,
> thank you so much for you detailed answers!
> how would i surely know that grub usb driver would not work on this
> platform?
>
>
>
> On Mon, Jul 5, 2010 at 10:58 PM, Ale=C5=A1 Nesrsta <starous@volny.cz> wro=
te:
>
>> jonatan perry wrote:
>> > Hello Ales,
>> > Unfortunately, the discussed platform (Lenovo t410 laptop) includes no
>> > UHCI controller along with the EHCI, as well no BIOS USB 1.0 (UHCI)
>> > legacy support.
>> > as I understand from the EHCI specs there are several legacy
>> > registers, named USBLEGSUP and USBLEGCTLSTS, can I assists those
>> > registers in order to achieve legacy support?
>> > I didn't found any source code examples nor additional documentation
>> > regarding those registers.
>> >
>> > any help would be most welcome.
>>
>> Hi,
>>
>> in this case it looks like You unfortunately cannot use USB devices with
>> GRUB2 because GRUB2 does not support EHCI controllers yet.
>>
>> Short and simplified overview - to clarify some things/words/terms:
>>
>> - GRUB2 currently supports OHCI and UHCI USB controllers only (these
>> controllers support USB 1.1 devices only - "low speed" and "full
>> speed").
>>
>> - EHCI is another kind of USB controller than UHCI or OHCI - it supports
>> USB 2.0 devices only ("high speed"). Unfortunately, GRUB2 currently does
>> not have driver module for EHCI.
>>
>> - According to UHCI/OHCI/EHCI specification, "legacy support" means HW
>> emulation of USB mouse&keyboard as PS/2 devices. I.e., USB mouse or
>> keyboard looks like connected via PS/2 port. It is useful for BIOS,
>> bootloaders and some other software (like old DOS) which does not have
>> its own USB support.
>>
>> - Some BIOSes (for example on my computer...) mean by "legacy support"
>> also booting from USB. In this case is connected USB disk "emulated" as
>> HD (or FD) by BIOS. Such kind of booting should work also with GRUB2 and
>> You don't need to use uhci/ohci module.
>>
>> - "Legacy support" DOES NOT (or, better, should not) mean support of
>> USB1.1 devices, i.e., You cannot "switch" EHCI to UHCI (or OHCI) via
>> "legacy support". The only one possible way is to add EHCI support into
>> GRUB2 (new driver module).
>>
>> - USB 2.0 devices (USB disks etc.) are mostly backwards compatible, i.e.
>> they are working also when connected to OHCI/UHCI controllers.
>>
>> Regards
>> Ales
>>
>> >
>> > On Mon, Jul 5, 2010 at 8:14 PM, Ale=C5=A1 Nesrsta <starous@volny.cz> w=
rote:
>> >         > On 07/02/2010 12:30 PM, jonatan perry wrote:
>> >         > > Hi all,
>> >         > > I am using grub2 uhci.c usb driver for testing new
>> >         hardware, on some
>> >         > > occuisions the UHCI signature test fails (can be found on
>> >         the PCI
>> >         > > iteration routine), the driver thest if the controller
>> >         founded by PCI
>> >         > > has a signature as uhci should have (0x0c0300), on some of
>> >         my new
>> >         > > hardwares the signature is as EHCI (usb 2.0) means
>> >         0x0c0302, if i
>> >         > > change the signature that the driver searches the rest of
>> >         the driver
>> >         > > fails, probably because i need to activate a legacy bit in
>> >         the
>> >         > > configuration register in the EHCI Controller.
>> >         > EHCI is never alone. It must always have a companion
>> >         controller (UHCI or
>> >         > OHCI). Also be sure to use either bzr trunk or usb branch.
>> >
>> >
>> >         Note:
>> >         Unfortunately, according to specification, EHCI can be
>> >         installed alone
>> >         (without companion UHCI or OHCI controller(s)) but it is
>> >         probably very
>> >         rare computer HW configuration.
>> >         Try command "lspci" in Linux and search for lines with "USB
>> >         Controller"
>> >         - if You will find EHCI only, You really have "EHCI only"
>> >         computer.
>> >         But You can have some bad BIOS setting (You should enable USB
>> >         1.1
>> >         controller(s) in BIOS.).
>> >
>> >
>> >         > > i have searched EHCI Specs for legacy mode and could not
>> >         understand
>> >         > > how to configure legacy mode... and i hope some of you guy
>> >         could help me.
>> >         > >
>> >         > > thanks!
>> >         > >
>> >         > >
>> >         > > _______________________________________________
>> >         > > Grub-devel mailing list
>> >         > > Grub-devel@gnu.org
>> >         > > http://lists.gnu.org/mailman/listinfo/grub-devel
>> >         > >
>> >         >
>> >         >
>> >         > _______________________________________________
>> >         > Grub-devel mailing list
>> >         > Grub-devel@gnu.org
>> >         > http://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>> >
>> >         _______________________________________________
>> >         Grub-devel mailing list
>> >         Grub-devel@gnu.org
>> >         http://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>> >
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>

--000e0ce0cda682da8a048b2f10fb
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">i have another question regarding grub usb ehci support - =
is such support under development? is such support are planned to be? what =
is the current status?<br><br>thanks.<br><br><div class=3D"gmail_quote">On =
Sat, Jul 10, 2010 at 7:18 AM, jonatan perry <span dir=3D"ltr">&lt;<a href=
=3D"mailto:jonatan44@gmail.com">jonatan44@gmail.com</a>&gt;</span> wrote:<b=
r>
<blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; borde=
r-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;"><div dir=3D"ltr">=
hello ales,<br>thank you so much for you detailed answers!<br>how would i s=
urely know that grub usb driver would not work on this platform?<div>
<div></div><div class=3D"h5"><br><br><br><div class=3D"gmail_quote">On Mon,=
 Jul 5, 2010 at 10:58 PM, Ale=C5=A1 Nesrsta <span dir=3D"ltr">&lt;<a href=
=3D"mailto:starous@volny.cz" target=3D"_blank">starous@volny.cz</a>&gt;</sp=
an> wrote:<br>


<blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; borde=
r-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;"><div>jonatan perr=
y wrote:<br>
&gt; Hello Ales,<br>
&gt; Unfortunately, the discussed platform (Lenovo t410 laptop) includes no=
<br>
&gt; UHCI controller along with the EHCI, as well no BIOS USB 1.0 (UHCI)<br=
>
&gt; legacy support.<br>
&gt; as I understand from the EHCI specs there are several legacy<br>
&gt; registers, named USBLEGSUP and USBLEGCTLSTS, can I assists those<br>
&gt; registers in order to achieve legacy support?<br>
&gt; I didn&#39;t found any source code examples nor additional documentati=
on<br>
&gt; regarding those registers.<br>
&gt;<br>
&gt; any help would be most welcome.<br>
<br>
</div>Hi,<br>
<br>
in this case it looks like You unfortunately cannot use USB devices with<br=
>
GRUB2 because GRUB2 does not support EHCI controllers yet.<br>
<br>
Short and simplified overview - to clarify some things/words/terms:<br>
<br>
- GRUB2 currently supports OHCI and UHCI USB controllers only (these<br>
controllers support USB 1.1 devices only - &quot;low speed&quot; and &quot;=
full<br>
speed&quot;).<br>
<br>
- EHCI is another kind of USB controller than UHCI or OHCI - it supports<br=
>
USB 2.0 devices only (&quot;high speed&quot;). Unfortunately, GRUB2 current=
ly does<br>
not have driver module for EHCI.<br>
<br>
- According to UHCI/OHCI/EHCI specification, &quot;legacy support&quot; mea=
ns HW<br>
emulation of USB mouse&amp;keyboard as PS/2 devices. I.e., USB mouse or<br>
keyboard looks like connected via PS/2 port. It is useful for BIOS,<br>
bootloaders and some other software (like old DOS) which does not have<br>
its own USB support.<br>
<br>
- Some BIOSes (for example on my computer...) mean by &quot;legacy support&=
quot;<br>
also booting from USB. In this case is connected USB disk &quot;emulated&qu=
ot; as<br>
HD (or FD) by BIOS. Such kind of booting should work also with GRUB2 and<br=
>
You don&#39;t need to use uhci/ohci module.<br>
<br>
- &quot;Legacy support&quot; DOES NOT (or, better, should not) mean support=
 of<br>
USB1.1 devices, i.e., You cannot &quot;switch&quot; EHCI to UHCI (or OHCI) =
via<br>
&quot;legacy support&quot;. The only one possible way is to add EHCI suppor=
t into<br>
GRUB2 (new driver module).<br>
<br>
- USB 2.0 devices (USB disks etc.) are mostly backwards compatible, i.e.<br=
>
they are working also when connected to OHCI/UHCI controllers.<br>
<br>
Regards<br>
Ales<br>
<div><div></div><div><br>
&gt;<br>
&gt; On Mon, Jul 5, 2010 at 8:14 PM, Ale=C5=A1 Nesrsta &lt;<a href=3D"mailt=
o:starous@volny.cz" target=3D"_blank">starous@volny.cz</a>&gt; wrote:<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; On 07/02/2010 12:30 PM, jonatan perry=
 wrote:<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; Hi all,<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; I am using grub2 uhci.c usb driv=
er for testing new<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 hardware, on some<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; occuisions the UHCI signature te=
st fails (can be found on<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 the PCI<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; iteration routine), the driver t=
hest if the controller<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 founded by PCI<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; has a signature as uhci should h=
ave (0x0c0300), on some of<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 my new<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; hardwares the signature is as EH=
CI (usb 2.0) means<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x0c0302, if i<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; change the signature that the dr=
iver searches the rest of<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 the driver<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; fails, probably because i need t=
o activate a legacy bit in<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 the<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; configuration register in the EH=
CI Controller.<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; EHCI is never alone. It must always h=
ave a companion<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 controller (UHCI or<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; OHCI). Also be sure to use either bzr=
 trunk or usb branch.<br>
&gt;<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 Note:<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 Unfortunately, according to specification,=
 EHCI can be<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 installed alone<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 (without companion UHCI or OHCI controller=
(s)) but it is<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 probably very<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 rare computer HW configuration.<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 Try command &quot;lspci&quot; in Linux and=
 search for lines with &quot;USB<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 Controller&quot;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 - if You will find EHCI only, You really h=
ave &quot;EHCI only&quot;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 computer.<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 But You can have some bad BIOS setting (Yo=
u should enable USB<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 1.1<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 controller(s) in BIOS.).<br>
&gt;<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; i have searched EHCI Specs for l=
egacy mode and could not<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 understand<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; how to configure legacy mode... =
and i hope some of you guy<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 could help me.<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; thanks!<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; ________________________________=
_______________<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; Grub-devel mailing list<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; <a href=3D"mailto:Grub-devel@gnu=
.org" target=3D"_blank">Grub-devel@gnu.org</a><br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt; <a href=3D"http://lists.gnu.org/=
mailman/listinfo/grub-devel" target=3D"_blank">http://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; &gt;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; _____________________________________=
__________<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; Grub-devel mailing list<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; <a href=3D"mailto:Grub-devel@gnu.org"=
 target=3D"_blank">Grub-devel@gnu.org</a><br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; <a href=3D"http://lists.gnu.org/mailm=
an/listinfo/grub-devel" target=3D"_blank">http://lists.gnu.org/mailman/list=
info/grub-devel</a><br>
&gt;<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 __________________________________________=
_____<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 Grub-devel mailing list<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:Grub-devel@gnu.org" targ=
et=3D"_blank">Grub-devel@gnu.org</a><br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"http://lists.gnu.org/mailman/li=
stinfo/grub-devel" target=3D"_blank">http://lists.gnu.org/mailman/listinfo/=
grub-devel</a><br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br></div></div></div>
</blockquote></div><br></div>

--000e0ce0cda682da8a048b2f10fb--

