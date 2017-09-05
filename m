Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dpJFl-0000DG-02
	for mharc-grub-devel@gnu.org; Tue, 05 Sep 2017 15:11:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32836)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dpJFe-000087-VS
	for grub-devel@gnu.org; Tue, 05 Sep 2017 15:11:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dpJFa-0005Gk-AW
	for grub-devel@gnu.org; Tue, 05 Sep 2017 15:11:10 -0400
Received: from mail-wm0-x22a.google.com ([2a00:1450:400c:c09::22a]:35291)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dpJFZ-0005E7-RE
	for grub-devel@gnu.org; Tue, 05 Sep 2017 15:11:06 -0400
Received: by mail-wm0-x22a.google.com with SMTP id f199so2735008wme.0
	for <grub-devel@gnu.org>; Tue, 05 Sep 2017 12:11:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:mime-version:content-disposition
	:user-agent; bh=KUnKTUhdoWpHN0Eo7zWwJ0emfZRrLX2A3y+DqSVd4K0=;
	b=WnK6kdrHkmiJCX7asWnWkmtbI0MZIcsEDU/DU8DqyEFBjuPG58zo2v3XWr5vnUiBoG
	ygXqwxrkcTAvs5ETbFeKs4cN+KHr7wShu5FK+9TDxr8xErn1TPrZNWyVI8j6a2krRxix
	lI7ZzK74oEH8glao2I6YL3Yc32Kz0AQE5+FfE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:mime-version
	:content-disposition:user-agent;
	bh=KUnKTUhdoWpHN0Eo7zWwJ0emfZRrLX2A3y+DqSVd4K0=;
	b=YiX66DBPOhROq2+te4qpMj8wkxH2QB2YPKeFeVhfesEhu1qkvgOINt1Nq0I+FNBEN9
	lfHfRZjTnr5jorb34preK2izV9AAY6Fls2livqTppc3ciHAHmVSc8A6ta01ya0akL8/z
	ldjGc+I9FnoSIqImCbf1QQuUlRGN6avDVFsY1rWTdd57lBTShuaJV5QJbGVxvJsnxoOY
	27+FIVRrnE7eQcTpEOGT5Quigmq4IJbGBb8SOben8vB/8tmqzvPysqGB27VKvl8Fsaag
	Rw2SeD3PIepydIshusgjdyMjLTqV0yLBB67Ppfr8pICkz0OxL9GjefCxA4U4le49rx4V
	Zw1g==
X-Gm-Message-State: AHPjjUiHe3lPoBjMZ9kfwpTMSsTBqmalhXon3+Oh5gPX7tFEWtaSAIIB
	oSV2D6u9Yn670+pHr2119w==
X-Google-Smtp-Source: ADKCNb6F1vw+VW5triwYOT5wZ5a2WQzfnbJM0SNzUeJM/lYk5DvMAxG7A2VnNFo1AvW35u3l7mifbw==
X-Received: by 10.28.224.4 with SMTP id x4mr7424wmg.85.1504638662976;
	Tue, 05 Sep 2017 12:11:02 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	g13sm1604322wrg.63.2017.09.05.12.11.01
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 05 Sep 2017 12:11:02 -0700 (PDT)
Date: Tue, 5 Sep 2017 20:11:00 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: master broken?
Message-ID: <20170905191100.sx4czyfcck6p4m6m@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22a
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
X-List-Received-Date: Tue, 05 Sep 2017 19:11:15 -0000

Hi,

Preparing a new prerequisite set for the ARM* EFI changes, I find
myself to test build any of the x86 targets after

21e4a6fa0 multiboot: disentangle multiboot and multiboot2

Build fails with
loader/multiboot_mbi2.c:25:29: fatal error: grub/multiboot2.h: No such file or directory  #include <grub/multiboot2.h>

For now, I will submit the set rebased to the commit before that.

/
    Leif

