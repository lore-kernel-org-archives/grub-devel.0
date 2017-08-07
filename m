Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1deke9-0006tm-21
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 12:12:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40057)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deke2-0006pB-Hr
	for grub-devel@gnu.org; Mon, 07 Aug 2017 12:12:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dekdx-00010d-5l
	for grub-devel@gnu.org; Mon, 07 Aug 2017 12:12:42 -0400
Received: from mail-yw0-x234.google.com ([2607:f8b0:4002:c05::234]:36766)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dekdx-00010B-0P
	for grub-devel@gnu.org; Mon, 07 Aug 2017 12:12:37 -0400
Received: by mail-yw0-x234.google.com with SMTP id u207so5598001ywc.3
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 09:12:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=6xSuze6LkFXuz7KVv7H7/lxyddNYrj9KGSMi6NsVTNc=;
	b=VEixqs7gtCGMnjyYvdHIU9fXIIgWDYqtoiqQjHzeZlqtoBfMhYkrFMqcCtyiQRcvfU
	zz37yVPbiqgIzbAnigFJABr6Ao0tePb/fJBNSWdyw/OW4Dm1Hs3C+3lyHDwxuCw70mWQ
	818KA0eqOFi8OFLHnbSTIfI7YrMZN/7RpLySik6ZF5jzJUZS85UrejY4lfeVzQb9KDtO
	UMeQhk3qVAiObbEDC89Tp0YQX1COElnVjP3egKudLWKl9L3gUTyMqLOlqo65p56v5auB
	LKmqA79N++1dmRUWB15zs4iQt4jc5Gvi5l+z0cmDVI8V6tbzrghq2hsStHsFqdM/wAFT
	uC4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=6xSuze6LkFXuz7KVv7H7/lxyddNYrj9KGSMi6NsVTNc=;
	b=k5Mac+NxgQEoo6KNj4++EtLAFrNR7ZVENhsXEsB8QebTK5g7nIkqrUsqvJPosocYB4
	2QXBrS2t/nq5wAeknxkEe8pvczg+2R12ajXJM0YjYy/7vR2bvWaS8OhYD4VaocX6qJhi
	RkMCgawJrDgtd7jjBzqp2r1Sy3hsV1JGHLhvzdx3ewxivTzh/mr4cTQcbGfzu1V6h1vC
	ge1b2ZPZelfWE6iOMsRfT5gjY+1phSrnptBNxqOm0lc3KXNoZKGYDfpf3BwD1kwFN5fh
	OUjs+0eKlrKv2xei6C1JWvpsxu/Y2eDLBN4sRMXA4rXHUNm8ioI7ik4Lrx2xSOnpkOU7
	fnOA==
X-Gm-Message-State: AHYfb5hF5Q+KRG/nAVSEzowXOHeQIbo90uZXBWLi941D+bEayv069abB
	DPcNCWs8MZRBIyOTUgmemJN7GpkxDtA+
X-Received: by 10.13.216.85 with SMTP id a82mr921459ywe.122.1502122356091;
	Mon, 07 Aug 2017 09:12:36 -0700 (PDT)
MIME-Version: 1.0
References: <bda43bbe-873c-56d1-e01a-e099f2f87dea@rossfamily.co.uk>
In-Reply-To: <bda43bbe-873c-56d1-e01a-e099f2f87dea@rossfamily.co.uk>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 16:12:25 +0000
Message-ID: <CAEaD8JOtAcr0VW7WJcz46bGCMHNMGg4UpqeCHs-pc2oYM3ZgLg@mail.gmail.com>
Subject: Re: Writing support for Yubikey in Grub?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a114e3d8a71c23105562c1dbb"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::234
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Aug 2017 16:12:47 -0000

--001a114e3d8a71c23105562c1dbb
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le Mon, Jun 12, 2017 =C3=A0 12:11 AM, Andrew Ross <ubuntu@rossfamily.co.uk>=
 a
=C3=A9crit :

