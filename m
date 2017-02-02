Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cZIlw-0006DI-PJ
	for mharc-grub-devel@gnu.org; Thu, 02 Feb 2017 09:54:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40152)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cZIlt-00069Q-FU
	for grub-devel@gnu.org; Thu, 02 Feb 2017 09:54:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cZIlr-0005E8-K8
	for grub-devel@gnu.org; Thu, 02 Feb 2017 09:54:00 -0500
Received: from mail-qt0-x244.google.com ([2607:f8b0:400d:c0d::244]:34294)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cZIlr-0005Ax-Fn
	for grub-devel@gnu.org; Thu, 02 Feb 2017 09:53:59 -0500
Received: by mail-qt0-x244.google.com with SMTP id w20so4439010qtb.1
	for <grub-devel@gnu.org>; Thu, 02 Feb 2017 06:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=wusx1QTpNzig8B69UVFI9jAufXVD0PKE/AcauSmzQxg=;
	b=ahGI+WoNcKAVs3DN6m+5CsuzBJZ+8BnexJ6rOj4JEI/wnRbWONFRqk5wP+O6Eepc5u
	zwWDsx6sgy6nN2VX0EJ/pG50+3uxc2nYzBwj8U7sOKfZBc277Gfk8iVwDVWTmqVAQQGp
	BR2N2DG/Aj8RoUEOIeUA/tPEDmv3VhTCsUyX72bxHIyEnkWICLmu5owF+YRRqAyiW2JE
	U3iMzMgWotqdbLlzsZ2HVTBa1oOSAdSaFrwE81kAHPwddsf7fE2XIR4qBMEZ/ZP5jwMk
	rrN3nbYQGnEEqLtFtNi/g3ZaCWq3DPYG4Js7Q/tYhkvvua34/JdepN0rxbQ13ZdxzYWf
	3qZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=wusx1QTpNzig8B69UVFI9jAufXVD0PKE/AcauSmzQxg=;
	b=JTuHZ0KAMuArtbi5bfotG2w6DKOnsuf8A2D7UNz4EyIRZYisXkUlD/Pg88yZ+pt+lG
	gQyxsrXgUM/iGgiYQm5Kwto9/mS98PG6tdrFejBzQmxxvsdKG36Ji1w2oB3ORprjLYEv
	B2zC+bzWarfx+b9Q/ducXO/UuMiUqm8zV+pDQDZyCVtOW3h4g9jMH+oOkrSgUL+5oQzq
	0ZgEu+7Kej//lnV2CHnoGb53cE6ag8S4MpDHNCAtN+ePgN9H+8EUHrIvRQGLHi37LhQB
	/6iiShlW+7wbs1gcloAn9o8tEnhVYtIBi24oLZjHvrMAzhDTmEYG+I86RFCMnL0h93Ta
	Zyug==
X-Gm-Message-State: AIkVDXJT4FZHbF2pfuXnGVlg/0A/7JaHfshRV/+aIPMdnvo00kL2zdBZ31n4PQhxJpCKy2qOXN+DYOk7a6hEyg==
X-Received: by 10.237.50.193 with SMTP id z59mr8924984qtd.102.1486047236314;
	Thu, 02 Feb 2017 06:53:56 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.41.245 with HTTP; Thu, 2 Feb 2017 06:53:55 -0800 (PST)
In-Reply-To: <CAEaD8JOwJAkaX27CYk9i6n0SrJb1jdtjmmA8zK6rdBS8e=fNew@mail.gmail.com>
References: <1486045677-3515-1-git-send-email-daniel.kiper@oracle.com>
	<CAA91j0XtUVQHLh=45jSkOrAW3ouuMpPpsna3O3zpeZeTqcM==g@mail.gmail.com>
	<CAEaD8JOwJAkaX27CYk9i6n0SrJb1jdtjmmA8zK6rdBS8e=fNew@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Thu, 2 Feb 2017 17:53:55 +0300
Message-ID: <CAA91j0VeooU3O-Vd8FG0EavrDVDrUO+=vdJPhL0H1=5Cgp46Gg@mail.gmail.com>
Subject: Re: [PATCH] i386/relocator: Align stack in grub_relocator64_efi
	relocator
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c0d::244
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
X-List-Received-Date: Thu, 02 Feb 2017 14:54:02 -0000

 On Thu, Feb 2, 2017 at 5:48 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
>
> On Thu, 2 Feb 2017, 15:43 Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>>
>> On Thu, Feb 2, 2017 at 5:27 PM, Daniel Kiper <daniel.kiper@oracle.com>
>> wrote:
>> > Unified Extensible Firmware Interface Specification, Version 2.6,
>> > section 2.3.4, x64 Platforms, boot services, says among others:
>> > The stack must be 16-byte aligned. So, do it. Otherwise OS may
>> > boot only by chance as it happens right now.
>> >
>> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
>> > ---
>> >  grub-core/lib/i386/relocator64.S |   16 +++++++++++++---
>> >  1 file changed, 13 insertions(+), 3 deletions(-)
>> >
>> > diff --git a/grub-core/lib/i386/relocator64.S
>> > b/grub-core/lib/i386/relocator64.S
>> > index 75725cf..148f38a 100644
>> > --- a/grub-core/lib/i386/relocator64.S
>> > +++ b/grub-core/lib/i386/relocator64.S
>> > @@ -73,14 +73,22 @@ VARIABLE(grub_relocator64_rsp)
>> >
>> >         movq    %rax, %rsp
>> >
>> > +#ifdef GRUB_MACHINE_EFI
>> > +       jmp     LOCAL(skip_efi_stack_align)
>> > +
>> >         /*
>> > -        * Here is grub_relocator64_efi_start() entry point.
>> > -        * Following code is shared between grub_relocator64_efi_start()
>> > +        * Here is grub_relocator64_efi_start() entry point. Most of the
>> > +        * code below is shared between grub_relocator64_efi_start()
>> >          * and grub_relocator64_start().
>> >          *
>> > -        * Think twice before changing anything below!!!
>> > +        * Think twice before changing anything there!!!
>> >          */
>> >  VARIABLE(grub_relocator64_efi_start)
>> > +       /* Align the stack as UEFI spec requires. */
>> > +       andq    $~15, %rsp
>> > +
>>
>> It sounds like it should be fixed on caller side instead. I mean,
>> caller allocated some memory, we cannot just arbitrary adjust it now.
>> It sounds wrong.
>
> Unlike normal relocator, EFI relocator didn't use .RSP field but instead
> uses EFI stack, so there is no other place to fix this.
>>

OK, I see.

