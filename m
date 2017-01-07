Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cPx4D-0006OT-73
	for mharc-grub-devel@gnu.org; Sat, 07 Jan 2017 14:54:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33318)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cPx4A-0006Mj-Hw
	for grub-devel@gnu.org; Sat, 07 Jan 2017 14:54:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cPx45-0002rD-I8
	for grub-devel@gnu.org; Sat, 07 Jan 2017 14:54:14 -0500
Received: from mail-lf0-x22f.google.com ([2a00:1450:4010:c07::22f]:36166)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cPx45-0002qf-AZ
	for grub-devel@gnu.org; Sat, 07 Jan 2017 14:54:09 -0500
Received: by mail-lf0-x22f.google.com with SMTP id o140so18183983lff.3
	for <grub-devel@gnu.org>; Sat, 07 Jan 2017 11:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=YYHbDhe/92I1QYuCzH0KjvFALryZwV5ifK2MUOOMgAM=;
	b=PBZz5V2aTSjXgjW46YPM5PT+op7ofpnANaaEgEWa2UyvFcL0bigVpOExj2sZFPSh1s
	fVPUgH9cOfDxvrjVrNJS7lQalOWnvXsOC/LneHXNfQ26CMm3TL14lCHWWy3NWaLMTNHU
	8/MSHw6TJboK0YyTv1hh3V0kK+KGGY/Tao10NSX0seqnFsGCbx5P9nbBwS0pVMM6LyNg
	BOm8mf/NHNLOqgPt8hYWmLqKfrI7YUtxbGCTSFs97nKbSW2K/JjxUAeljA+SRivGTWhY
	nZUSvYDr0TJLar5yg+eiDrjU1/hDq5UJC33REvaxXbHyoOHMvkKMrWvMlD3q9dsr5cZ2
	7MUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=YYHbDhe/92I1QYuCzH0KjvFALryZwV5ifK2MUOOMgAM=;
	b=OAkOe+/4Q8yA5G7Icnd9dg1XiKuP9I6OzNp+sSuWf+i2SVDNEaHvZMPv61wKMKfP3f
	SdGOg9/ue8PaNL1xvybg5ZwfFENSOJt1oAPJ3UGf+cm7yZdGBilxDY5RTp1Ar4ffqR3o
	ae+HpuuqQJihFZr0sBdPMEn4HALX9PqRHSX4CZy6yaXbjkrmBO0DR+0zeEtDOoBTXykg
	IoPd/jcMlNIOl1cI06+h4QFwxnh8Ki6CKALR39oKSc9JIXkAZ3Z+riuit+37sLd4aNul
	dptPeF0zoSBJJyMZDoVmUutVo1Nq6DC4qE81XdTGDGWY4WAugqH4UPJ75yD1whBA5dqL
	nc2w==
X-Gm-Message-State: AIkVDXLWthq/HEwkjRmvIJaLT9uE6t2X0tGRyuq9oT7uI3WDHNppEqJbhyY4b9RZFXo2ZA==
X-Received: by 10.25.79.30 with SMTP id d30mr17825569lfb.38.1483818846291;
	Sat, 07 Jan 2017 11:54:06 -0800 (PST)
Received: from [192.168.1.3] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129])
	by smtp.gmail.com with ESMTPSA id 1sm20009836ljo.16.2017.01.07.11.54.05
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 07 Jan 2017 11:54:05 -0800 (PST)
Subject: Re: sgi O2 supported?
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20170107193419.GT1913@waldemar-brodkorb.de>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <06ff07d2-1196-e404-804b-21e03df8cefa@gmail.com>
Date: Sat, 7 Jan 2017 22:54:04 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.5.1
MIME-Version: 1.0
In-Reply-To: <20170107193419.GT1913@waldemar-brodkorb.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22f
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
X-List-Received-Date: Sat, 07 Jan 2017 19:54:16 -0000

07.01.2017 22:34, Waldemar Brodkorb пишет:
> Hi,
> 
> can I use grub to bootup Linux/mips64 from SCSI disk on a
> SGI O2 machine?
> 
> I cross-compiled grub (git hash
> 07662af7aed55bcec448bc2a6610de1f0cb62100). 
> The toolchain is fine, I can bootup a Linux system via TFTP.
> 
> I create a grub.img

For which platform?

> with following modules included:
> boot linux ext2 part_dvh normal
> 
> I copy grub.img with dvhtool to the volume header and
> try to bootup:
> 
>> setenv OSLoader grub
>> boot
> 341112
> Cannot load scsi(0)disk(1)rdisk(0)partition(8)/grub.
> Range check failure: text start 0x881ffde0, size 0x53478.
> Text section would overwrite an already loaded program.Unable to
> execute scsi(0)disk(1)rdisk(0)partition(8)/grub:  not enough space
> Unable to load scsi(0)disk(1)rdisk(0)partition(8)/grub: not enough
> space
> 
> Seems like the load address is bad?
> 
> Is it possible to use grub for this task?
> 
> best regards
>  Waldemar
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


