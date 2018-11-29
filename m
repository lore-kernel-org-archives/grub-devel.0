Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gSIDa-0003GZ-Ix
	for mharc-grub-devel@gnu.org; Thu, 29 Nov 2018 04:02:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54437)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gSIDW-0003D7-KT
	for grub-devel@gnu.org; Thu, 29 Nov 2018 04:02:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gSIDV-0003jQ-Pt
	for grub-devel@gnu.org; Thu, 29 Nov 2018 04:02:38 -0500
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341]:56224)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gSIDV-0003ij-Co
	for grub-devel@gnu.org; Thu, 29 Nov 2018 04:02:37 -0500
Received: by mail-wm1-x341.google.com with SMTP id y139so1366988wmc.5
	for <grub-devel@gnu.org>; Thu, 29 Nov 2018 01:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=Gc2PPbVsnG6OttzpzLX53PQs1kJ8PJAm+blGX0d0PCA=;
	b=hf0a88Tc5a5k/8nyeNqnh9AGPUxmzAQIgRFPcqI1V8qlAIW/MKfuHGtnpuzxmiINbZ
	2ihaoxa4thyLvwrugvNBfrn7ZKXQe1Gc5vZyRrVC+xRJEG0wQA50/MXr5UcmYWZDdpOA
	585ehTyIbFVx2PHVKgBnDc4nGN8e5eoKAP9pU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=Gc2PPbVsnG6OttzpzLX53PQs1kJ8PJAm+blGX0d0PCA=;
	b=oa2XIH030apCqMDmcef8hAVeyenPYmehJthYXVAdvxPsOPnwMg/KVSckX20chNDaFa
	XQ3MfkIqLEpcl/0YistTA89XDTcQ3laLlLxubHkogLiW3tuP57UesNwAUizLqtWRfW8i
	FvOlHqIq44SmFyK5DiQBa6VIiv0qSokyx+mOtS2xu6TuhX/3AcGXCGr2B28YUlWmyjVO
	cWRyUxtqgTCXi3fF6SCaXjx5+yDHXnv3zWiseuXwzCFRivbhdacBCw/c4cQlIyFB52Os
	UxxbqSyiBUvDR8cjhB6YZjoxgATHr3O4zlRGgP6FH4+zacA5Ulkstkz8v97SrKfxDzz7
	GxDw==
X-Gm-Message-State: AA+aEWZORSJ29GlrSQoeOLxU7kcrQz+JKQrxuRp6Qmbcv2MxYEn4/iy6
	mAt/hVbmVl5sPS/hcsQCYPY0Qg==
X-Google-Smtp-Source: AFSGD/UTVye/a4GyxcoJjwXqItnx3KyPEd7ufg6i8lvmojlmL+oD8UrU8C7GlHwH2WFrx07ATcx6TQ==
X-Received: by 2002:a7b:c8d7:: with SMTP id f23mr732116wml.121.1543482155823; 
	Thu, 29 Nov 2018 01:02:35 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	b129sm1010160wmd.24.2018.11.29.01.02.34
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Thu, 29 Nov 2018 01:02:35 -0800 (PST)
Date: Thu, 29 Nov 2018 09:02:33 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
	Jon Masters <jcm@redhat.com>, Ard Biesheuvel <ard.biesheuvel@linaro.org>,
	Nicolas Dechesne <nicolas.dechesne@linaro.org>
Subject: Re: [PATCH 0/2] arm64: Support HP Envy X2
Message-ID: <20181129090233.urzghd7xoa7w5sn5@bivouac.eciton.net>
References: <20181128143107.37583-1-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181128143107.37583-1-agraf@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::341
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
X-List-Received-Date: Thu, 29 Nov 2018 09:02:41 -0000

Hi Alex,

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

Nice job!
 
> So to maintain compatibility with that device, this patch set just bumps the
> header alignment to 4K always on arm64-efi. This shouldn't hurt too much for
> not affected targets and allows us to have a single grub binary that can then
> chain load Linux properly.

While I really appreciate this work, let's start by trying to get HP
to fix their device. Shouldn't be too hard to get a firmware update
rolled out.

Then we might want to add a test to now-opensource UEFI SCT :)

I'm going to be a bit busy today, but will put together a simpler
proof-of-concept (i.e. edk2 HelloWorld) tomorrow and test on my own
Envy X2, and send it to HP.

Regards,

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

