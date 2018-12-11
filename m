Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gWgtD-0008AI-ON
	for mharc-grub-devel@gnu.org; Tue, 11 Dec 2018 07:11:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54456)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gWgt9-00087Q-Q6
	for grub-devel@gnu.org; Tue, 11 Dec 2018 07:11:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gWgt8-0001Ow-Sa
	for grub-devel@gnu.org; Tue, 11 Dec 2018 07:11:47 -0500
Received: from mail-wm1-x342.google.com ([2a00:1450:4864:20::342]:54274)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gWgt8-0001OE-JX
	for grub-devel@gnu.org; Tue, 11 Dec 2018 07:11:46 -0500
Received: by mail-wm1-x342.google.com with SMTP id a62so1963513wmh.4
	for <grub-devel@gnu.org>; Tue, 11 Dec 2018 04:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=cN8HaO+UgLHahdPPnU06kmOJWleB0pK1HR056nUgQkA=;
	b=NMe3m2vaUuPyeeqg+BVioUQx8ANKYKNy61fztK4k7EHDmJXD8lnXtO2/NAe4RFH62+
	1UcFDhOwXd8dRJf6NYB7knJMAMXfm3jDBU9u/PjrRx5fiinvSuD5oO+OhNbuaUlPY8nW
	lzewFd8mLXVM4PCDH+1AAmnUqlNBDv6/K6Z9I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=cN8HaO+UgLHahdPPnU06kmOJWleB0pK1HR056nUgQkA=;
	b=E5kWXoAEvEpkKzggGxgm7WRdGfqns5q3Im2FY8psn9VGe9M5+RLtWZJ1ZZqNHVDx5C
	Zyv56lHyWtrQY/UnwMgCEFglXimLT8eaT4bgSAD8xhpRKuF2+hb1aqX7ZSXJaeKHiFXE
	5P+5mfKtjOQd6JrGmVliFTesm/2PblIcQ55fQZ95wLzUZJnhixPw1lvkM83NiTCikjvv
	b+MARvbCUE0IxxrgPI8Kz8kacOZgvyxg2LQVWG16hN4RHddo+db0/0/nErdZnZafqlHg
	xD1l34lpWPnhhmSFbFo74J7LdQRi9302u8POR5WxuKCTK7CfiRqgUkZ2v1WXY05glzHN
	ntzQ==
X-Gm-Message-State: AA+aEWZuje7hZY08G20rS868Aeu4APV96BNQ7zMfK9AkIhjH2hPoCE3u
	WMFWbXsBdGJn7Y4sN0gC5mEiIQ==
X-Google-Smtp-Source: AFSGD/W3mrPTpabXfqlxL2gAinmLpi1JY0YTN5+9mx5rysd4Q/k3P9x5RnUeEiWpADKgkHfP8T4pXg==
X-Received: by 2002:a1c:d7d3:: with SMTP id o202mr2189436wmg.135.1544530305233;
	Tue, 11 Dec 2018 04:11:45 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	x81sm1858744wmg.17.2018.12.11.04.11.44
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 11 Dec 2018 04:11:44 -0800 (PST)
Date: Tue, 11 Dec 2018 12:11:42 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
	Jon Masters <jcm@redhat.com>, Ard Biesheuvel <ard.biesheuvel@linaro.org>,
	Nicolas Dechesne <nicolas.dechesne@linaro.org>
Subject: Re: [PATCH 0/2] arm64: Support HP Envy X2
Message-ID: <20181211121142.aohxbls242qyisrk@bivouac.eciton.net>
References: <20181128143107.37583-1-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181128143107.37583-1-agraf@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::342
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
X-List-Received-Date: Tue, 11 Dec 2018 12:11:50 -0000

On Wed, Nov 28, 2018 at 03:31:05PM +0100, Alexander Graf wrote:
> I got a new toy this week: An HP Envy X2 system. This is one of those shiny
> new Qualcomm Snapdragon based Windows tablet/notebook hybrid things.
> 
> While running Windows on those is actually not a terribly bad experience now
> that WSL is out, I would like to see Linux run on those as well in the future.
> 
> Unfortunately as far as I'm aware so far nobody was able to run self built
> binaries on the built-in UEFI version.
> 
> Turns out, it's a problem with aligning the start of the header to 4k. Once
> we do that, binaries can be loaded just fine and run.
> 
> So to maintain compatibility with that device, this patch set just bumps the
> header alignment to 4K always on arm64-efi. This shouldn't hurt too much for
> not affected targets and allows us to have a single grub binary that can then
> chain load Linux properly.

After further conversations with HP, they appear to be doing this in
order to be able to enforce no-execute properties on the image
header. Also, it seems Visual Studio always does this.

So if you could tweak your set to refer to this aspect rather than a
specific platform, drop mentions of HP Envy from other than the cover
letter, and use EFI_PAGE_SIZE rather than 4096 in 2/2, I think this
change is the right thing to do.

We're going to move to this being the default for AArch64 in EDK2:
https://lists.01.org/pipermail/edk2-devel/2018-December/033708.html

(That the Envy X2 shouldn't hang silently on encountering a
non-4K-aligned code offset is a different story, and an ongoing
conversation.)

/
    Leif

> 
> Alex
> 
> Alexander Graf (2):
>   mkimage: Simplify header size logic
>   mkimage: arm64-efi: Align first section to page
> 
>  util/mkimage.c | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
> 
> -- 
> 2.19.0
> 

