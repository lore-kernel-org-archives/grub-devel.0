Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LXJY7-0007kj-NT
	for mharc-grub-devel@gnu.org; Wed, 11 Feb 2009 13:11:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LXJY5-0007kE-24
	for grub-devel@gnu.org; Wed, 11 Feb 2009 13:11:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LXJY4-0007jz-3R
	for grub-devel@gnu.org; Wed, 11 Feb 2009 13:11:00 -0500
Received: from [199.232.76.173] (port=47645 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LXJY3-0007jw-TQ
	for grub-devel@gnu.org; Wed, 11 Feb 2009 13:10:59 -0500
Received: from fg-out-1718.google.com ([72.14.220.155]:42914)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LXJY3-0008Sn-Dg
	for grub-devel@gnu.org; Wed, 11 Feb 2009 13:10:59 -0500
Received: by fg-out-1718.google.com with SMTP id l27so110298fgb.30
	for <grub-devel@gnu.org>; Wed, 11 Feb 2009 10:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=hDzrPL4vuf1njPBf3rwT8zsY0gGB4qFNG5fvwYd3ZgM=;
	b=QGF5AmdqjJz1apzyM92kg1Z5TQ1zs5SNpdmZBJNFLd1Fp85eWA58YSxd8oMXV9SLzz
	L6GYx6TdhyUfim8TI2WUhpohoybRswPfnwd2X1O3jgSellXAsO/KptoEXt0uS9H0cKAY
	fEOwXgQRQKyqaOQzsuESmi06yJftTfOncMHAI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=kBc//RtcJCz68KDVm74EV2BiiybcV7eIQg4pO6jlYy5RSEoluwdHzNqM1iX2vZbqTK
	2jxOij2ZXrFK7uYp8qCOwcUNsHrmPzinuzTObIULEnfkJY0TI5gUcH7Zg+rFYMrQzxLJ
	hfpc0YDVD45i9ZkdfsI2WgVUcAPf3cFoEv0b0=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.36.17 with SMTP id j17mr835019fgj.52.1234375857770; Wed, 11 
	Feb 2009 10:10:57 -0800 (PST)
In-Reply-To: <acc911d90902091755o628de0a1u6fbc24acf7864837@mail.gmail.com>
References: <48f46e890902090424sc91d00eycceea4244d27a3b7@mail.gmail.com>
	<acc911d90902090438l4b7d5822s6ea051c4d81da131@mail.gmail.com>
	<20090209141234.GE4394@thorin>
	<acc911d90902090626h5677d9bbv7c2bfe7758b1e33f@mail.gmail.com>
	<20090209144344.GD4841@thorin>
	<a5d587fb0902090656q5872c835sd8c07dd84d962d50@mail.gmail.com>
	<20090209170748.GB26034@thorin>
	<acc911d90902091755o628de0a1u6fbc24acf7864837@mail.gmail.com>
Date: Wed, 11 Feb 2009 19:10:57 +0100
X-Google-Sender-Auth: 606ffe23f3f16b16
Message-ID: <acc911d90902111010t4332e171r5206e5996e1d93a2@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.efi x86_64 on Apple 64bit efi models - status of testing
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 11 Feb 2009 18:11:01 -0000

O.k. I tracked it down a bit more, but would like some input. Command execu=
ted:
"insmod uhci; echo 1; insmod usb_keyboard; echo 2; terminal_input
usb_keyboard; echo 3"
Basically uhci and usb_keyboard load consistently now, for whatever
reason. (I suspect it was sth about some weird device just taking
forever to respond, although I wasn't able to reproduce this)
I get returned to the prompt, but no input is accepted. I tried to put
some debug statements into console.c and some others I think have to
do with terminal_input but those don't show up, however the last "echo
3" does appear. So I would like some pointers on where it would best
to insert some more debug statements, or maybe if efi/console.c needs
to be adapted to work with usb_keyboard, as I understand that at first
it only was included in the compile for i386 anyway ...



On Tue, Feb 10, 2009 at 2:55 AM, step21 <flo@terrorpop.de> wrote:
> Tonight did some debugging on loading uhci / usb_keyboard.
> For starters: it is confirmed that it is uhci where everything fails
> so far as "insmod uhci; echo 1; insmod usb_keyboard; echo 2;
> terminal_input usb_keyboard; echo 3" (as suggested by nyu on irc I
> think) did not produce a single echo output.
> I inserted some debug statements which so far led me to bus/usb/usbhub.c
>
> Output.
> bus/usb/uhci.c:661: at uhci init
> bus/usb/uhci.c:663: at inithw
> bus/usb/usb.c:36:device=3Duhci
> bus/usb/usbhub.c:152:ports=3D2
> bus/usb/usbhub.c:156:determined speed
> bus/usb/usbhub.c:160:assigned device
>
> These debug statements were all added by me iirc.
> To see what I added: http://paste.debian.net/28056/ (usbhub.c)
> http://paste.debian.net/28058/ (usb.c)
> btw, did anyone notice that in usbhub.c it says "usb.c" in the header?
> confused me for a moment.
>
> As far as I can tell so far it fails to enable the port with "err =3D
> controller->dev->portstatus (controller, i, 1);"
> Why that fails I have no idea though, but I will try to continue with
> it tomorrow.
>
> Best regards, step21
>
> On Mon, Feb 9, 2009 at 6:07 PM, Robert Millan <rmh@aybabtu.com> wrote:
>> On Mon, Feb 09, 2009 at 03:56:42PM +0100, Michal Suchanek wrote:
>>> >> So usb_keyboard is not loaded
>>> >> automatically or is it?
>>> >
>>> > No. =A0First we need it to be complete / stable and add support for E=
HCI
>>> > (btw, anyone feels like writing an EHCI driver?).
>>>
>>> Is EHCi driver needed for keyboard support?
>>>
>>> I was under the impression that keyboards always appear connected to
>>> the low-full speed root hub, not the hihg-speed one.
>>
>> This would change things. =A0Can someone confirm?
>>
>> --
>> Robert Millan
>>
>> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when=
 (and
>> =A0how) you may access your data; but nobody's threatening your freedom:=
 we
>> =A0still allow you to remove your data and not access it at all."
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>


