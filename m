Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z3Ln0-0004Cv-Ec
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2015 06:02:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56520)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z3Lmx-0004B6-GV
	for grub-devel@gnu.org; Fri, 12 Jun 2015 06:02:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z3Lmr-000371-Ep
	for grub-devel@gnu.org; Fri, 12 Jun 2015 06:02:15 -0400
Received: from mail-lb0-x234.google.com ([2a00:1450:4010:c04::234]:34367)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z3Lmr-00036x-8B
	for grub-devel@gnu.org; Fri, 12 Jun 2015 06:02:09 -0400
Received: by lbcmx3 with SMTP id mx3so17011005lbc.1
	for <grub-devel@gnu.org>; Fri, 12 Jun 2015 03:02:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=V/A9B/VYOcGThKr+w/Yetgi7X7v9esAKPwM1AEpdT9g=;
	b=0GB2aUME10C0JuZ0D89C4BDfFHikdGYOCTCjN2L/QrP+stR9gO+5tGKBBVz2w2zH6q
	jJKDypvuyOs4k5v+Vj8HXGXrqMNgCkobBByBKz9L0SJudCq6eIGHrzcGzYRJNg+nuWu2
	sAQINWRs9U8sViHKjwVoA/iupPE+ExM2YiA8mJ22GOqS2sik4ou9iASm5sfryO7D0b/5
	NXQOVmw5TDw75anyUWw0Kqil2e+MbeqpSxOggMY/egXR3u44mNDWcIUsSSncBEW97WAV
	8EpTq+5mD8Nzg75YMzZE+XBc1vo+RyRCrlWuqTVAmI7uHmx4ivDmouUqgE4KJ4VzR/lg
	kecQ==
X-Received: by 10.112.48.68 with SMTP id j4mr14094492lbn.60.1434103328309;
	Fri, 12 Jun 2015 03:02:08 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id zf3sm739109lbb.2.2015.06.12.03.02.07
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 12 Jun 2015 03:02:07 -0700 (PDT)
Date: Fri, 12 Jun 2015 13:02:07 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Heiher <r@hev.cc>
Subject: Re: [PATCH 1/2] MIPS: Loongson: Add support for Loongson3.
Message-ID: <20150612130207.4708fb9f@opensuse.site>
In-Reply-To: <CAHirt9jYngY0wa6hhXTUHffgF07DjxQFu0_Y-GNyJhQz9nt0fg@mail.gmail.com>
References: <CAHirt9jYngY0wa6hhXTUHffgF07DjxQFu0_Y-GNyJhQz9nt0fg@mail.gmail.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.28; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::234
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 12 Jun 2015 10:02:16 -0000

=D0=92 Mon, 8 Jun 2015 17:25:16 +0800
Heiher <r@hev.cc> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> --- a/grub-core/bus/pci.c
> +++ b/grub-core/bus/pci.c
> @@ -72,7 +72,7 @@ grub_dma_get_virt (struct grub_pci_dma_chunk *ch)
>  grub_uint32_t
>  grub_dma_get_phys (struct grub_pci_dma_chunk *ch)
>  {
> -  return (((grub_uint32_t) ch) & 0x1fffffff) | 0x80000000;
> +  return (((grub_uint32_t) ch) & 0x1fffffff);

I do not have experience with hardware but that does not look right.
Either this chunk breaks existing hardware or this part was not needed
in the first place. I suspect the former because later you re-add the
same code in subsequent patch.

This makes it hard to bisect later as it leaves some commits in
non-functional state.

Could you please rearrange your patches so that they do not impact
existing platforms?

