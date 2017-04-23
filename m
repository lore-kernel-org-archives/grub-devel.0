Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d2KiX-0004M3-Al
	for mharc-grub-devel@gnu.org; Sun, 23 Apr 2017 12:50:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57799)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1d2KiT-0004Lv-VQ
	for grub-devel@gnu.org; Sun, 23 Apr 2017 12:50:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1d2KiP-0004QK-2z
	for grub-devel@gnu.org; Sun, 23 Apr 2017 12:50:30 -0400
Received: from mail-lf0-x231.google.com ([2a00:1450:4010:c07::231]:32975)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1d2KiO-0004Q5-QT
	for grub-devel@gnu.org; Sun, 23 Apr 2017 12:50:25 -0400
Received: by mail-lf0-x231.google.com with SMTP id 88so63559195lfr.0
	for <grub-devel@gnu.org>; Sun, 23 Apr 2017 09:50:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=XJ+dvqYuno4CYY2176sjAY6Wqu1I+/n1fLiwc8bVz2Q=;
	b=VrHMOcEpcDEBco3OeHaLeDc16ntm0TPCPY7Bau/WVe6JAhi3A6279fhgcmqn+LO3FW
	xX+/DHtgmHonMgzeiS1CuDA3XlMge05QynZg3mbcXFivBCZSSoiFM9xM6HpQaOlf/NyP
	wMr0ZlfGDr/QuLat3qfyvnwrJPXDs8W1y9MRMswvk2MQRSS8lRyqBZ/a0sTZlnGHwlQx
	8Zklxuk9JpztUgyixWppA42wEaFS3WM0/Gaka1HlhEOZo4zGcuZuRlruFSpKX/pQ5Zoo
	iUUS4ci5XXuyACXWTOgMfmjgruq3EBs40C9fRocr/wyLxT1KoxWM0DjkhTo93+dKk/TE
	x33w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=XJ+dvqYuno4CYY2176sjAY6Wqu1I+/n1fLiwc8bVz2Q=;
	b=rWPti3tOKHeR0sQ7w4Jn1b2g97JzLvyL+mBnx1FbUpbIMBb0IcPWMaCkLlwWWchvkQ
	/Cb9eC1SJpRuGOVImdxRz+b0VZJ3N9GInPl4R/A+It1tkpBCyk07cB/eTuDEihSZ0OHn
	M7W7cJtKGR69VJUzjZMPhVBU8NVEOEG+W1SasD7T6qF/jFrwxo9RrEIs/VBqMuUZ8ZVc
	JwcgQzllPDVL5YIY44hshyHX29LUOLU3HBK1eD5loy+igN5gYuMhGjAPI+LD/nr02zAc
	au9dQYFl6CNG6TxZitHpWNHZZmzk2H96i0HQcrSPOy5gWohEP2Hl1WkvnJMKRRDm9Yuv
	+dLA==
X-Gm-Message-State: AN3rC/53B+XnkT8RXeQ0doqCtBe2pdYeZCLFmcK/+oOei1nu8wIRZufB
	gMePsnGwmfPAfQZY
X-Received: by 10.46.87.80 with SMTP id r16mr7935055ljd.50.1492966222965;
	Sun, 23 Apr 2017 09:50:22 -0700 (PDT)
Received: from [192.168.1.5] (ppp109-252-90-38.pppoe.spdop.ru. [109.252.90.38])
	by smtp.gmail.com with ESMTPSA id 26sm2822451lfr.7.2017.04.23.09.50.22
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 23 Apr 2017 09:50:22 -0700 (PDT)
Subject: Re: grub2-common: grub.cfg gains wrong root settings for multi-OS
	system
To: grub-devel@gnu.org
References: <21df0a9e-3270-25d0-f05c-1b4e1c426a0c@gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <4d48cdcb-78aa-b1da-054f-2a50463a8995@gmail.com>
Date: Sun, 23 Apr 2017 19:50:21 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <21df0a9e-3270-25d0-f05c-1b4e1c426a0c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4010:c07::231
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
X-List-Received-Date: Sun, 23 Apr 2017 16:50:30 -0000

23.04.2017 08:43, Ralph Ronnquist пишет:
> For all installs, I made it mount /dev/sda1 at /boot but only the
> first install formatted it.

Shared /boot never worked reliably. With or without grub. Sorry.

