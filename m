Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bYclm-00014z-NR
	for mharc-grub-devel@gnu.org; Sat, 13 Aug 2016 13:30:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39301)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1bYclk-00013D-8L
	for grub-devel@gnu.org; Sat, 13 Aug 2016 13:30:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1bYclf-0003Up-FF
	for grub-devel@gnu.org; Sat, 13 Aug 2016 13:30:48 -0400
Received: from mail-wm0-x230.google.com ([2a00:1450:400c:c09::230]:36914)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1bYclf-0003UX-7H
	for grub-devel@gnu.org; Sat, 13 Aug 2016 13:30:43 -0400
Received: by mail-wm0-x230.google.com with SMTP id i5so31184428wmg.0
	for <grub-devel@gnu.org>; Sat, 13 Aug 2016 10:30:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-transfer-encoding;
	bh=sdTZWKC07asT4SJF+eg7ErzFKF1J8XLdjkUBMsiLFsY=;
	b=tHsCHGeE9g/CmtPOmsDUMlM75qUVjUc3UnxwWiQpPT273ZIEVXdkdCraXnOE4rXQul
	ggDns0pLiThIjSynXVZWznPX2UB2/pgacCS/UTQTC+Ii5t3CSP7X7TBLfBgcIRmJE9nc
	kZAchp0pfXvzqLWLUzoRDSfUzf70t40BVqEsD7OWWFQ0mZ21HHUX0zLlwO3jpAII2VNx
	RDb4qcYsARFxNk44kUCcqtVz//D94Zc+UOyVP0yUvYy/1gC3PoUPxem3oXiaFycjCx8Z
	TvAVT6C/ZlLx5vGOhfnudGXKy9Y8cZ4h9O7ntdJP0RiueaMAuLi1mPCKPCC41pjbyF2S
	UH4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:content-transfer-encoding;
	bh=sdTZWKC07asT4SJF+eg7ErzFKF1J8XLdjkUBMsiLFsY=;
	b=nAgLbFFybqYTWF4rAai9G3A5m4SY2wRjFcHp5Xd6+QUXhcx5K/TQE9zFKXHRmNHNY3
	BgMJBsFG16vC3EuI1mX/0buQ0/8xleBfIbyj40BWwrKT78pWhRdyiMqMIMPlV1pVvYkw
	qNKBHmnouc9r9+iY7Z9DQfD5/+XIf9LRJ4OqqFJHsjLzy9PAfZkAvXN/aYhex2AZPDgm
	w1tPIor9EbzLM5jk0vTus7VHooXgf9cCxA8lMkoA3B69Ts0AB6taodbuUM03hqnafJLd
	aSZWtro/gPXLc4TRRP9MmZ6t2MqoBE7GoDCxGxOtmoa7tvdQRGyrGUdiV75RcM3Tx3SX
	eHkg==
X-Gm-Message-State: AEkooutQTOFrWs9tDwvzd2gatZcpE8AL7PqYME8Q+JCymQZjkWdrMr3mGVjybDm5qrINCg==
X-Received: by 10.28.187.67 with SMTP id l64mr4450286wmf.11.1471109441027;
	Sat, 13 Aug 2016 10:30:41 -0700 (PDT)
Received: from [192.168.10.45] (199.red-79-151-230.dynamicip.rima-tde.net.
	[79.151.230.199]) by smtp.gmail.com with ESMTPSA id
	m62sm7973384wmm.24.2016.08.13.10.30.39
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 13 Aug 2016 10:30:40 -0700 (PDT)
Message-ID: <57AF593D.4090608@gmail.com>
Date: Sat, 13 Aug 2016 19:30:37 +0200
From: adrian15 <adrian15sgd@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.8.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
CC: skenton@ou.edu
Subject: Re: Grub module to return partuuid of a device such as (hd0, gpt1)
	at boot time
References: <cfd1e050-0f8d-839b-c8ba-41da915d2cb6@ou.edu>
In-Reply-To: <cfd1e050-0f8d-839b-c8ba-41da915d2cb6@ou.edu>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::230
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
X-List-Received-Date: Sat, 13 Aug 2016 17:30:49 -0000

What's your use case?

adrian15

El 12/08/16 a las 16:11, Steve Kenton escribió:
> As far as I can tell there is no search module that can be used to get
> the partuuid at boot time given a grub root device such as (hd0,gtp1). I
> think is would be a useful addition since the resulting partuuid could
> be passed directly to the kernel as root=PARTUUID=xxx and it does not
> seem like it should be hard to do. Am I missing something obvious? And,
> before I jump end the deep end of the pool and try to write it, is
> anyone else working on something similar?
>
> Not subscribed, please cc me on reply.
>
> Steve Kenton
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

-- 
Support free software. Donate to Super Grub Disk. Apoya el software 
libre. Dona a Super Grub Disk. http://www.supergrubdisk.org/donate/

