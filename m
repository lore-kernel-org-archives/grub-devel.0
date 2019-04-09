Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hDygI-0000f7-OP
	for mharc-grub-devel@gnu.org; Tue, 09 Apr 2019 17:53:26 -0400
Received: from eggs.gnu.org ([209.51.188.92]:37165)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ard.biesheuvel@linaro.org>) id 1hDygG-0000f0-Eh
	for grub-devel@gnu.org; Tue, 09 Apr 2019 17:53:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ard.biesheuvel@linaro.org>) id 1hDygF-0005dB-B1
	for grub-devel@gnu.org; Tue, 09 Apr 2019 17:53:24 -0400
Received: from mail-it1-x12d.google.com ([2607:f8b0:4864:20::12d]:34957)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ard.biesheuvel@linaro.org>)
	id 1hDygF-0005cJ-4Y
	for grub-devel@gnu.org; Tue, 09 Apr 2019 17:53:23 -0400
Received: by mail-it1-x12d.google.com with SMTP id w15so2446itc.0
	for <grub-devel@gnu.org>; Tue, 09 Apr 2019 14:53:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=EIsEX0muOkY42Vq7X8isHYyblFuFwszz9YuFEdT0rmc=;
	b=m5i5Pd2D1eZljYbvUVf6jEJg/Oq8lGJg1/zvTqGQ//qnCK5CFDDUHS+ZXAEBIeHnM0
	WLuY6pkHEtI2UHuYXB+cwuv13yhksd0gWayYfLIjrpcmNFRuSeAaq5ZzHHfhjPWlyQD5
	A55CxXlyswmKxUqACub88nMUNqawtKchvfrxgpgRA+9R/MrMgDnup3f6K6IyTV6N/die
	1dYAfZKsh9Jx2sohgf6Npody9QEZqvMzvXUdTbGL/3r2uTNTJ/WJvAkEVtz5X/gDT44B
	LId51EMDKwV2BQ3LURXatlQ+8kJ9SmaeZQxWQukFM769jd713kj1yiVnSPmjyEahXe4G
	+FJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=EIsEX0muOkY42Vq7X8isHYyblFuFwszz9YuFEdT0rmc=;
	b=dBubQwjn3SpK8c0yp4iNvZ4tiqJUmULEblcBwZjtEUPlX59bJBUdD0afiNYokIks+U
	3SOYYv4g80Jp7QF/8GnQeTkOA+vuwVFFLJZfRb9KEXX9SGjbh7vZCMu9YrxQ063d/Uxe
	gpn2fxk8vH2L9TN+KHMJWBtT8ZIiTz11draQbbIq8j7KaSxVlqSnbPVTV+Ue5CeYlCbH
	eKdbcvZp8IY8lnXUBkletD4I7AzfUPQgU4rsZalcNOSLEpa/y/eRr/Z/dxFrB8E7ZnTz
	zbFyC2IjVEHskHrnUg4qJZGCGW/YIPqphVUevO5ow7sk+pDUp27mAWAMT5QjGF/6+eZz
	SywA==
X-Gm-Message-State: APjAAAXpWdDVVK20PEvh5QXX0azyMoN7XwzhmUpmkLppW37Tz8wkc5pq
	ZuPhFjw0elATHW/ctf3UerffuIjXewfBUXucb2x1XA==
X-Google-Smtp-Source: APXvYqxjhCh9yGsgPZvL26ZTKainkCS1uUt+HwhnnpkVRlPVqK1cb3mkTyjwHMbE5PtqWps0nSUvELEDg/mqPPXtYy8=
X-Received: by 2002:a05:660c:2c5:: with SMTP id
	j5mr536608itd.154.1554846801380; 
	Tue, 09 Apr 2019 14:53:21 -0700 (PDT)
MIME-Version: 1.0
References: <20190404145455.25872-1-jeffrey.l.hugo@gmail.com>
	<20190404165729.ffjrumfp63yq3g6t@tomti.i.net-space.pl>
	<20190405030657.5vmqjvr2dtex6vvi@bivouac.eciton.net>
	<a6bc0b5c-6274-b465-5903-e5cdc0889c9b@csgraf.de>
	<20190408095635.kxny3zhlnlozyaee@bivouac.eciton.net>
In-Reply-To: <20190408095635.kxny3zhlnlozyaee@bivouac.eciton.net>
From: Ard Biesheuvel <ard.biesheuvel@linaro.org>
Date: Tue, 9 Apr 2019 14:53:11 -0700
Message-ID: <CAKv+Gu__WKx0+XZCBCLpkA_tD0_6hwxP+jMgEttdnjSr7cizYA@mail.gmail.com>
Subject: Re: [RFC] arm64/linux/loader: Use EFI CODE allocations for the linux
	kernel
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Alexander Graf <agraf@csgraf.de>,
	The development of GNU GRUB <grub-devel@gnu.org>, 
	Daniel Kiper <dkiper@net-space.pl>,
	Jeffrey Hugo <jeffrey.l.hugo@gmail.com>, 
	Ard Biesheuvel <ard.biesheuvel@linaro.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::12d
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
X-List-Received-Date: Tue, 09 Apr 2019 21:53:25 -0000

On Mon, 8 Apr 2019 at 02:56, Leif Lindholm <leif.lindholm@linaro.org> wrote:
>
> On Mon, Apr 08, 2019 at 12:19:05PM +0300, Alexander Graf wrote:
> > On 05.04.19 06:06, Leif Lindholm wrote:
> > > This does bring to mind the clunkiness of the above. Marking
> > > *everything* executable bypasses the improved security provided by the
> > > firmware. Should I register a bug on Savannah to address this?
> > > (blatantly not for the upcoming release)
> >
> > I quite frankly don't understand why we need to mark the PE binary as
> > CODE in the first place. I thought the whole point of invoking the UEFI
> > loader protocol was to ensure that the placement of sections from that
> > binary into CODE/DATA happens properly?
>
> You have a point, but I don't think Jeffrey found this through code
> review.
>

Whether a region is R-X, RW- or RWX and whether a region is carved out
of Efi*Code or Efi*Data memory are two different things. The sections
of a PE/COFF image need to be contiguous in memory, and you cannot
expect the heap allocator to return contiguous regions for separate
Efi*Code and Efi*Data allocations, so the memory holding a PE/COFF
image should be allocated in a single call.

So usually, we allocate Efi*Code regions for executable images (wbich
are guaranteed to be RWX when created) and rely on the
SetMemoryAttributes() DXE services to remove either the W or the X bit
depending on the nature of the section. This obviously leaves a small
window where RWX memory exists, but this is the best we can do without
violating the UEFI spec.

> It is possible that my belt-and-braces approach of both adding a
> memory mapped device path and setting SourceBuffer breaks assumptions
> in the UEFI implementation.
>
> Jeffrey - could you try changing
>   status = b->load_image (0, grub_efi_image_handle,
>                           (grub_efi_device_path_t *) mempath,
>                           (void *) addr,
>                           size, &image_handle);
> to
>   status = b->load_image (0, grub_efi_image_handle,
>                           NULL,
>                           (void *) addr,
>                           size, &image_handle);
> and see if that makes the problem go away without changing the
> allocation type?
>
> > Or are we not calling LoadImage?
>
> We are.
>
> /
>     Leif

