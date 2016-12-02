Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cCkCp-0000M0-Tb
	for mharc-grub-devel@gnu.org; Fri, 02 Dec 2016 04:32:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40962)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cCkCm-0000LZ-Jd
	for grub-devel@gnu.org; Fri, 02 Dec 2016 04:32:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cCkCl-0000ta-I1
	for grub-devel@gnu.org; Fri, 02 Dec 2016 04:32:32 -0500
Received: from mail-qk0-x22b.google.com ([2607:f8b0:400d:c09::22b]:36842)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cCkCl-0000sr-DA
	for grub-devel@gnu.org; Fri, 02 Dec 2016 04:32:31 -0500
Received: by mail-qk0-x22b.google.com with SMTP id n21so273014529qka.3
	for <grub-devel@gnu.org>; Fri, 02 Dec 2016 01:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=vaGqAZT9HKD4soFC4t/GbLzfEIMvoYUe7kh6s5vu6sg=;
	b=pZf6QKNw/6lKGuxMeXAxVNpLI718niNU7wRecHh8OI9Dk3cSNBjKpXBINXObrnwKJM
	he9S+Q+l0RNxm3W4kf5wA9Zb5zhZTiA2Geufy5i+G0xfFDJXWJTO5CIXgQjWR8WNJ2gB
	3mM5X1sIqibuc57seXIFTvh0dcxM+A7Y5INtTJ9tzzfLUrDTUZpowO2g4hg/rYryxvXp
	buN7OOeTbMcJvgA+ORB/HevVuCDNXRoUQK7wgsiyvqUMmxZS8NJH5a7xpz0YPaPAREhL
	Ht9diGVYRSy65reedggJ7iFAf9LcuX9xtvMkxtqL22mXFfeVSoz9GMJlrcE6CyN8UST/
	QncA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=vaGqAZT9HKD4soFC4t/GbLzfEIMvoYUe7kh6s5vu6sg=;
	b=NcFXlnDfNHmGvP15Oe39b5wwyPV8p4SI1cikOgjGyiW4qaHDSIxWRU3UrZfl9ZS5ru
	+hBiKT+Gcz0/YkXbOA4VDrAsZ46ZmgKt2bQHuyUAqk2LTMhIxvlJPi2DKefCLmc7V3Yi
	LW90e9Lio9qigF7poRyEsR58gyyol6lJsaxMbL2CGSLU+5R9I0TudTubEaV3uXJ+gDcT
	AsN+FwTSdsyMEAsAJZ1fcSeaH9zaTMhLXu87kW7k9ib/u2bINMDbZ8XZGk4ciHHKWRBo
	UDzb30TRli2vcteghpC3Y7pT6KEij5sb1oq4MuhueCAlymLODfvy6rUv1yu648vBgGTe
	4IxQ==
X-Gm-Message-State: AKaTC01jxafXVqR2CcihjjRIoXskxA++HZSBbqHl43BHTkdg4S5FbaQ2MKA9hOJB+6j8E0xUOamRH/xGkHphBw==
X-Received: by 10.55.122.197 with SMTP id v188mr34517530qkc.120.1480671150425; 
	Fri, 02 Dec 2016 01:32:30 -0800 (PST)
MIME-Version: 1.0
Received: by 10.237.55.67 with HTTP; Fri, 2 Dec 2016 01:32:30 -0800 (PST)
In-Reply-To: <CAGQVrL8O=_gny=618Ri73mjOSpzgd7y-6YFB=FSO+DvsRwO8Vg@mail.gmail.com>
References: <CAGQVrL8O=_gny=618Ri73mjOSpzgd7y-6YFB=FSO+DvsRwO8Vg@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Fri, 2 Dec 2016 12:32:30 +0300
Message-ID: <CAA91j0UWpg=1XAwP=DJiB+d+PZBkTQutKh=R17Lw=njMoh3G8w@mail.gmail.com>
Subject: Re: Can cross building grub2 on X86 for target ppc64le platform?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::22b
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
X-List-Received-Date: Fri, 02 Dec 2016 09:32:33 -0000

please attach config.log

On Fri, Dec 2, 2016 at 11:23 AM, Leno Hou <lenohou@gmail.com> wrote:
> Hi all,
>
> I have an ppc64le cross toolchain working on x86 which is
> powerpc64le-linux-gnu-gcc-5.0.
> Can I use this to build grub2 for ppc64le as below ? Thanks for your help !
>
> #grub-2.02_beta2_p20151217/configure --prefix=/usr
> --build=x86_64-pc-linux-gnu --host=powerpc64le-cros-linux-gnu
> --mandir=/usr/share/man --infodir=/usr/share/info --datadir=/usr/share
> --sysconfdir=/etc --localstatedir=/var/lib --disable-dependency-tracking
> --disable-silent-rules --docdir=/usr/share/doc/grub-2.02_beta2_p20151217-r10
> --disable-werror --program-prefix= --libdir=/usr/lib
> --htmldir=/usr/share/doc/grub-2.02_beta2_p20151217-r10/html
> --disable-mm-debug --disable-grub-emu-usb --disable-device-mapper
> --disable-grub-mount --disable-nls --disable-grub-mkfont --disable-libzfs
> --disable-efiemu
>
>
>
> .......
> checking whether mbrtowc handles incomplete characters... (cached) guessing
> yes
> checking whether mbrtowc works as well as mbtowc... (cached) guessing yes
> checking whether wcrtomb return value is correct... guessing yes
> checking whether iswcntrl works... guessing yes
> checking for towlower... yes
> checking for wctype_t... yes
> checking for wctrans_t... yes
> checking whether wctype is declared without a macro... yes
> checking whether iswctype is declared without a macro... yes
> checking whether wctrans is declared without a macro... yes
> checking whether towctrans is declared without a macro... yes
> checking whether wcwidth is declared... (cached) yes
> checking whether wcwidth works reasonably in UTF-8 locales... (cached) yes
> checking for stdint.h... (cached) yes
> checking which extra warnings work...  -Wextra -Wattributes -Wendif-labels
> -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wmissing-field-initializers
> -Wnonnull -Woverflow -Wvla -Wpointer-to-int-cast -Wstrict-aliasing
> -Wvariadic-macros -Wvolatile-register-var -Wpointer-sign
> -Wmissing-include-dirs -Wmissing-prototypes -Wmissing-declarations
> -Wformat=2
> checking for powerpc64le-cros-linux-gnu-objcopy...
> powerpc64le-cros-linux-gnu-objcopy
> checking for powerpc64le-cros-linux-gnu-strip...
> powerpc64le-cros-linux-gnu-strip
> checking for powerpc64le-cros-linux-gnu-nm... powerpc64le-cros-linux-gnu-nm
> checking for powerpc64le-cros-linux-gnu-ranlib...
> powerpc64le-cros-linux-gnu-ranlib
> checking which extra warnings work...  -Wextra -Wattributes -Wendif-labels
> -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wmissing-field-initializers
> -Wnonnull -Woverflow -Wvla -Wpointer-to-int-cast -Wstrict-aliasing
> -Wvariadic-macros -Wvolatile-register-var -Wpointer-sign
> -Wmissing-include-dirs -Wmissing-prototypes -Wmissing-declarations
> -Wformat=2
> checking if compiling with clang... no
> checking for options to get big-endian compilation... no
> configure: error: could not force big-endian
> ....
>
> Leno Hou
> E-mail :  lenohou@gmail.com
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

