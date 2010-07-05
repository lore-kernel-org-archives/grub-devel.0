Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OVqZM-0000kT-5h
	for mharc-grub-devel@gnu.org; Mon, 05 Jul 2010 14:39:04 -0400
Received: from [140.186.70.92] (port=42429 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OVqZG-0000hB-L8
	for grub-devel@gnu.org; Mon, 05 Jul 2010 14:39:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jonatan44@gmail.com>) id 1OVqZ9-0000bK-S3
	for grub-devel@gnu.org; Mon, 05 Jul 2010 14:38:53 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:42671)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <jonatan44@gmail.com>) id 1OVqZ9-0000b5-HZ
	for grub-devel@gnu.org; Mon, 05 Jul 2010 14:38:51 -0400
Received: by fxm17 with SMTP id 17so4494403fxm.0
	for <grub-devel@gnu.org>; Mon, 05 Jul 2010 11:38:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=GeEGZq8S5CFvE2rdxZ7ZxRUXoPwRdQUw7/347sTaMWM=;
	b=LFiky6PWaw0wASthPDePPXnMXkxIMDqSFbyUS9FUQZPhLLR0vod/6K1p8wDhlYwjOT
	8nL8M2txONRLFpJbS46Ckm/JuLrRdCOL6GhrVpiTFFcpTgiJvUQsW7TqalBWdEZL+2LP
	YkM+q9Bd+5OYALZoIRveedVEOwvwU0rAwv42k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=sVZuhfXSaNKSty/SemmKkur8RGXMqpsjLOHRFaBTBMFAk7SMTspCpr4OVtNZA9CPiG
	ip6EvuI0wN38SfTMA1pgKg0RfmmPjBz+UwOKEXp2uF3TN9bk42vG2OhLgQiWnSsFX4vO
	JaJHR+m+orz7kyCl4q2ia49Nnl8YdKWQtH3z8=
MIME-Version: 1.0
Received: by 10.239.137.207 with SMTP id m15mr219307hbm.141.1278355129383; 
	Mon, 05 Jul 2010 11:38:49 -0700 (PDT)
Received: by 10.239.169.7 with HTTP; Mon, 5 Jul 2010 11:38:49 -0700 (PDT)
In-Reply-To: <1278350082.4721.23.camel@pracovna>
References: <AANLkTinNa5Z14lEDVGlQzrQErNNrfD1saC_KBELung2q@mail.gmail.com>
	<4C2E1FCA.2000300@gmail.com> <1278350082.4721.23.camel@pracovna>
Date: Mon, 5 Jul 2010 21:38:49 +0300
Message-ID: <AANLkTin2uxCW8DljqN4VzXER9jzvzelf_gECviyGPprF@mail.gmail.com>
From: jonatan perry <jonatan44@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001485f5b11e623bac048aa83f51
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
X-List-Received-Date: Mon, 05 Jul 2010 18:39:01 -0000

--001485f5b11e623bac048aa83f51
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello Ales,
Unfortunately, the discussed platform (Lenovo t410 laptop) includes no UHCI
controller along with the EHCI, as well no BIOS USB 1.0 (UHCI) legacy
support.
as I understand from the EHCI specs there are several legacy registers,
named USBLEGSUP and USBLEGCTLSTS, can I assists those registers in order to
achieve legacy support?
I didn't found any source code examples nor additional documentation
regarding those registers.

any help would be most welcome.

On Mon, Jul 5, 2010 at 8:14 PM, Ale=C5=A1 Nesrsta <starous@volny.cz> wrote:

