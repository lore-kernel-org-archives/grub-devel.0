Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZwncK-0006bW-93
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2015 03:52:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41053)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZwncH-0006aN-OP
	for grub-devel@gnu.org; Thu, 12 Nov 2015 03:52:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZwncG-0006d9-Pa
	for grub-devel@gnu.org; Thu, 12 Nov 2015 03:52:25 -0500
Received: from mail-ob0-x236.google.com ([2607:f8b0:4003:c01::236]:33077)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZwncG-0006d5-Kq
	for grub-devel@gnu.org; Thu, 12 Nov 2015 03:52:24 -0500
Received: by obbww6 with SMTP id ww6so41656817obb.0
	for <grub-devel@gnu.org>; Thu, 12 Nov 2015 00:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=ZsFACiLobbU7ZzNyWEx3T0x0moCm3fEEYIzBmjgKu0Y=;
	b=HqjPfvKO24W8YUeLZwuFaKqtTPZiO5eI1/g2JxVI4/baSimwrsZewa46qLan70QfHp
	N5fImDVXS8+MXWXLulRiO6eo5//GKZiAOxFgO2K2SxKPGzTDza3nLKW0NvLqeSN833G/
	mYEq4tioMUZ+q5xR2MimV0mq6MMIiHeBgsLdcbJpf/L8A2iPt4XVLhWQ9g4OJWrANYog
	CoaZKzWeEHr4Emkqau5gU1ePvoojDhgFHg54mx20JsBN9rR0/HWNAKxwezQDANSgCIDX
	6uvLn8MSlXQgzi9l/CtezW60B/B8aOwBs5Ox2v1fRLrbqsu7D1XQ6s1Hm3NdSrNPhaT2
	INGw==
MIME-Version: 1.0
X-Received: by 10.60.51.5 with SMTP id g5mr8434829oeo.35.1447318344090; Thu,
	12 Nov 2015 00:52:24 -0800 (PST)
Received: by 10.202.102.151 with HTTP; Thu, 12 Nov 2015 00:52:24 -0800 (PST)
In-Reply-To: <20151112073412.GA16393@linux-dsax.tai.apac.novell.com>
References: <20151109070746.GA21701@linux-dsax.tai.apac.novell.com>
	<CAA91j0WiWDUw5zWpaJCbL_UNh4F9pYNQ+gGT_fFydE+Cro=Fpw@mail.gmail.com>
	<20151109080356.GA20546@linux-dsax.tai.apac.novell.com>
	<56409E38.8010804@gmail.com> <5640ABF1.1020801@gmail.com>
	<20151112073412.GA16393@linux-dsax.tai.apac.novell.com>
Date: Thu, 12 Nov 2015 11:52:24 +0300
Message-ID: <CAA91j0VZ0=6WrPOUMWf9Je-a63xov-sx-s4KjT+v=MakGpp1-w@mail.gmail.com>
Subject: Re: [PATCH] Use UEFI Time Service to calibrate TSC
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::236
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
X-List-Received-Date: Thu, 12 Nov 2015 08:52:26 -0000

On Thu, Nov 12, 2015 at 10:34 AM, Michael Chang <mchang@suse.com> wrote:
> On Mon, Nov 09, 2015 at 03:21:37PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
>> On 09.11.2015 14:23, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> > On 09.11.2015 09:03, Michael Chang wrote:
>
>> Attached proof-of-concept. It's all in one file but different methods
>> should probably go in separate files.
>
> Hi Vladmir,
>
> Thanks for your guidence to the better fix. I built your patch with
> attach patch on top of yours to fix the errors found in our build
> service and also some other affected platforms which might also need the
> similar fix.
>

Why did you need to move i386-pc ACPI files to core? They are used by
acpi module only anyway, so there is no logical reason to do it?

> In the attatched patch, for i386-pc the acpi module was not built into
> kernel because from your patch seems not use pmtimer on it. That would
> be help in saving up the kernel image size.
>
> I have tested on x86_64-efi and i386-pc and so far it works as expected.
> Please note I also manually tweaked the patch to run pmtimer calibration
> in efi and it also worked.
>
> Thanks,
> Michael
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

