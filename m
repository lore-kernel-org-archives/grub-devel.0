Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hDR1F-00081E-60
	for mharc-grub-devel@gnu.org; Mon, 08 Apr 2019 05:56:49 -0400
Received: from eggs.gnu.org ([209.51.188.92]:49966)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hDR1D-000817-Bu
	for grub-devel@gnu.org; Mon, 08 Apr 2019 05:56:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hDR19-0005Ow-GO
	for grub-devel@gnu.org; Mon, 08 Apr 2019 05:56:45 -0400
Received: from mail-wr1-x444.google.com ([2a00:1450:4864:20::444]:34618)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hDR17-0005NY-Hs
	for grub-devel@gnu.org; Mon, 08 Apr 2019 05:56:42 -0400
Received: by mail-wr1-x444.google.com with SMTP id p10so15610898wrq.1
	for <grub-devel@gnu.org>; Mon, 08 Apr 2019 02:56:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=YOv3zSQ+DeCEmCtYtBTEvks7JRGh8tW+R6o5LQvbh4A=;
	b=GKGbVrtv0YLQtdwJZBp2jCqzve0SKPpjoszGe0qWD5uTEr4yFXBoF6KCrrM/xTp9vV
	Ss9uuj4wUAidbNLpFFCzqHrVYXd4Z4z8EYRXw2tDPgIHRXyUOy40jWKsfnYs7je93AYE
	14jeoa5yQbCO2vwSSLvMDYDepz88Q4fN94pWEYYDqQCXlbFuJsuihZ5/GMuhboSuqeSh
	igxNtO1RRBbC9rEsobCvLfZGyfvM1eFAYEfEnrUQw/2iLh7p3cUQ7WscOUIBNH89xQbF
	iJiZRRvoQFuALHyB8ixG9Hw86dyL72pDXNxIaMzzfZD5jS55qglUDW20IomBC+gC3il8
	Kcbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=YOv3zSQ+DeCEmCtYtBTEvks7JRGh8tW+R6o5LQvbh4A=;
	b=f2W4Xefj/cvbTJCT5w7kg73cncCy76/9SeksRfz7Djio0QYogCsSBpmJpbj//BecZV
	lRQttPKYh7dE0ZHBafsMqLAT+o7KCEU7LnzSc1GH9TXPp3tWPN6ZNI7Y3ntrL9hgHoNF
	iB8OXuVLcZ9DKlaS3rFTEgU7kH822wNGr/3DN81tjBJ/cpVpyOALFMFJFa4LE/oR2sjc
	Zb9s9a6IdrkzDY0+Ggbd62UySQxXgpMeOHexDURRdDFlL86aYCNziLYsxT9kpYeZMlxd
	ImX8HR29CaIeA2wDzrb38BqjJ4Cn0wTsZXVpesREQJ6jCAjk3QFoLavx7CZ9ha+QHAfT
	j9oA==
X-Gm-Message-State: APjAAAX8Q9DX5uh+65SiMpsDFXgzXRh1vMseqjSIvsgXArcCohXMma+5
	4LDcCr24VD4DO1HBNI2VnhSF7Q==
X-Google-Smtp-Source: APXvYqwOG4G5VnqgIxxYGgwqKgml7D1DAxwTFqdHjmfBRcRA8Wqr1T8VqTqYWG5XmIyYIzmVhVrCXA==
X-Received: by 2002:adf:e487:: with SMTP id i7mr13464619wrm.264.1554717398140; 
	Mon, 08 Apr 2019 02:56:38 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	g19sm10259662wmh.17.2019.04.08.02.56.37
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Mon, 08 Apr 2019 02:56:37 -0700 (PDT)
Date: Mon, 8 Apr 2019 10:56:35 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@csgraf.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>,
	Jeffrey Hugo <jeffrey.l.hugo@gmail.com>,
	Ard Biesheuvel <ard.biesheuvel@linaro.org>
Subject: Re: [RFC] arm64/linux/loader: Use EFI CODE allocations for the linux
	kernel
Message-ID: <20190408095635.kxny3zhlnlozyaee@bivouac.eciton.net>
References: <20190404145455.25872-1-jeffrey.l.hugo@gmail.com>
	<20190404165729.ffjrumfp63yq3g6t@tomti.i.net-space.pl>
	<20190405030657.5vmqjvr2dtex6vvi@bivouac.eciton.net>
	<a6bc0b5c-6274-b465-5903-e5cdc0889c9b@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a6bc0b5c-6274-b465-5903-e5cdc0889c9b@csgraf.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::444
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
X-List-Received-Date: Mon, 08 Apr 2019 09:56:48 -0000

On Mon, Apr 08, 2019 at 12:19:05PM +0300, Alexander Graf wrote:
> On 05.04.19 06:06, Leif Lindholm wrote:
> > This does bring to mind the clunkiness of the above. Marking
> > *everything* executable bypasses the improved security provided by the
> > firmware. Should I register a bug on Savannah to address this?
> > (blatantly not for the upcoming release)
> 
> I quite frankly don't understand why we need to mark the PE binary as
> CODE in the first place. I thought the whole point of invoking the UEFI
> loader protocol was to ensure that the placement of sections from that
> binary into CODE/DATA happens properly?

You have a point, but I don't think Jeffrey found this through code
review.

It is possible that my belt-and-braces approach of both adding a
memory mapped device path and setting SourceBuffer breaks assumptions
in the UEFI implementation.

Jeffrey - could you try changing
  status = b->load_image (0, grub_efi_image_handle,
                          (grub_efi_device_path_t *) mempath,
                          (void *) addr,
                          size, &image_handle);
to
  status = b->load_image (0, grub_efi_image_handle,
                          NULL,
                          (void *) addr,
                          size, &image_handle);
and see if that makes the problem go away without changing the
allocation type?

> Or are we not calling LoadImage?

We are.

/
    Leif

