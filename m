Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hY9a4-0008I5-6l
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 09:34:24 -0400
Received: from eggs.gnu.org ([209.51.188.92]:54380)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hY9a0-0008H3-W6
	for grub-devel@gnu.org; Tue, 04 Jun 2019 09:34:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hY9Zw-00009X-96
	for grub-devel@gnu.org; Tue, 04 Jun 2019 09:34:18 -0400
Received: from mail-wm1-x343.google.com ([2a00:1450:4864:20::343]:54280)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hY9Zu-00005Y-7y
	for grub-devel@gnu.org; Tue, 04 Jun 2019 09:34:14 -0400
Received: by mail-wm1-x343.google.com with SMTP id g135so69524wme.4
	for <grub-devel@gnu.org>; Tue, 04 Jun 2019 06:34:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=luHl1kGzn38zlNTp2Zl+Wug/NREkFQ6Qf2NVexAH4yw=;
	b=DppRBJ5cxIehqxf8MhIyUJsBz86Ab4f80x8eeECk7gBx9mQbmyhTnQFMRNYAR4PBC9
	YtCvWwDoWFithXHnmzFuqrTQnrKORNLd/ZG1tPjH6AxNgB4T3/G+Lkv8cGpoMcVYR+DJ
	40uMROvtH23iQmmeNY94Lo1oL6xZziz2QXHKfjcw6wsLAfs4XRcbeBYFgRMbj8uFw6X/
	XGdsbEieNjkdjzdGHyEhNaUNuktlI0BZtA9VyDxMAYe/nXjumvbhPJU1uJF1jfc+19hP
	o4JjP5cCclJGawqSPPLrIkkqp4mfJUfT30HeFUk9f4JF40B0Nn05J5O6idPh9LHI/aFE
	X/Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=luHl1kGzn38zlNTp2Zl+Wug/NREkFQ6Qf2NVexAH4yw=;
	b=eLQXSIgYJC2FE9KhdEi/awnzzCh6Kt4ue/on5N6XSQU+fHxo2xU+e/BbR3bZV6Wnoa
	2uZLfI5axLQYFysVP1N2BDwCNUmN/MjoDvSSoqPXNQbAt8H81l1tKwaMK2FxkTu+HFTF
	VZa1qsGSgQhd1LRIHfcAAHgelroaOm9U/phdexd1WcSXyS7UlCAitG76/NwBpHm3IiRX
	gVwfsjJm8DYIqdLT/epMXX9kEesYPEw7Tl+rAuene1CmpRDfhDxYC8xUoMPbWOcrU90M
	Vn7ePQSFRo4uihW0MV3TOFGKUZheOHMOINywF+mxaIhmqHRr+w65q8L/lI0r89yRTMuU
	mUfw==
X-Gm-Message-State: APjAAAWPbi6ERbfBrz/VYGQ8refSgCBSB88+RFn5BzQizeje0VNtPK/O
	PNBaBfyy6WLRuP9OFihxsYE9Og==
X-Google-Smtp-Source: APXvYqwg0WPLhNYUIfs39f8BqXlI5VcXrICrL7m9nUpRoczbQI3zLAGUWKLyo/ndyhqZBR2vlN1Lww==
X-Received: by 2002:a1c:cc0d:: with SMTP id h13mr8570121wmb.119.1559655252321; 
	Tue, 04 Jun 2019 06:34:12 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	s10sm12561356wrt.66.2019.06.04.06.34.11
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 04 Jun 2019 06:34:11 -0700 (PDT)
Date: Tue, 4 Jun 2019 14:34:09 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@csgraf.de>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 10/10] travis: Disable IA64 target
Message-ID: <20190604133409.baortrczp2dwmgbw@bivouac.eciton.net>
References: <20190604102734.1525-1-agraf@csgraf.de>
	<20190604102734.1525-11-agraf@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190604102734.1525-11-agraf@csgraf.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::343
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
X-List-Received-Date: Tue, 04 Jun 2019 13:34:22 -0000

On Tue, Jun 04, 2019 at 12:27:34PM +0200, Alexander Graf wrote:
> The IA64 target currently does not compile due to the following error
> message:
> 
>   grub-mkimage: error: undefined symbol grub_arch_sync_dma_caches.
>
> If anyone cares enough about IA64 to fix it up, be my guest and revert
> this commit afterwards. For now, we really need to move forward with
> a fully successful travis run to ensure that we catch regressions early
> on.

I am reasonably convinced this was simply neglected when d8901e3ba1
("cache: Fix compilation for ppc, sparc and arm64") was pushed.
(And I don't believe ia64 has been buildable since.)

Adding (__ia64__) to that conditional makes the mkimage step work.
Unless someone convinces me differently, I'll submit that as a patch.

/
    Leif

> Signed-off-by: Alexander Graf <agraf@csgraf.de>
> ---
>  .travis.yml | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/.travis.yml b/.travis.yml
> index b63a992aa..5367ca15b 100644
> --- a/.travis.yml
> +++ b/.travis.yml
> @@ -108,10 +108,13 @@ matrix:
>        env:
>          - GRUB_TARGETS="sparc64-ieee1275-aout"
>          - CROSS_TARGETS="sparc64-linux"
> -    - name: "ia64"
> -      env:
> -        - GRUB_TARGETS="ia64-efi"
> -        - CROSS_TARGETS="ia64-linux"
> +    # IA fails with the following error currently. If anyone cares about IA64
> +    # testing, please reenable it after resolving the problem:
> +    #    grub-mkimage: error: undefined symbol grub_arch_sync_dma_caches.
> +    #- name: "ia64"
> +    #  env:
> +    #    - GRUB_TARGETS="ia64-efi"
> +    #    - CROSS_TARGETS="ia64-linux"
>      # MIPS fails with the following error currently. If anyone cares about MIPS
>      # testing, please reenable it after resolving the problem:
>      #    configure: error: could not force big-endian
> -- 
> 2.16.4
> 