> I'm contemplating an attempt at writing a module to enable use of the
> challenge-response feature of the Yubikey to provide part of the
> passphrase for a luks partition, using grub to do the initial
> decryption. I'm after some advice on whether this is going to be
> impossible or not.
>
> The device is a USB token, and appears with a few different device
> descriptors. The one I'll need is the HID one:
>
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        1
>        bAlternateSetting       0
>        bNumEndpoints           2
>        bInterfaceClass         3 Human Interface Device
>        bInterfaceSubClass      0 No Subclass
>        bInterfaceProtocol      0 None
>        iInterface              0
>          HID Device Descriptor:
>            bLength                 9
>            bDescriptorType        33
>            bcdHID               1.10
>            bCountryCode            0 Not supported
>            bNumDescriptors         1
>            bDescriptorType        34 Report
>            wDescriptorLength      34
>
> In the libusb version of the code, the main API calls that are used
> (along with the ones to find the devices, etc) are:
> usb_claim_interface
> usb_control_msg
> usb_release_interface
>
> Obviously I'll need to replace these with some code just using grub2
> apis. It looks like the usb_keyboard module might already have some
> support for HID devices. And grub_usb_control_msg looks like the
> equivalent to usb_control_msg.
>
> So, do you think this is realistic?

It's realistic. But you may need to call nativedisk to switch from firmware
to native disk drivers.

> I'll start by trying to expose the
> challenge-response as a function before worrying about using it for the
> actual crypt.
>
> Also, any tips on debugging this without endless rebooting gratefully
> received.
>
qemu and pass-through the USB device

>
> Thanks,
> Andy
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114e3d8a71c23105562c1dbb
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=
=A0Mon, Jun 12, 2017 =C3=A0=C2=A012:11 AM, Andrew Ross &lt;<a href=3D"mailt=
o:ubuntu@rossfamily.co.uk">ubuntu@rossfamily.co.uk</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">I&#39;m contemplating an attem=
pt at writing a module to enable use of the<br>
challenge-response feature of the Yubikey to provide part of the<br>
passphrase for a luks partition, using grub to do the initial<br>
decryption. I&#39;m after some advice on whether this is going to be<br>
impossible or not.<br>
<br>
The device is a USB token, and appears with a few different device<br>
descriptors. The one I&#39;ll need is the HID one:<br>
<br>
=C2=A0 =C2=A0 =C2=A0Interface Descriptor:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0bLength=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A09<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0bDescriptorType=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A04<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0bInterfaceNumber=C2=A0 =C2=A0 =C2=A0 =C2=A0 1<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0bAlternateSetting=C2=A0 =C2=A0 =C2=A0 =C2=A00<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0bNumEndpoints=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A02<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0bInterfaceClass=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A03 Human Interface Device<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0bInterfaceSubClass=C2=A0 =C2=A0 =C2=A0 0 No Subc=
lass<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0bInterfaceProtocol=C2=A0 =C2=A0 =C2=A0 0 None<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0iInterface=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 0<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0HID Device Descriptor:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bLength=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A09<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bDescriptorType=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 33<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bcdHID=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A01.10<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bCountryCode=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 0 Not supported<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bNumDescriptors=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A01<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bDescriptorType=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 34 Report<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0wDescriptorLength=C2=A0 =C2=A0 =C2=
=A0 34<br>
<br>
In the libusb version of the code, the main API calls that are used<br>
(along with the ones to find the devices, etc) are:<br>
usb_claim_interface<br>
usb_control_msg<br>
usb_release_interface<br>
<br>
Obviously I&#39;ll need to replace these with some code just using grub2<br=
>
apis. It looks like the usb_keyboard module might already have some<br>
support for HID devices. And grub_usb_control_msg looks like the<br>
equivalent to usb_control_msg.<br>
<br>
So, do you think this is realistic?</blockquote><div>It&#39;s realistic. Bu=
t you may need to call nativedisk to switch from firmware to native disk dr=
ivers.=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex"> I&#39;ll start by trying =
to expose the<br>
challenge-response as a function before worrying about using it for the<br>
actual crypt.<br>
<br>
Also, any tips on debugging this without endless rebooting gratefully<br>
received.<br></blockquote><div>qemu and pass-through the USB device=C2=A0</=
div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex">
<br>
Thanks,<br>
Andy<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--001a114e3d8a71c23105562c1dbb--

