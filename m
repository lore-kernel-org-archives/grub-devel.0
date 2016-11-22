Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c9F1F-0000RW-07
	for mharc-grub-devel@gnu.org; Tue, 22 Nov 2016 12:38:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57682)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c9F19-0000Mn-Ae
	for grub-devel@gnu.org; Tue, 22 Nov 2016 12:38:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c9F15-0000YE-1G
	for grub-devel@gnu.org; Tue, 22 Nov 2016 12:38:03 -0500
Received: from mail-qt0-x241.google.com ([2607:f8b0:400d:c0d::241]:33458)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c9F14-0000Xk-Sh
	for grub-devel@gnu.org; Tue, 22 Nov 2016 12:37:58 -0500
Received: by mail-qt0-x241.google.com with SMTP id n6so3482774qtd.0
	for <grub-devel@gnu.org>; Tue, 22 Nov 2016 09:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=EacxPE0onOS+jVJILNFXP3q7KzQ7iigJpCIQJk4y1hQ=;
	b=0ckrDVA5VTEHu2XjeZRIYkwD+2A6FdOYzdOFd861OiEhBCpqqKEuheNRfXuap8PnHY
	2SSU3X0+w0LzEaFPldgsPXQD0UGqr+gX3Bmm2vxO2ONO7evc5CKU0YAxpreyglq4iHFA
	Rnd4Zmhe2F3vVsVCD5u2r6b8SasK+A1jEh6vHoEYHTG6RX4tBvRdtpLn+H2ecb8J+d/Q
	z6S/rXnhh7rWRFy3oVy6QXTTok8Q2i3nkjRri5L8S04PKJaJpDplOFbNKZGVI555c2PX
	ARJHbo4FNybz0MEwqxo2maEz5AYx+aR1qe06URvM+7cz9qPzA0oozK2GFP0NHK+dGzhx
	ah7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=EacxPE0onOS+jVJILNFXP3q7KzQ7iigJpCIQJk4y1hQ=;
	b=TC6xO3AZbmtXNH8kwnuHRomdzqa/S2UKGIWvJWzbnMafLXvp8+6bWBsp16m7cIbHv8
	0kovqCGZ18sZ5ECBjv1OPlngFqq0JuKTee+cEHKspKKQ8XqSOQ1dyWCJsqEGg76zgPOy
	vAevuqOmGJM2ALP6j+mea99pZKazq8bb2sjnF58+dy6DO7ecR00xU0dMqnv64NB1M2Kh
	d61CcgfXskDhjFNi/9Q0m42Xh9mfokcXlfosm24sNFw+O7haQcG98mlqBbCR8VFVuTwD
	6F+0ZJdKq9kVNZkVQ/R4ch7iL06VuSeXCJ7u/ptHc8eU91t1+AXTcxfbnY02+93aqXNM
	dgNg==
X-Gm-Message-State: AKaTC000cIOa4z1ibCpfKpF9JBr/+H2nfxKycdTXGzXWHMd6icNXMJMJWT2HlxZ0tOnSCg==
X-Received: by 10.25.130.149 with SMTP id e143mr4655711lfd.87.1479836277814;
	Tue, 22 Nov 2016 09:37:57 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-55.pppoe.spdop.ru.
	[109.252.90.55]) by smtp.gmail.com with ESMTPSA id
	h139sm6501837lfg.18.2016.11.22.09.37.56
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 22 Nov 2016 09:37:57 -0800 (PST)
Subject: Re: powerpc-ieee1275 and grub-mkfont dependency
To: Daniel Kiper <dkiper@net-space.pl>, phcoder@gmail.com, grub-devel@gnu.org
References: <20161108222359.mf2wanxahhajfwjh@raspberrypi-2.musicnaut.iki.fi>
	<20161109184654.GA30214@router-fw-old.local.net-space.pl>
	<20161109215200.mjtlexywyfnctqz4@raspberrypi-2.musicnaut.iki.fi>
	<CAA91j0URv_T8k39D-Z45ZdScvrwBE35_enJvioHU43acqc28uQ@mail.gmail.com>
	<20161114221318.ub2oow2yjkwe3s5e@raspberrypi-2.musicnaut.iki.fi>
	<bdbc20b7-ec98-4c96-ed8f-624d414c6c3b@gmail.com>
	<20161115104416.GA16470@router-fw-old.local.net-space.pl>
	<20161122090017.GD4706@router-fw-old.local.net-space.pl>
Cc: aaro.koskinen@iki.fi
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <b93db2aa-62b6-8691-fc2c-313eaf6cc51a@gmail.com>
Date: Tue, 22 Nov 2016 20:37:56 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <20161122090017.GD4706@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c0d::241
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
X-List-Received-Date: Tue, 22 Nov 2016 17:38:07 -0000

22.11.2016 12:00, Daniel Kiper пишет:
> On Tue, Nov 15, 2016 at 11:44:16AM +0100, Daniel Kiper wrote:
>> On Tue, Nov 15, 2016 at 06:45:58AM +0300, Andrei Borzenkov wrote:
>>> 15.11.2016 01:13, Aaro Koskinen ??????????:
>>>> Hi,
>>>>
>>>> On Thu, Nov 10, 2016 at 04:53:23PM +0300, Andrei Borzenkov wrote:
>>>>> I do not like it, sorry. If this platform supports framebuffer we
>>>>> should build grub with framebuffer. If you do not (want to) use it -
>>>>> fine, nobody forces you to do it. But on this path we get
>>>>> proliferation of slightly different incompatible binaries in the wild.
>>>>
>>>> What's then the point of having --disable-grub-mkfont (or any
>>>> --disable/enable-* option)?
>>>>
>>>
>>> Non of them change boot time code. They affect only user space tools.
>>> User space varies greatly, some simply miss support for some features
>>> (like having device-mapper libraries on native Windows build). But you
>>> always get identical boot time code.
>>
>> Why we need identical boot time code?
> 
> Ping?
> 

OK, I misunderstood this, sorry. This is just about generating font, not
about changing code.

I will commit it.

