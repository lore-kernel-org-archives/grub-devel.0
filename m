Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fNjk5-0003QY-29
	for mharc-grub-devel@gnu.org; Tue, 29 May 2018 14:53:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54707)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pgwipeout@gmail.com>) id 1fNjk3-0003QO-J4
	for grub-devel@gnu.org; Tue, 29 May 2018 14:53:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pgwipeout@gmail.com>) id 1fNjk0-0006Py-HI
	for grub-devel@gnu.org; Tue, 29 May 2018 14:53:07 -0400
Received: from mail-qt0-x22b.google.com ([2607:f8b0:400d:c0d::22b]:46727)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pgwipeout@gmail.com>) id 1fNjk0-0006Po-Co
	for grub-devel@gnu.org; Tue, 29 May 2018 14:53:04 -0400
Received: by mail-qt0-x22b.google.com with SMTP id h5-v6so12001953qtm.13
	for <grub-devel@gnu.org>; Tue, 29 May 2018 11:53:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-language:content-transfer-encoding;
	bh=U3mkQ4Wj/G/IqNh4b9N2V+j7++lTxialEM2uh3Kwhns=;
	b=kIDtdN5eBGlCeQ2lBBtCAZrGEb9dSMX42dy6SWTAK6XJUcoJkOYa9lc6oAgXjZL7u0
	YeYs3hezUcVPOt1e84bxxs1SxGbcQ4iMGU1Py2Yr8scZ8QzD7QTY7LPS0trMeAso9zvc
	Iyfd2FJo+wcoFgD/H1jAsajH4xDJO28pqwPKOZ30wYS+nvD+ehOAekquqvI8lFLsFPFP
	J3eYy4YO1sFHtZgQMmZdm9mhuj26WZ5QUhQotqvu3wQ347wTzEMNlohnqDNvmVTVwuuz
	Psh06500o1U4yxbLUEicCvt5K1ecOD6H76b1PZVmm8AEMyw/CQrp0u79g+1QqEnaeSyg
	C6RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-language:content-transfer-encoding;
	bh=U3mkQ4Wj/G/IqNh4b9N2V+j7++lTxialEM2uh3Kwhns=;
	b=XG2ZSdCwXGoWwbsY6SnHKa54Tg0rqCfG/D7Mo21aTJRTVRfWggYadMYi0/fY3+SR2n
	uWTK+Whocf+GG+CR4uJTSgjnfRL6pEtWrtPfHRP3uktEj3lU7iq35IjBINwJ2kPJOdGY
	98lmjXnY4EzVVkogoxkRE7922NeWynFy+VHKdtmrwEy6aK2AhjXAk+vspi8UC8hcqwzO
	E2LLT/X5bDWAetxWaJhVyBDvcMKbOnkEqbwlAkO7TvdWEKjdCejtE78HsBq0QYmxffQm
	qNy13WoRWNoTWfAmRItt08XcKaxKXA0t5u0syuoCphmBXH+sNGWowqu8YACddAb2DYW1
	laAw==
X-Gm-Message-State: ALKqPwfzs9rUPqM46c56W7LEGy4+WlE5QBU/jO/0oaV5JmJxBrj5NNRY
	wKMdbzdXlEkFSh+X1AKGyz3kdZSi
X-Google-Smtp-Source: ADUXVKJ48yU0U32cSTuW7WfuksFBQ+QRUrrFelzcAnfbTMNEPvOdTgBc9y9mnKBg/uxiiB6jMUT41w==
X-Received: by 2002:ac8:855:: with SMTP id x21-v6mr7663105qth.42.1527619983171;
	Tue, 29 May 2018 11:53:03 -0700 (PDT)
Received: from [192.168.44.96] (3.sub-174-226-16.myvzw.com. [174.226.16.3])
	by smtp.gmail.com with ESMTPSA id
	t14-v6sm4970923qtp.65.2018.05.29.11.53.02 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 29 May 2018 11:53:02 -0700 (PDT)
To: grub-devel@gnu.org
From: Peter Geis <pgwipeout@gmail.com>
Subject: Grub U-boot: Build a device tree into Grub.
Message-ID: <6ca879ba-dd91-4582-f902-11ae2e262373@gmail.com>
Date: Tue, 29 May 2018 14:53:00 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c0d::22b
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
X-List-Received-Date: Tue, 29 May 2018 18:53:08 -0000

Good Afternoon,

I am working on bringing linux-4.x to the old Ouya android game console.
I am currently using the Ouya Safeboot project to boot my kernel, but it 
has many limitations.

I know that Grub U-boot uses the device tree passed from U-boot, but I 
was wondering if there is a way to build a device tree into GRUB.

This would greatly assist my project, as well as other similar projects 
working to get mainline linux running on previously Android based devices.

Is it at all possible without a massive rewrite of Grub?

