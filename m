Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UzsIT-0001j0-H6
	for mharc-grub-devel@gnu.org; Thu, 18 Jul 2013 13:47:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51067)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UzsIP-0001gz-Db
	for grub-devel@gnu.org; Thu, 18 Jul 2013 13:47:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UzsIL-0005mf-FB
	for grub-devel@gnu.org; Thu, 18 Jul 2013 13:47:17 -0400
Received: from mail-ie0-f172.google.com ([209.85.223.172]:48760)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UzsIL-0005lo-B6
	for grub-devel@gnu.org; Thu, 18 Jul 2013 13:47:13 -0400
Received: by mail-ie0-f172.google.com with SMTP id 16so7827735iea.3
	for <grub-devel@gnu.org>; Thu, 18 Jul 2013 10:47:12 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:x-gm-message-state;
	bh=B2/yuupKk25x1bLliHovIi0457Lw9FNBOSXebfvkznI=;
	b=OzR4DlNzbtt0Z/DCALlastpo7gRfnqHre/jetlHkW7CW8ddI93Yhwm6WPrWXKJz3iq
	T0I9eWzYT/CQ9OxTu7/RVG/WGpyGSVW6oV3MOb6evxHnAQtIqGLtd1TguUC12GGBjbt3
	LlIZt2iQMUcCDaHKMgmuESeN/0H+rZVHDxTK0HlASgMxI03YmMuj+HyXPGSCjUxi00Eb
	BCSIIcXS/948laO1EacYHBGIivoSsfmfmX7eEd56Mtp355nxU45TwGGpYgMCzC27hzSF
	vJdniNYUQzWwSBIdZfSUGJz2BZZaKLKqTbc9aEaAMOEha8aaj0zQDrmAXHN4zdkI1SWk
	rmRg==
MIME-Version: 1.0
X-Received: by 10.50.61.236 with SMTP id t12mr12576162igr.46.1374169631970;
	Thu, 18 Jul 2013 10:47:11 -0700 (PDT)
Received: by 10.64.62.145 with HTTP; Thu, 18 Jul 2013 10:47:11 -0700 (PDT)
In-Reply-To: <20130718205836.6a40ccf6@opensuse.site>
References: <20130718205836.6a40ccf6@opensuse.site>
Date: Thu, 18 Jul 2013 18:47:11 +0100
Message-ID: <CAF7UmSzhWo0TOSPWgAvxmU22_cU3hFbaTqZaeVeDJpQG=K1ZSA@mail.gmail.com>
Subject: Re: ARM how-to?
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-Gm-Message-State: ALoCoQnxHW1vTRJXTuLFhIga/AYpIi7ZWxj+BNGWDalDyFL9CLIibJBOr/IgKmybXVP9i2EjYZPl
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.172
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
X-List-Received-Date: Thu, 18 Jul 2013 17:47:20 -0000

On 18 July 2013 17:58, Andrey Borzenkov <arvidjaar@gmail.com> wrote:
> Could someone provide simple steps how to actually use ARM port? As I
> understand core.img need to be installed as payload for native
> bootloader, right? Is it supported by grub-install or needs manual
> intervention?

If you are using the u-boot port, you need to manually tell u-boot
where to find and load the image.

There is a little bit of documentation on the Linaro wiki:
https://wiki.linaro.org/LEG/Engineering/Kernel/GRUB
https://wiki.linaro.org/LEG/Engineering/Kernel/GRUBonUBOOT

For UEFI, there is:
https://wiki.linaro.org/LEG/Engineering/Kernel/GRUBonUEFI

/
    Leif

