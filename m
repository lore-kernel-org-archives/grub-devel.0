Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hjiq5-0001tj-Ly
	for mharc-grub-devel@gnu.org; Sat, 06 Jul 2019 07:26:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53904)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <leif.lindholm@linaro.org>) id 1hjiq2-0001qX-OS
 for grub-devel@gnu.org; Sat, 06 Jul 2019 07:26:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <leif.lindholm@linaro.org>) id 1hjiq1-00024T-1q
 for grub-devel@gnu.org; Sat, 06 Jul 2019 07:26:42 -0400
Received: from mail-wm1-x344.google.com ([2a00:1450:4864:20::344]:40713)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
 id 1hjipz-00020J-IQ
 for grub-devel@gnu.org; Sat, 06 Jul 2019 07:26:40 -0400
Received: by mail-wm1-x344.google.com with SMTP id v19so11988668wmj.5
 for <grub-devel@gnu.org>; Sat, 06 Jul 2019 04:26:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
 h=date:from:to:cc:subject:message-id:references:mime-version
 :content-disposition:in-reply-to:user-agent;
 bh=z2IlflU6GCr602KpzhCA2gce/JC5CYFPmU8MAkCak38=;
 b=NHxlMFXLc4VDU9qk8t5kadU1wh2hP98SJFkJxvqLOFmd6Ntz2GvRKQ0DYHdUgbYeTt
 DHHNvlY8l9VKIqQnGJeFyKqIMfRYOu1l6ezn176VLHTE/k4s28N5k7vkpykm6yPvhpVq
 6qH+bTRl68N8yvUxuHK9jA8RhdBAFruTz932WkTx/wI+PPEsVfQAiRliIngqxAsdrUa7
 Ewl3uYELMZe9DXGgbLD8yeDSDHvptjDE2VIBhEiMHvoinVSQBJJyDoTxbDCLN8z0nyAO
 CzSd78/clF/RzQJuX7DUj2gxdIDtNSBfNPFR3dcKgeqamb4bnQ6r/q/lxWVLP2CplHwg
 BR1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to:user-agent;
 bh=z2IlflU6GCr602KpzhCA2gce/JC5CYFPmU8MAkCak38=;
 b=JyJyi8YHMVvtSX8peAjFhpEm478b5V3cJYA2s15dy/ca9db4dr7h/tE9HvHXBur+/k
 xFFHC9kYKNeD+cQRriGj0waw2UcSuBVQeB3/khEe54Ow2RSrwp07m2vBM+tOa1t3wneM
 xJInNwJSkzTuZf5UT3qFWdSUYjmhwRLd5w3godEmISxEaQJdAJIc5Bbva2rfWHN2v1BJ
 leibIQLUP4w4fIYLmhvl/11qkM6Nyv7HqQ0yUExUOlHYaj6AhLO3JAx/vpRf6dXVp7xf
 bJusmcaTq03X8M9/Jn11eZcaUE4dO4dVsTR0j7gh2OrCiZMHyrzkvc/IG04nmg9T1o1V
 2k4g==
X-Gm-Message-State: APjAAAWjPftLHfrUf9PXYlI0baStkZcedVaEHFUeZJ9W8lUFCYpADH6h
 jxIX8ltCybnhaLHzqqRERh58dw==
X-Google-Smtp-Source: APXvYqzbeuyDfuqnqVMYrxRyAsC+GPf9R3hfhglaBjlhk2ahY7XPngdQWYob3jU5pxKIdKNVGDRs5w==
X-Received: by 2002:a1c:345:: with SMTP id 66mr8126000wmd.8.1562412397727;
 Sat, 06 Jul 2019 04:26:37 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
 [2a00:1098:0:86:1000:23:0:2])
 by smtp.gmail.com with ESMTPSA id c6sm11126968wma.25.2019.07.06.04.26.37
 (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
 Sat, 06 Jul 2019 04:26:37 -0700 (PDT)
Date: Sat, 6 Jul 2019 12:26:35 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Dimitri John Ledkov <xnox@ubuntu.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, paravoid@debian.org,
 aarch64-laptops@lists.linaro.org
Subject: Re: [Aarch64-laptops] [PATCH v7 2/2] Add a module for retrieving
 SMBIOS information
Message-ID: <20190706112635.buosuvdyivtqnqdr@bivouac.eciton.net>
References: <87ef34zm0i.fsf@gmail.com>
 <CANBHLUjjJNVFXmPnNkTh9_p+J96_eMAtweM4O=eahj768g96HA@mail.gmail.com>
 <20190706112317.nmwg7i7cm76c4zjo@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190706112317.nmwg7i7cm76c4zjo@bivouac.eciton.net>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::344
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 06 Jul 2019 11:26:44 -0000

On Sat, Jul 06, 2019 at 12:23:17PM +0100, Leif Lindholm wrote:
> > Another use case is aarch64 laptops effort. We have the same kernel,
> > and the same image bootable and usable across 4 different laptop
> > models, with the only difference between them being the DTB to load.
> > I was looking at how I can distinguish between the four models and
> > automatically pick the right dtb. I did see these patches and was very
> > sad when I found out that they didn't get merged.
> 
> I very much don't want us to depend on aarch64-laptops-special-sauce
> though, so while I want this functionality in GRUB, I do not consider
> the aarch64-laptops project an argument for that.

Sorry, the above may have come across more arrogantly than intended:
I mean it is not an argument for that *for me*, clearly others may
have different opinions.

/
    Leif

