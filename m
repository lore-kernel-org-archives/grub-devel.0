Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hY9tV-0004oF-Uk
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 09:54:29 -0400
Received: from eggs.gnu.org ([209.51.188.92]:59085)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hY9tT-0004mA-F7
	for grub-devel@gnu.org; Tue, 04 Jun 2019 09:54:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hY9tR-00054X-JD
	for grub-devel@gnu.org; Tue, 04 Jun 2019 09:54:26 -0400
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341]:50957)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hY9tQ-00050o-KR
	for grub-devel@gnu.org; Tue, 04 Jun 2019 09:54:25 -0400
Received: by mail-wm1-x341.google.com with SMTP id f204so173090wme.0
	for <grub-devel@gnu.org>; Tue, 04 Jun 2019 06:54:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=9VtKmcmFMzLcj70Nhx6u5g3ji9WDg7DwgQlFW0elw00=;
	b=eOwt801Qob2BYKyvGu2aDgKma6n/nRbbcGGwJKDKcvJtnbIdOytkyUJWZu30hE0nUN
	ke4hOErh7Z5NxdofmJoxNtbL0AUK3rL1tF5oJr3bTRuYWvrQgZgGqy0s59jjz4tV6eTq
	h3Jn+mG9z9p0waI4o9I7IPUubIwtpnI64DH+s7kg4mUNtytil+yN9OZ0H8K+v4hK4MwC
	vWA3Ubt+RdItc8JC9VYdgVJ8VHox2dEdsqjNFDC3+U/9nz7b89lnClpmPAIwJdxA5Jl+
	ya1fgk5PdwMSeYblkPExfFAQx+NAtmYiick8tBZv1KYF3zaRmQiQJlrp2TvYxqSJkJkE
	ZJUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=9VtKmcmFMzLcj70Nhx6u5g3ji9WDg7DwgQlFW0elw00=;
	b=rnzaheVYkiOvFT18xo4TCBOSf75416rgK6ocmnOUFiKVQi/5evt+zO4RiBotull3Xb
	hYO+qI26NmISIAZichZIXc28TYOYdAc6weCf0pwKyYJkZNrXxBW5qgwCVoz/Qudttqqv
	YDSbNbxqWUX8csn7ZDngHAoI4sSPoHiWJVwFANQBmDtKusufHZhc1lOtDOyo8hlyxyhs
	9lMmksM+93afAHGaUTwjOmHGyyRkaRcA4xcl8Rd/nPYPya11FVnubQ42MuJSGNLt4B7R
	N8NMlMm9wz7VwevrN2SwmAx9r+cBQ7RSzA2qklPpbBCIvmW6lDRJoyrCHUl0VUO+WyB8
	I7pg==
X-Gm-Message-State: APjAAAVp3oh2Uwh7mHxqy48Z3cxMXac/pvXehvaAe6YvJuO87xZrJOrm
	G3OT20ISFifEpLU80VS3g/gmLw==
X-Google-Smtp-Source: APXvYqzO7uKVQ3D1pb9I2IiWH2JF2FbGH+dA8atBgp7s3qT44eo5JmJQdd6W8EX/2aItT3twYWnHDA==
X-Received: by 2002:a05:600c:254b:: with SMTP id
	e11mr16894358wma.171.1559656462719; 
	Tue, 04 Jun 2019 06:54:22 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	f2sm19182178wme.12.2019.06.04.06.54.21
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 04 Jun 2019 06:54:21 -0700 (PDT)
Date: Tue, 4 Jun 2019 14:54:20 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Alexander Graf <agraf@csgraf.de>, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 10/10] travis: Disable IA64 target
Message-ID: <20190604135420.rofjhkspturhwty5@bivouac.eciton.net>
References: <20190604102734.1525-1-agraf@csgraf.de>
	<20190604102734.1525-11-agraf@csgraf.de>
	<20190604133409.baortrczp2dwmgbw@bivouac.eciton.net>
	<30a09574-6b3b-2a4c-3fbd-e7a24d7ab606@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <30a09574-6b3b-2a4c-3fbd-e7a24d7ab606@physik.fu-berlin.de>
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
X-List-Received-Date: Tue, 04 Jun 2019 13:54:28 -0000

On Tue, Jun 04, 2019 at 03:37:39PM +0200, John Paul Adrian Glaubitz wrote:
> On 6/4/19 3:34 PM, Leif Lindholm wrote:
> > I am reasonably convinced this was simply neglected when d8901e3ba1
> > ("cache: Fix compilation for ppc, sparc and arm64") was pushed.
> > (And I don't believe ia64 has been buildable since.)
> 
> *cross*-buildable. It's build absolutely fine naively.

GRUB's configure script accepts (and handles) the --target= option,
which means it considers itself to be a tolchain - with grub-mkimage as
the linker.

(And hence I have a bad habit of including "running grub-mkimage to
actually resolve symbols" when I talk about building grub.)

Yes, this greatly complicates testing.

/
   Leif

