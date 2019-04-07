Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hD79B-00077L-5L
	for mharc-grub-devel@gnu.org; Sun, 07 Apr 2019 08:43:41 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43929)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sniegu84@gmail.com>) id 1hD6H2-0007UM-A0
	for grub-devel@gnu.org; Sun, 07 Apr 2019 07:47:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sniegu84@gmail.com>) id 1hD6H1-0002dX-BB
	for grub-devel@gnu.org; Sun, 07 Apr 2019 07:47:44 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a]:40126)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <sniegu84@gmail.com>) id 1hD6H0-0002cr-U7
	for grub-devel@gnu.org; Sun, 07 Apr 2019 07:47:43 -0400
Received: by mail-lj1-x22a.google.com with SMTP id q66so8780641ljq.7
	for <grub-devel@gnu.org>; Sun, 07 Apr 2019 04:47:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-transfer-encoding:content-language;
	bh=e2hGE4fDLIchvk7UEStb/TIQob1ivthQVZlZe44t7fo=;
	b=D7eQLcsZMrSM+sUDTYLWFlLARpCKKnCx7l21KjQ8FUzfHf9pw99bOMPpGPSukt2PyT
	YUnvwkzmu6+uvST1O7Yj65Ysf52iyMyy4cmMgKZu10d8qU/VrhnAf7WElo5B+FgzBLTx
	VkLpG90eihHBALpB/YMTrueS/4Yu3PHf7iF84omatRp6PyT5TTlGh59zQRgpqbrmj44b
	SHd+EP8pNDUZ9rW9TP8Q3RRoS/eUB/ovxOZ/JnyigM+qsTDTOvAwOrJL8/c8sdx4RNiV
	9ilgCqz8LGuP++J4brdPuqmEZPHifNlQtA6gE0dytUub8PjaVXlZAvN8ckIqDTR45nVH
	RuyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-transfer-encoding:content-language;
	bh=e2hGE4fDLIchvk7UEStb/TIQob1ivthQVZlZe44t7fo=;
	b=Php+icNHPq3bftAOvk9BGNI3NG2FeAonY8ZuPkSbeUzg35eO9I+zk7F7ahcJnyPLMG
	ecJvPirZOGCRHGYkC8bIttv+R0OdvBUyiN+fDvJyDc5sfScwa2tcDQPD7iX9f/wUsRGy
	x+IhAjnp1KGfNJ5oGA2p7rr6uA7AIbafQRvoLkTCUEdIqBMRtliBGRgm/ZtpnxxxuRSk
	AiT8fqiK8xeQ7GSGT7DzQHg1C8EzWMtqSQL+TH3dif91SYn5odyedO+VQzm4sg349YHN
	VaWynEVleKywzAr3w1LaTfy64HUEk43VNiE00XjWRsycLhmsf2M7a6Ts7Zhp3f51vlmn
	ID+A==
X-Gm-Message-State: APjAAAXd0VYWEfSI21zgoIS9xo9N4+qwixsDzo3iKEMmtJEyU483gbX3
	DaW23EphO36CcLICFh4/DBqvg3Yf
X-Google-Smtp-Source: APXvYqxqaY14WaWJIAek+nHS8x2YDQ4C02qjliWX2fxEuFYNGJgUwh2BRZfEClIY9WpM9xTM5jz/3w==
X-Received: by 2002:a2e:2b16:: with SMTP id q22mr13471736lje.20.1554637659514; 
	Sun, 07 Apr 2019 04:47:39 -0700 (PDT)
Received: from [192.168.0.107] (host-185-93-94-45.ip-point.pl. [185.93.94.45])
	by smtp.gmail.com with ESMTPSA id
	v19sm1483143lfd.41.2019.04.07.04.47.38 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 07 Apr 2019 04:47:38 -0700 (PDT)
To: grub-devel@gnu.org
From: Marcin Snieg <sniegu84@gmail.com>
Subject: Grub menu on HDMI monitor
Message-ID: <32f01e8c-9f8d-1103-40b8-432bfdb2cc57@gmail.com>
Date: Sun, 7 Apr 2019 13:47:37 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::22a
X-Mailman-Approved-At: Sun, 07 Apr 2019 08:43:40 -0400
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
X-List-Received-Date: Sun, 07 Apr 2019 11:47:45 -0000

Dear developers,

I would like a feature in Grub that instead of showing grub's menu only 
on laptop's monitor it would show grub's menu on HDMI monitor when 
laptop's lid is closed. I did not find a solution for my issue on the 
Internet. My configuration is dual boot, laptop's lid closed and 
external monitor attached through HDMI port. When I try to select which 
OS to boot I need to do it without any display.

Please consider my needs,

Best Regards,

Marcin Snieg


