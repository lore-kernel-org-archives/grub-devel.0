Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWhr4-0001hB-LH
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2009 20:56:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWhr3-0001gu-45
	for grub-devel@gnu.org; Mon, 09 Feb 2009 20:56:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWhr1-0001ge-9i
	for grub-devel@gnu.org; Mon, 09 Feb 2009 20:56:04 -0500
Received: from [199.232.76.173] (port=39053 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWhr1-0001gb-4u
	for grub-devel@gnu.org; Mon, 09 Feb 2009 20:56:03 -0500
Received: from fg-out-1718.google.com ([72.14.220.154]:7705)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LWhr0-0006ov-HL
	for grub-devel@gnu.org; Mon, 09 Feb 2009 20:56:02 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1329914fgb.30
	for <grub-devel@gnu.org>; Mon, 09 Feb 2009 17:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=0JnzFtXHuqqzmqjAPdxpfWeCRliWM5BtXVX8/56OIjM=;
	b=fyHOz4pG11kFvRKYbhfnaN2UA0/3L36O9cGB0A+r9TkbXXvpN43BUt+p+i8pWI1A14
	irhgqIvSeGDBlAAwBXPZc2XGPpNCk2HGhFKCiymw+2g2oQgAJGmZrZcp+zFNrjc9wUbF
	wqm03t/5rNz6Li1xkdEF6q4bMatVQi3QVueNU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=J7rZSCky5uo9q7HyWFabOdZ4Rx+Iva3l9kxFNqH8QOt8+Vl2DC4uVK4JGivIDT9o+u
	3G7SOnAUUz9cfVKgCJROlRCTWIMD4z5+7lSUcD8AcQMOdlBKfESdSdUbWfzFDG/vP4pC
	8Jzk5a8VySPo82/TaQE2csR7td+MieUDndfYE=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.4.2 with SMTP id 2mr3107955fgd.50.1234230959349; Mon, 09 
	Feb 2009 17:55:59 -0800 (PST)
In-Reply-To: <20090209170748.GB26034@thorin>
References: <48f46e890902090424sc91d00eycceea4244d27a3b7@mail.gmail.com>
	<acc911d90902090438l4b7d5822s6ea051c4d81da131@mail.gmail.com>
	<20090209141234.GE4394@thorin>
	<acc911d90902090626h5677d9bbv7c2bfe7758b1e33f@mail.gmail.com>
	<20090209144344.GD4841@thorin>
	<a5d587fb0902090656q5872c835sd8c07dd84d962d50@mail.gmail.com>
	<20090209170748.GB26034@thorin>
Date: Tue, 10 Feb 2009 02:55:59 +0100
X-Google-Sender-Auth: fd7a2793aa117ca6
Message-ID: <acc911d90902091755o628de0a1u6fbc24acf7864837@mail.gmail.com>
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
X-List-Received-Date: Tue, 10 Feb 2009 01:56:05 -0000

Tonight did some debugging on loading uhci / usb_keyboard.
For starters: it is confirmed that it is uhci where everything fails
so far as "insmod uhci; echo 1; insmod usb_keyboard; echo 2;
terminal_input usb_keyboard; echo 3" (as suggested by nyu on irc I
think) did not produce a single echo output.
I inserted some debug statements which so far led me to bus/usb/usbhub.c

Output.
bus/usb/uhci.c:661: at uhci init
bus/usb/uhci.c:663: at inithw
bus/usb/usb.c:36:device=3Duhci
bus/usb/usbhub.c:152:ports=3D2
bus/usb/usbhub.c:156:determined speed
bus/usb/usbhub.c:160:assigned device

These debug statements were all added by me iirc.
To see what I added: http://paste.debian.net/28056/ (usbhub.c)
http://paste.debian.net/28058/ (usb.c)
btw, did anyone notice that in usbhub.c it says "usb.c" in the header?
confused me for a moment.

As far as I can tell so far it fails to enable the port with "err =3D
controller->dev->portstatus (controller, i, 1);"
Why that fails I have no idea though, but I will try to continue with
it tomorrow.

Best regards, step21

On Mon, Feb 9, 2009 at 6:07 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, Feb 09, 2009 at 03:56:42PM +0100, Michal Suchanek wrote:
>> >> So usb_keyboard is not loaded
>> >> automatically or is it?
>> >
>> > No. =A0First we need it to be complete / stable and add support for EH=
CI
>> > (btw, anyone feels like writing an EHCI driver?).
>>
>> Is EHCi driver needed for keyboard support?
>>
>> I was under the impression that keyboards always appear connected to
>> the low-full speed root hub, not the hihg-speed one.
>
> This would change things. =A0Can someone confirm?
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


