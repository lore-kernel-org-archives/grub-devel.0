Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ffb1c-0002ow-7a
	for mharc-grub-devel@gnu.org; Tue, 17 Jul 2018 21:13:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45561)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samirjaguiar@gmail.com>) id 1ffb1Z-0002op-Bf
	for grub-devel@gnu.org; Tue, 17 Jul 2018 21:13:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samirjaguiar@gmail.com>) id 1ffb1Y-0004uI-Ak
	for grub-devel@gnu.org; Tue, 17 Jul 2018 21:13:01 -0400
Received: from mail-qt0-x22c.google.com ([2607:f8b0:400d:c0d::22c]:35929)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <samirjaguiar@gmail.com>)
	id 1ffb1Y-0004sV-5D
	for grub-devel@gnu.org; Tue, 17 Jul 2018 21:13:00 -0400
Received: by mail-qt0-x22c.google.com with SMTP id t5-v6so2677447qtn.3
	for <grub-devel@gnu.org>; Tue, 17 Jul 2018 18:12:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-language:content-transfer-encoding;
	bh=vIqkr0SchTNek6FR9uu//lXWEbE191EewDMHmLEuDLE=;
	b=aOZ6v8BHHVsukKPG0Uip8cTHXAv3PqI9GCbs+hacXJ8nOPYaIjeMQqzPCBu2auZ8Ut
	mPhouSTkhKFr+fj3gNEB6wUA+S64rfZUhmm/zfEv2W4MyWMsOyFwCuDX6TMyuHIItcHi
	XU1g5h04Au0oZTU3XxjUE37s9hqdyFE7x9CWv7WDPOEsr/2qWRHk+n0lV4KsHi8h7Ts4
	dtMl5j7GDUu5BdGPuHvUX2udtnWsPyeXzJn+r9u8us0nIjtYSqtrCgRn9ArH6UMhwNzi
	OeMXuoMToS8RTM1DvVlewxTnIgqxcVw1EMLHKEe3dThqAkUg+cFLXZMYRyFIVSzktLmB
	nwUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-language:content-transfer-encoding;
	bh=vIqkr0SchTNek6FR9uu//lXWEbE191EewDMHmLEuDLE=;
	b=XXeZCs2CYckO/AR3H9qAWDU0/lnDurZNWABqT5ecRWadF7xPjxY2STlAbwelhSISnV
	QU2pbVPoadv/ilcVLQ2iBI7PZ//+RAuoKziv4AmBFRQ1Sc6Z7/ArAXA7DreznStVZiAj
	0u+d2s24i9B1ipwOms088j/3SCsq+hQDxPxaAQt5iem57ex/xkOFa6zDmPZRSqXo6PlF
	AAnG5ZUCsm6Jg2tBwcvhhuoR7uA7F3MryPqC2FV3+33F3XCsiZdChq3pp0P6zKmMJPop
	eDwGSBrNVrQ3IpWSyrNZ4mmV1w0ls9ox29UCCmOpvp+w5he1PKM9GqNKp7WmJXUqbia6
	PDNw==
X-Gm-Message-State: AOUpUlG738iaa5mPIPECWAh/VTzFQXQdMdPTpd8qDloAzvAPGY81bi/O
	gi7GxTzbGtAwGeueGZvqJ7HpTdMK
X-Google-Smtp-Source: AAOMgpet9ri4LCFTHjsnZq7+0zkKw2vKW+BSyNECoztz0hLR8L0dCYmJLbrNParISwJK44iQOW1Mzw==
X-Received: by 2002:ac8:1631:: with SMTP id
	p46-v6mr4046078qtj.72.1531876378813; 
	Tue, 17 Jul 2018 18:12:58 -0700 (PDT)
Received: from ?IPv6:2001:1284:f019:13e5:f53e:9d9f:34d1:9353?
	([2001:1284:f019:13e5:f53e:9d9f:34d1:9353])
	by smtp.gmail.com with ESMTPSA id
	e81-v6sm1888166qka.3.2018.07.17.18.12.57 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 17 Jul 2018 18:12:58 -0700 (PDT)
To: grub-devel@gnu.org
From: Samir Aguiar <samirjaguiar@gmail.com>
Subject: Add MD5 support
Message-ID: <c959de88-7ead-5099-07e5-1f02b1bdeee8@gmail.com>
Date: Tue, 17 Jul 2018 22:12:55 -0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c0d::22c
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
X-List-Received-Date: Wed, 18 Jul 2018 01:13:02 -0000

Hi all,

We need support for MD5 passwords - which were used in grub legacy - so
we can update to 2.x. Basically we can't migrate existing installations
since it's one-way hashing and so on.

I will start working on it, but I would like to ask you two things first:
(1) Is it something that could be merged upstream?
(2) Would you have any advice to give on this? Maybe someone already
started working on it or there are some gotchas to be aware of.

Thank you in advance.

Kind regards,
Samir Aguiar

