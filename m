Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZuzQ4-0007Mc-1V
	for mharc-grub-devel@gnu.org; Sat, 07 Nov 2015 04:04:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36219)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZuzQ1-0007M1-W9
	for grub-devel@gnu.org; Sat, 07 Nov 2015 04:04:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZuzPy-0007fi-PM
	for grub-devel@gnu.org; Sat, 07 Nov 2015 04:04:17 -0500
Received: from mail-lb0-x22d.google.com ([2a00:1450:4010:c04::22d]:36397)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>)
	id 1ZuzPy-0007eq-HC; Sat, 07 Nov 2015 04:04:14 -0500
Received: by lbblt2 with SMTP id lt2so53017396lbb.3;
	Sat, 07 Nov 2015 01:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type:content-transfer-encoding;
	bh=atXul4rin2QFW3Okz3Mo13slPH7yY24ByX5ptozOWRs=;
	b=BRtH2PvUizjZDkkGNla3ay+oSBoIF+NoDtIq0WOexeN1F3Q7cgPt4fS0ZWRZczp/YL
	jMnhbEyfYhuw7lHdr2xY2DOygZ7hQBieqtagwT26I9Vpo5aPGesSplVCfsvBTn9KdQxg
	yTIJDfT6mK4VKBYH4vq1elRIgyE5bwdTmQ9qzsrzrz1eIk+XbI0IO9F4Pff+SBV4ikHj
	B8z+cHqBhljFBHAAT6rIA1F2YHKZd6ziFiXL+iH+pn6GXJhoi/puthvSxVPUItm1New0
	SHbUDgtoyd9LVrVscp5Q2EMWMyw4pHpMQwy8gqJNxrzxV2Iw5g5XOgRnRijPgU1SDbQJ
	845A==
X-Received: by 10.112.124.199 with SMTP id mk7mr9049811lbb.108.1446887053672; 
	Sat, 07 Nov 2015 01:04:13 -0800 (PST)
Received: from [192.168.1.41] (ppp91-76-25-247.pppoe.mtu-net.ru.
	[91.76.25.247])
	by smtp.gmail.com with ESMTPSA id tp5sm675479lbb.27.2015.11.07.01.04.12
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 07 Nov 2015 01:04:12 -0800 (PST)
Subject: Re: cryptodisk enabled returns to rescue prompt
To: westlake <westlake2012@videotron.ca>, bug-grub@gnu.org, grub-devel@gnu.org
References: <563D7A68.1030409@videotron.ca> <563DA826.9080104@gmail.com>
	<563DBD2E.6060504@videotron.ca>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <563DBE8B.6050704@gmail.com>
Date: Sat, 7 Nov 2015 12:04:11 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.3.0
MIME-Version: 1.0
In-Reply-To: <563DBD2E.6060504@videotron.ca>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22d
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 07 Nov 2015 09:04:18 -0000

07.11.2015 11:58, westlake пишет:
> actually the crypt would be internal inside the grub mbr that gets
> generated because even if i comment out cryptmount -u in grub.cfg and
> apply update-initramfs&&update-grub there's no effect(there still is a
> passphrase prompt), here the cryptsetup is taking effect prior the
> reading of grub.cfg..
>
> it shouldn't also be hard to implement.

Send patch for review.


