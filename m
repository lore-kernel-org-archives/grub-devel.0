Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VxG7l-0000uD-Uy
	for mharc-grub-devel@gnu.org; Sun, 29 Dec 2013 08:09:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60709)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxG7g-0000u4-IY
	for grub-devel@gnu.org; Sun, 29 Dec 2013 08:09:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxG7Y-0002Fl-WE
	for grub-devel@gnu.org; Sun, 29 Dec 2013 08:09:40 -0500
Received: from mail-ie0-f171.google.com ([209.85.223.171]:37331)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxG7Y-0002Fh-Re
	for grub-devel@gnu.org; Sun, 29 Dec 2013 08:09:32 -0500
Received: by mail-ie0-f171.google.com with SMTP id ar20so11221033iec.16
	for <grub-devel@gnu.org>; Sun, 29 Dec 2013 05:09:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=qMCP610bjOgwGgBBa7Bdyu2akjXdyOF1oEnteoXOgv8=;
	b=FIDQsN67ucm4dIuYll6DF/ObEYhHJf2CjXjfVHevcXSvRaaN/1YBvKzSIfzDF4wrso
	EtXiyGYcYI96LcsP3N3e7lqdzZaKQAuLQhH7kgpZLIBIwgyJHH6pA98I8ex7gBPnj9Y3
	9S9/hup3dosFh4fY+IUp81KfY/Ylo4CBQvcrsO5/Yw+aqDC6pcAe3L4hqRZD1rhhddiz
	fMNWSAnS8x1TVh/FAjce+vYVfL27RSwUIVNlXBoA9xb15tIc0nEPZkGMflJe4ZQBHr1H
	ObktvdLEsJobEg+A8ehfdMn78fAzqL4sIEscXulpeIzgRwlF65tWf/0B5KYMaRdY1w8e
	+FFg==
X-Gm-Message-State: ALoCoQlo7dM1D1xzDpR+A3GvtHOCMx5W2TA/0ZfG6VeAMxXQIrK18Yc2nkG69S33V3v0geS5hmT0
MIME-Version: 1.0
X-Received: by 10.50.227.139 with SMTP id sa11mr33065600igc.46.1388322572441; 
	Sun, 29 Dec 2013 05:09:32 -0800 (PST)
Received: by 10.64.172.133 with HTTP; Sun, 29 Dec 2013 05:09:32 -0800 (PST)
In-Reply-To: <CAF7UmSzi37e70uEt1c2b1Cnn9dO_MMcVaUNbjT7sgg-ZOhsyeA@mail.gmail.com>
References: <1388171255.918.80.camel@opensuse.site> <52BF0657.806@gmail.com>
	<1388252883.918.88.camel@opensuse.site>
	<1388257239.918.92.camel@opensuse.site>
	<CAF7UmSxjGcM5EQ8emMAaoQ8f_Cb7Qrf51k5vkuQzAWS0Sj8qkg@mail.gmail.com>
	<1388294644.918.99.camel@opensuse.site>
	<CAF7UmSwUcPmAfjzunGQyt6gVkoM7yfVR5Vi3QVF_EfKTu_4i1g@mail.gmail.com>
	<CAF7UmSzi37e70uEt1c2b1Cnn9dO_MMcVaUNbjT7sgg-ZOhsyeA@mail.gmail.com>
Date: Sun, 29 Dec 2013 13:09:32 +0000
Message-ID: <CAF7UmSzB_Xz6KVQDf8+y3hExJjKmkW8VGu3ej0iqRUEsH76TZQ@mail.gmail.com>
Subject: Re: aarch64: relocation 0x105 is not implemented yet.
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.171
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
X-List-Received-Date: Sun, 29 Dec 2013 13:09:45 -0000

Umm, I'm officially going to go make some coffee.

On arm64_efi stripflags obviously.

On 29 December 2013 13:06, Leif Lindholm <leif.lindholm@linaro.org> wrote:
> Andrey,
>
> Can you give this a try?
> (Sent through gmail, so garbled.)
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index c916246..a716a49 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -96,7 +96,7 @@ kernel = {
>    emu_cflags = '$(CFLAGS_GNULIB)';
>    emu_cppflags = '$(CPPFLAGS_GNULIB)';
>    arm_uboot_ldflags       = '-Wl,-Ttext=0x08000000';
> -  arm_uboot_stripflags    = '--strip-unneeded -K start -R .note -R
> .comment -R .note.gnu.gold-version';
> +  arm_uboot_stripflags    = '--strip-unneeded -K start -R .note -R
> .comment -R .note.gnu.gold-version -R .eh_frame';
>
>    i386_pc_startup = kern/i386/pc/startup.S;
>    i386_efi_startup = kern/i386/efi/startup.S;
>
> /
>     Leif

