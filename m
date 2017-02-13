Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cdLsr-0003nT-8u
	for mharc-grub-devel@gnu.org; Mon, 13 Feb 2017 14:01:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57240)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cdLso-0003lQ-Re
	for grub-devel@gnu.org; Mon, 13 Feb 2017 14:01:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cdLsl-0008O7-AS
	for grub-devel@gnu.org; Mon, 13 Feb 2017 14:01:54 -0500
Received: from mail-lf0-x241.google.com ([2a00:1450:4010:c07::241]:33147)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cdLsl-0008LA-3n
	for grub-devel@gnu.org; Mon, 13 Feb 2017 14:01:51 -0500
Received: by mail-lf0-x241.google.com with SMTP id x1so9337693lff.0
	for <grub-devel@gnu.org>; Mon, 13 Feb 2017 11:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=3HIm2Fb5BEAfATlgBZqetufmJe8WU388456cAdTc23k=;
	b=A7/TtFVWRfrmy9/pYL0Px09MB7UN9CF+59nGgkZwhvEX8xQ5F0mrgGIAkrifgkFmWi
	N+/++5MF5EPgEolWrJdEZswRc7jwSToWkLhKTSf4CcsxR3lRyqPJIu9WnIdFz81Hcuuy
	UObeAkFR7ACAYToqad5X/3xI47HojGHCfdhT5NQxZySNXlO70snKhOMjiPsj9BlN7+2f
	RyoSMUJGshSXbFj3crbpPRr4tPfY5N9hcB2nytfVukGOjWRivoxThrUFy1bPrpLbVR3U
	h9+gkLsVDmgIg/vOsKcTionFhLOVxFbIYU1i+Q+3KMajT3EePfDuU/stiWg+mk4afvMF
	FYsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=3HIm2Fb5BEAfATlgBZqetufmJe8WU388456cAdTc23k=;
	b=FdfZJxlHDedOUfSKQe/tn8BDdMWSuYopvgesE+VHIK2dr3NXP0LdyU9k42xAddz5O8
	FcRSOUt8gEQQtLifLO3gIraUtHUviFMMvOut++6RoibFpklFlxxMJl1xdw7EGgWxXwQM
	/lf2RFmShuQDN6eELO7IL8vTM6RUF17d/0OnAxVfbssJ98BIedmxsesBttrpEnGTEUo9
	7kJrPv78YL29GzGTmgmmhCIzsMEaSga+Y/qAqrMOFEZ3DnTHhjsBjyQmVK2TZnKxLke3
	WNfDWWS+v5yKnzcw6oZzGZirskdgcwukMaCpUsWmaIgEQbp3S4n6AVX4oYQqc5YRVCp4
	JFSg==
X-Gm-Message-State: AMke39nZZEPm/FmR61n2SILSSgQMNQURUZ+jxLPKdgI/1ITpzGEknmfkpfSHqo++yUGUKg==
X-Received: by 10.25.21.96 with SMTP id l93mr6955552lfi.136.1487012508375;
	Mon, 13 Feb 2017 11:01:48 -0800 (PST)
Received: from [192.168.1.6] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129])
	by smtp.gmail.com with ESMTPSA id b7sm2889849lfe.33.2017.02.13.11.01.47
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 13 Feb 2017 11:01:47 -0800 (PST)
Subject: Re: [PATCH v2] mips64: Add support for 64-bit MIPS.
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20170213155750.25852-1-wangr@lemote.com>
Cc: Heiher <r@hev.cc>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <ec2de9f4-a1dc-103c-6408-a564799427d9@gmail.com>
Date: Mon, 13 Feb 2017 22:01:46 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <20170213155750.25852-1-wangr@lemote.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::241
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
X-List-Received-Date: Mon, 13 Feb 2017 19:01:55 -0000

13.02.2017 18:57, wangr@lemote.com пишет:
> From: Heiher <r@hev.cc>
> 

Before going in more depth for review, could you give more details which
platforms are using it, what ABI is targeted (n64? something else?) Is
MIPS going to be included in official UEFI spec?

