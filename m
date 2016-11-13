Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c5qvW-0002eZ-O4
	for mharc-grub-devel@gnu.org; Sun, 13 Nov 2016 04:18:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41901)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c5qvU-0002eS-K6
	for grub-devel@gnu.org; Sun, 13 Nov 2016 04:18:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c5qvR-0004jf-Fl
	for grub-devel@gnu.org; Sun, 13 Nov 2016 04:18:12 -0500
Received: from mail-lf0-x231.google.com ([2a00:1450:4010:c07::231]:36856)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c5qvR-0004jP-4Z
	for grub-devel@gnu.org; Sun, 13 Nov 2016 04:18:09 -0500
Received: by mail-lf0-x231.google.com with SMTP id t196so39499761lff.3
	for <grub-devel@gnu.org>; Sun, 13 Nov 2016 01:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=jnsSAlkyEeYHIjbFw8kKev31wkTFgvKe+Tqqx90zJeE=;
	b=kK28aEtwILz0odE7EHwaRL/zCQ9gHaHpYf873AccN4FjVFmnDZ8ST2ajnLg1xyACgm
	A0qK0cyvFdTz9P8P4jQ0bXRHqcmXDJ/S3RjJmTwtPgCcCKxbuOWrvfn7QgG2cafLbNey
	/9yUkrPXZ1TRwXxeCNcxTeGI/z5TUTvsQF9kMJoBTqwFYmSB8zGTf5apUlY8p/uNZr5V
	/cG2UFlMi1N4xBjEXbkpwA/+91wXB/5RGt7XLCU2wPEn9Y+/LHqilzBjcVWCs5NgHlEs
	tzX6YICWMVDHjezqiPyiSTkafkBD94hKrDdBcXtgEuqeWnMG0yMfdG7q22/0GQe6Ucpm
	2H7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=jnsSAlkyEeYHIjbFw8kKev31wkTFgvKe+Tqqx90zJeE=;
	b=R3M7LHITHYsB1t4dTi75MhLtmEHFWUuHVwIv/vGpxX9W3wvZSUPzwLn09YknWr5gpP
	usJNMXCuuNyeRrI4YrgvsNj7H2KS96Il2WEobKrRe9GZ4UPdIOskOGRp21f1l8+GIUAQ
	+NyHaLA1Mijs1lE22/fEHZwn3B8+2ifb7zraR1eJjf8iLkMnMGPkk3tGARtMZ7tDCpi+
	BcRH0hkqEsFXvKlbCXiWOYFhnZU9X5ZkRRPrfsN53dyXC42/dSMkf51jb+XLgzGKX8td
	nUq4y5Vh59wEdbH8aKGhWyIX3KxetuYVLRgzTZGNVEptieEIV76kCWHl/wn6HL272OCD
	oo+w==
X-Gm-Message-State: ABUngvekjcQpxdcjvE/Pis5FVgsY8VJZCpQvVamPnYhjEc2tibbZb2JraVSSqxZryKNZ0w==
X-Received: by 10.25.204.213 with SMTP id c204mr4761998lfg.70.1479028686956;
	Sun, 13 Nov 2016 01:18:06 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-55.pppoe.spdop.ru.
	[109.252.90.55]) by smtp.gmail.com with ESMTPSA id
	206sm3978961ljj.32.2016.11.13.01.18.05
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 13 Nov 2016 01:18:06 -0800 (PST)
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
To: Daniel Kiper <dkiper@net-space.pl>
References: <C91F0381-2C9A-4A8A-AEE4-4743F238D34B@cloudflare.com>
	<56FB59AD.9020804@gmail.com>
	<CALrw=nG2FmniQUb4hWG6g-O8rz_O5xsnBMYeMbV3RzTzvNooDg@mail.gmail.com>
	<CAA91j0XHd4LAd3u=OYTK8Q=aHY4UBgLbKv75G87zaNMGc7ChQg@mail.gmail.com>
	<C8482B7F-BC89-4927-A6F0-DE059B210638@cloudflare.com>
	<570884B6.2000302@gmail.com>
	<CALrw=nFvZQsjiCZiVZt=RPw8iUtuteexVLXGErayuZ_1HUUgMQ@mail.gmail.com>
	<CALrw=nHq+2kova4Lt+MawyF4+iaVHh4syVVYjkZgvNwweLpZ8Q@mail.gmail.com>
	<46B0C4EA-6158-4F12-A6EE-D2903327C8DB@cloudflare.com>
	<CALrw=nGOyceHTHX_BQd8en6Eb9S76BJ3dRvAZ-6SFZQ4AVy8xw@mail.gmail.com>
	<20161110135022.GC8924@router-fw-old.local.net-space.pl>
Cc: ignat@cloudflare.com, grub-devel@gnu.org
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <a85e9b72-408b-d525-8c0f-1e77c0d8d1ac@gmail.com>
Date: Sun, 13 Nov 2016 12:18:05 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <20161110135022.GC8924@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Sun, 13 Nov 2016 09:18:13 -0000

10.11.2016 16:50, Daniel Kiper пишет:
> On Thu, Apr 28, 2016 at 10:32:13PM +0100, Ignat Korchagin wrote:
>> Is this going to 2.02? I think it should, because it is a bug.
> 
> Andrei, could you take care of it?
> 

Yes, I will. I'd also appreciate refreshed patch against current tree.

> Ignat, please repost this (taking into acount Andrei comments)
> as separate email with proper SOB, etc.
> 
> Daniel
> 


