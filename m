Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWVPc-0006R6-7M
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2009 07:38:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWVPa-0006R1-CW
	for grub-devel@gnu.org; Mon, 09 Feb 2009 07:38:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWVPY-0006Qp-BP
	for grub-devel@gnu.org; Mon, 09 Feb 2009 07:38:53 -0500
Received: from [199.232.76.173] (port=34404 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWVPY-0006Qm-5z
	for grub-devel@gnu.org; Mon, 09 Feb 2009 07:38:52 -0500
Received: from fg-out-1718.google.com ([72.14.220.158]:8149)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LWVPW-0008D6-50
	for grub-devel@gnu.org; Mon, 09 Feb 2009 07:38:51 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1150029fgb.30
	for <grub-devel@gnu.org>; Mon, 09 Feb 2009 04:38:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=1tXql/DQF/YG/s/wLZHANZ1TOFCdegHR0GfAv3dklw8=;
	b=vANHpcmzLY6a+EPE/Fx+EHWpOPUfAx1imMEtH1TuLPiHH3kMg3PD6fv0f2rGyNcyHF
	HZvRL3CCFEqcZZGWqs+xVBH9QTPlizlME2tvOQOq3BRJ+wzOjfNORZyKgbpaJn956hdQ
	AoFpvTLKbZ3qwYalpl6lwmWIRIEXOl05OG5As=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=oIKvHejsDF6UABUlrLfo7HaH1xFQyx+aOKR9+j0QNR33lQvqWxO3WF0u69Qi1NETpg
	ugccbW/y3zmEIpIUs5OnmJAXa1P7ojmThtBXNnGnZ4czx9QoPDsX56Is8osgC2TidcCg
	+hRcF0MpyguHbNdxQsKKj8tfTyQBjoBq/QnHo=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.72.15 with SMTP id u15mr1698471fga.8.1234183129276; Mon, 09 
	Feb 2009 04:38:49 -0800 (PST)
In-Reply-To: <48f46e890902090424sc91d00eycceea4244d27a3b7@mail.gmail.com>
References: <48f46e890902090424sc91d00eycceea4244d27a3b7@mail.gmail.com>
Date: Mon, 9 Feb 2009 13:38:49 +0100
X-Google-Sender-Auth: e06610be86f72ea7
Message-ID: <acc911d90902090438l4b7d5822s6ea051c4d81da131@mail.gmail.com>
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
X-List-Received-Date: Mon, 09 Feb 2009 12:38:55 -0000

> -------------------------------
>
> Three specific issues are stopping useful testing -
>
> 1. Mac models from imac8,1 early 2008 are unable to boot grub.efi 64bit w=
hen 4GB RAM is fitted.
> =A0 Dropping to 2GB RAM enables grub.efi to boot and display grub.cfg=A0 =
menu with fully functional command line. This leads to the next problems -
>
> 2. The grub.efi chainloader command fails to load /usr/standalone/i386/bo=
ot.efi, reporting ' error: cannot load image '
>
> 3. grub.efi successfully loads ubuntu x86 2.6.7-7 kernel ( or earlier deb=
ian 2.6.26 ) using command line or menuentry, but the boot fails.
>
> After boot command, the boot screen goes to black and no further progress=
 seen,
> except in one case some garbled video indicating possible boot but failur=
e to init.

As I pointed out on the forums, the farthest I got with one kernel was
for it to show either a shell (with init=3D/bin/sh) or the debian lenny
install screen. All PCI and usb devices seemed to not work at all
though, so doesn't

> 4. Finally, there was a problem getting ubuntu 810 amd64 to complete init=
ialization after booting in earlier 32 bit grub.efi tests, and other issues=
 with accelerated graphics and keyboard. - Not yet the issue here.

The accelerated graphics from what I understand are a general issue
with EFI booting, not much grub can do about it for now. If I
understand it correctly, either grub would have to play a bigger part
in video initilization, or more likely, the accelerated graphics
drivers would have to be rewritten, not very likely I think.

Keyboard and usb in general is already an issue. For example the
keyboard in the air, and probably in all macs is connected through
usb, which so far seems to mean it for example does not work with a
new module calle "at_keyboard" which should support keymaps and other
nice stuff in the future. Before that we had a patch that solved a
loss of keyboard input after about 2 mins, for the normal keyboard
support. I assume the earlier one worked cause it relied more on
callbacks to the EFI subsystem to make the usb.

Maybe this sums it up a bit. Of  course, if any of the devs feel like
I misrepresented some facts, feel free to correct.


