Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cBQKB-00029f-1W
	for mharc-grub-devel@gnu.org; Mon, 28 Nov 2016 13:06:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58832)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cBQK8-000285-LV
	for grub-devel@gnu.org; Mon, 28 Nov 2016 13:06:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cBQK4-0004wa-UB
	for grub-devel@gnu.org; Mon, 28 Nov 2016 13:06:40 -0500
Received: from mail-lf0-x243.google.com ([2a00:1450:4010:c07::243]:36019)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cBQK4-0004vr-HW
	for grub-devel@gnu.org; Mon, 28 Nov 2016 13:06:36 -0500
Received: by mail-lf0-x243.google.com with SMTP id o20so10277975lfg.3
	for <grub-devel@gnu.org>; Mon, 28 Nov 2016 10:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=VEh1ascKXufued9zq2VShn0csVtCOb96L7CGMBVqZQA=;
	b=HLkJgGoJ3LsSbIEB2Zmc7rQseGJM+g9ISiq9+5gr/n4CCCiidjS/QMAe05qBExK6Jd
	QfQu1qpLN9JGCTSM3BgSwKlcyTZH2ETiiu3pl6Tz965byMHwWxxKhQSQzTEoT2lKMQUy
	LbQNOIyGU1+yw2tY2KaN+tJqdCocydTZwZpBrcKTh6WZgCH6Nw+lJiWlAjaXy9C8BdUW
	dzHJUcCYl1glFBESp3+vBxZoRfahRDeQjf4F4ew/k6a0MbiWcRo8+IomYmIVjUOMcX8Q
	RMEn3U4p5zLrrcl+1x+Bo2G7Zbs3/fTZc7jrQDUEFCiBaaI4xvWdsrcAL3XLXMNEgq9T
	URVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=VEh1ascKXufued9zq2VShn0csVtCOb96L7CGMBVqZQA=;
	b=J7nV/RrAIiSw2NKPrpKre/w9mrpLVKzLCfQynARcsnMWg1Rcu93thAsrYy3X/CT/Oi
	BUWPAaMVjgme9KAH5+rZ97Y1U8LefP4jNSp1YhH7SUd7D9PBgnrtGePOMq4tZrHKgE4G
	5EnDbOMI+Pr7xxgcDid+RQhfz0mha+RTTW3mU4w1WGSeUdHigy0bL9U/H5hB96iAX6hl
	kfQqugNlI+zHr3bx2wq2YauL1mRZBxjIty856a8RY2nSNWnqaN+e4LmVqWN3ng7cLQqV
	IVIyUpjH1XO9jfM862NLj93J+jVELHxLarwyxg9N4zDhr7fN/tmZcV4DjB4VUxFeG8jU
	HS3Q==
X-Gm-Message-State: AKaTC03v/PkWQJpwmEGG0nhlaXsrMjHPwG6vKy8nBfyi8QDsPuALHwNa4Qzvy8nBcR5LZw==
X-Received: by 10.25.203.148 with SMTP id b142mr6810070lfg.145.1480356393858; 
	Mon, 28 Nov 2016 10:06:33 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-110.pppoe.spdop.ru.
	[109.252.90.110]) by smtp.gmail.com with ESMTPSA id
	g12sm12918051lfg.28.2016.11.28.10.06.32
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 28 Nov 2016 10:06:33 -0800 (PST)
Subject: Re: [MULTIBOOT2 DOC PATCH v2 01/11] multiboot2: Rename Multiboot to
	Multiboot2
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
	xen-devel@lists.xenproject.org
References: <1480020010-18421-1-git-send-email-daniel.kiper@oracle.com>
	<1480020010-18421-2-git-send-email-daniel.kiper@oracle.com>
Cc: andrew.cooper3@citrix.com, eric.snowberg@oracle.com, jgross@suse.com,
	konrad.wilk@oracle.com, phcoder@gmail.com, seth.goldberg@oracle.com
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <f8d18ebf-7244-b51b-bdd3-cbc1ce100508@gmail.com>
Date: Mon, 28 Nov 2016 21:06:32 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <1480020010-18421-2-git-send-email-daniel.kiper@oracle.com>
Content-Type: text/plain; charset=windows-1251
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::243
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
X-List-Received-Date: Mon, 28 Nov 2016 18:06:41 -0000

24.11.2016 23:40, Daniel Kiper пишет:
> Multiboot2 is proper name of the boot protocol. Multiboot is name of older boot
> protocol. So, rename Multiboot to Multiboot2 to not confuse the reader.
> 
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  doc/multiboot.texi |  112 ++++++++++++++++++++++++++--------------------------

What about file name itself? It makes it impossible for multiboot and
multiboot2 documentation to coexist (or forces every downstream to
rename it anyway).


