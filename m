Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hDUcS-0005hT-J3
	for mharc-grub-devel@gnu.org; Mon, 08 Apr 2019 09:47:28 -0400
Received: from eggs.gnu.org ([209.51.188.92]:46369)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeffrey.l.hugo@gmail.com>) id 1hDUcQ-0005ff-58
	for grub-devel@gnu.org; Mon, 08 Apr 2019 09:47:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeffrey.l.hugo@gmail.com>) id 1hDUcL-0004Y2-Ei
	for grub-devel@gnu.org; Mon, 08 Apr 2019 09:47:26 -0400
Received: from mail-it1-x129.google.com ([2607:f8b0:4864:20::129]:39959)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jeffrey.l.hugo@gmail.com>)
	id 1hDUcL-0004XI-7l
	for grub-devel@gnu.org; Mon, 08 Apr 2019 09:47:21 -0400
Received: by mail-it1-x129.google.com with SMTP id k64so20996852itb.5
	for <grub-devel@gnu.org>; Mon, 08 Apr 2019 06:47:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=giKr4VYLLPIieUEAH+L+y99VWt5VWu+qx0U3K19Fje4=;
	b=grRb/b4q7OiLHDb2qcxjnCLCG8lfzBkSO+TcOsBsRzD8EYiBghEbBLSAUPxDl/MCEW
	FGimnuHDJnwncRgjThEqCC26UNgYBb5PFLw3CgAjfnlfImIjjc5A98iBJbNddJbmEOaZ
	mOrtPrnv2s3ggjvMFztBmOSWKeRvzuT4iKhv18CFLQUuP88AgBw+T5kf9xFhKRcdEQBk
	JFSUMmGiKy5wAvHNMvSSMiu2YfdFYjnmtvi8PrQbW+ykA2ixi1+wOARgsVbyu1Cj2JrR
	btDXlo8/hNP5fr+AD2Nrc53aM1Q7WHMNHk5P5kQhxhsmF3z508/YAbHeIMXYxT/Mo5HG
	E+sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=giKr4VYLLPIieUEAH+L+y99VWt5VWu+qx0U3K19Fje4=;
	b=rMrPlyh/FTobgQwNZoyCl98D+ETKyjaQVdwo/SOQMrrwI9YKFO6TNppCbEEZL/jSIl
	eDNApClH+nQRZEM8bIICBt2pRBh/UymHIGkRMWq3EGVI1Z+fDwy9zJ8CNW/FMEQcBGNA
	9nGdJOC1jtLm7nqYiewYkRNSSdfPeQQsyFA1a2s3iHVy4lyMB3T0PHrLUZ+zNTpX8eHu
	Kr5+Oyf8lqtTFXlXygxZj27wx+RwBb5uwOAuWzVv2siwUXO2qMvL47WY3V6B9LFqSYi/
	we2PpS3LVgnrbkPC0xr4SWWFvTel5rAjNTTBiBLvO1KrLPa5HOjyhxxnEaG0I5wzak3m
	lSHw==
X-Gm-Message-State: APjAAAUutIuCCKlApKFM69m1nerGD9ClOo0DADrHQC/pmOLaIw7qfuMk
	QJXF5C6hfdkq1bl1D45cQYMFK+QeDk19UG3M3aM=
X-Google-Smtp-Source: APXvYqwsUyYmvZZ5Zcx1uKf9pCHQex+jCdsq5D/aw3w8W2iEAtqsvcdvPJTJmhAE3AO+bbkHhMtcY/7fWW/PFaWx7n4=
X-Received: by 2002:a24:4161:: with SMTP id x94mr20717411ita.83.1554731239781; 
	Mon, 08 Apr 2019 06:47:19 -0700 (PDT)
MIME-Version: 1.0
References: <20190404145455.25872-1-jeffrey.l.hugo@gmail.com>
	<20190404165729.ffjrumfp63yq3g6t@tomti.i.net-space.pl>
	<20190405030657.5vmqjvr2dtex6vvi@bivouac.eciton.net>
	<a6bc0b5c-6274-b465-5903-e5cdc0889c9b@csgraf.de>
	<20190408095635.kxny3zhlnlozyaee@bivouac.eciton.net>
In-Reply-To: <20190408095635.kxny3zhlnlozyaee@bivouac.eciton.net>
From: Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
Date: Mon, 8 Apr 2019 07:47:08 -0600
Message-ID: <CAOCk7NrO9xpFAM=8BGvSdXdoC8mjhLgGOoqMOiR-dwevx+Nvhw@mail.gmail.com>
Subject: Re: [RFC] arm64/linux/loader: Use EFI CODE allocations for the linux
	kernel
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Alexander Graf <agraf@csgraf.de>,
	The development of GNU GRUB <grub-devel@gnu.org>, 
	Daniel Kiper <dkiper@net-space.pl>,
	Ard Biesheuvel <ard.biesheuvel@linaro.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::129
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
X-List-Received-Date: Mon, 08 Apr 2019 13:47:27 -0000

On Mon, Apr 8, 2019 at 3:56 AM Leif Lindholm <leif.lindholm@linaro.org> wrote:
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

I'll give that a shot and report back.

>
> > Or are we not calling LoadImage?
>
> We are.
>
> /
>     Leif