> > On 07/02/2010 12:30 PM, jonatan perry wrote:
> > > Hi all,
> > > I am using grub2 uhci.c usb driver for testing new hardware, on some
> > > occuisions the UHCI signature test fails (can be found on the PCI
> > > iteration routine), the driver thest if the controller founded by PCI
> > > has a signature as uhci should have (0x0c0300), on some of my new
> > > hardwares the signature is as EHCI (usb 2.0) means 0x0c0302, if i
> > > change the signature that the driver searches the rest of the driver
> > > fails, probably because i need to activate a legacy bit in the
> > > configuration register in the EHCI Controller.
> > EHCI is never alone. It must always have a companion controller (UHCI o=
r
> > OHCI). Also be sure to use either bzr trunk or usb branch.
>
> Note:
> Unfortunately, according to specification, EHCI can be installed alone
> (without companion UHCI or OHCI controller(s)) but it is probably very
> rare computer HW configuration.
> Try command "lspci" in Linux and search for lines with "USB Controller"
> - if You will find EHCI only, You really have "EHCI only" computer.
> But You can have some bad BIOS setting (You should enable USB 1.1
> controller(s) in BIOS.).
>
> > > i have searched EHCI Specs for legacy mode and could not understand
> > > how to configure legacy mode... and i hope some of you guy could help
> me.
> > >
> > > thanks!
> > >
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > http://lists.gnu.org/mailman/listinfo/grub-devel
> > >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--001485f5b11e623bac048aa83f51
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello Ales,<br>Unfortunately, the discussed platform (Leno=
vo t410 laptop) includes no UHCI controller along with the EHCI, as well no=
 BIOS USB 1.0 (UHCI) legacy support.<br>as I understand from the EHCI specs=
 there are several legacy registers, named USBLEGSUP and USBLEGCTLSTS, can =
I assists those registers in order to achieve legacy support?<br>
I didn&#39;t found any source code examples nor additional documentation re=
garding those registers.<br><br>any help would be most welcome.<br><br><div=
 class=3D"gmail_quote">On Mon, Jul 5, 2010 at 8:14 PM, Ale=C5=A1 Nesrsta <s=
pan dir=3D"ltr">&lt;<a href=3D"mailto:starous@volny.cz">starous@volny.cz</a=
>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; borde=
r-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;"><div class=3D"im"=
>&gt; On 07/02/2010 12:30 PM, jonatan perry wrote:<br>
&gt; &gt; Hi all,<br>
&gt; &gt; I am using grub2 uhci.c usb driver for testing new hardware, on s=
ome<br>
&gt; &gt; occuisions the UHCI signature test fails (can be found on the PCI=
<br>
&gt; &gt; iteration routine), the driver thest if the controller founded by=
 PCI<br>
&gt; &gt; has a signature as uhci should have (0x0c0300), on some of my new=
<br>
&gt; &gt; hardwares the signature is as EHCI (usb 2.0) means 0x0c0302, if i=
<br>
&gt; &gt; change the signature that the driver searches the rest of the dri=
ver<br>
&gt; &gt; fails, probably because i need to activate a legacy bit in the<br=
>
&gt; &gt; configuration register in the EHCI Controller.<br>
&gt; EHCI is never alone. It must always have a companion controller (UHCI =
or<br>
&gt; OHCI). Also be sure to use either bzr trunk or usb branch.<br>
<br>
</div>Note:<br>
Unfortunately, according to specification, EHCI can be installed alone<br>
(without companion UHCI or OHCI controller(s)) but it is probably very<br>
rare computer HW configuration.<br>
Try command &quot;lspci&quot; in Linux and search for lines with &quot;USB =
Controller&quot;<br>
- if You will find EHCI only, You really have &quot;EHCI only&quot; compute=
r.<br>
But You can have some bad BIOS setting (You should enable USB 1.1<br>
controller(s) in BIOS.).<br>
<div><div></div><div class=3D"h5"><br>
&gt; &gt; i have searched EHCI Specs for legacy mode and could not understa=
nd<br>
&gt; &gt; how to configure legacy mode... and i hope some of you guy could =
help me.<br>
&gt; &gt;<br>
&gt; &gt; thanks!<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" targ=
et=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br></div>

--001485f5b11e623bac048aa83f51--

