Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1depk3-0004Ms-IV
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 17:39:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47292)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1depjx-0004MP-Vh
	for grub-devel@gnu.org; Mon, 07 Aug 2017 17:39:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1depjt-0005bA-9p
	for grub-devel@gnu.org; Mon, 07 Aug 2017 17:39:10 -0400
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:38262)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pete@akeo.ie>) id 1depjt-0005a9-1N
	for grub-devel@gnu.org; Mon, 07 Aug 2017 17:39:05 -0400
Received: by mail-wm0-x22e.google.com with SMTP id m85so16572754wma.1
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 14:39:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=akeo-ie.20150623.gappssmtp.com; s=20150623;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-language:content-transfer-encoding;
	bh=yo6z8HKbjX6jGinF6ffXWcAmxtnEnfwQPvwQEWLgWWI=;
	b=gWJ31pORlcxWEnYt9Ur9huy5lmbDbj1782kb4SlEt9eMWXGWltPKj9Le6A4xuNMqs8
	nUZrD0k87CEB8Kw3VlGOa+wPh+SszO9FtknULbKFrsZITqpGQS4LfrW/PEqFg7hq2Pfi
	IWYLjuNO4OkWbJ9BZfIPQVtYGu8GdU4lrJxdQZA9bsHq47xEqg4PG37ruey6zyOHQq5B
	cQGPcClNaxuYmN6lHnOdohY5LhS8NJo4I7ozcdOOne+ipHaMaPsGOEP4HhDoNqHkT19d
	xwDKwalQlU3/DmMzGdF2Wcs1xatrNT2VgE9ptP4FVmOcXI/p4w3Br7xPLsdebXcAO9ns
	40yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=yo6z8HKbjX6jGinF6ffXWcAmxtnEnfwQPvwQEWLgWWI=;
	b=XWHP3tlTnXszgNzgkHaT7l2d3rcHSkSuomnLHnTfnPw71+ViGiGwP6/agyYIt4+wTh
	z+wt7D9b8DTxQeiJ33nyz2ibOFpgPll4dz7pSqs/xF23DjZRMyBsSKowy7cYErqHSbNQ
	Lt92R5fGw+Xxta0f9VwsQQDbsZhQ+XUBJYDOsaG5ko5RabnA0epdsgRbXE0hkxZvXIcI
	0WGtcIo2camBGbtqqJ0GOWvVC+JcY7RLl80507UZtWbR9FBoMsIyWIp5R0Ybdvz+P08Y
	4rVEZIH+pBueYPY3zQKo9SEW4TccMdbRtVKTCTMOH26PmI4QK58eF6wl3S06ESmZ7jC7
	sgLQ==
X-Gm-Message-State: AHYfb5jkElZQRBhcv/1pfPw/fUpQc47ASPuFd0JSyosiO5x0vNNnD5OQ
	lpLBIpUkiAt75QRZEDCzPQ==
X-Received: by 10.80.241.8 with SMTP id w8mr2170838edl.245.1502141943403;
	Mon, 07 Aug 2017 14:39:03 -0700 (PDT)
Received: from [10.0.0.101] ([84.203.43.41])
	by smtp.googlemail.com with ESMTPSA id
	g52sm41538edg.34.2017.08.07.14.39.01 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 07 Aug 2017 14:39:02 -0700 (PDT)
Subject: Re: [PATCHv2 2/3] core: use GRUB_TERM_ definitions when handling term
	characters
To: grub-devel@gnu.org
References: <8547b92e-8df0-63a5-25bb-29a85921f418@akeo.ie>
	<CAEaD8JMNcTotU=W5CUohuQt6oSR4yxpoVUs65fJmkeMkE0q1_w@mail.gmail.com>
	<76c07312-6053-0b9c-e456-c8fa4e457e47@akeo.ie>
	<CAEaD8JNgLOKrWehiwSHnAC6zY8iDUFtE9kW5NYb0+knJhk573Q@mail.gmail.com>
From: Pete Batard <pete@akeo.ie>
Message-ID: <beff1e44-8e33-15f4-9500-2d5c453b6dfd@akeo.ie>
Date: Mon, 7 Aug 2017 22:38:58 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:52.0) Gecko/20100101
	Thunderbird/52.2.1
MIME-Version: 1.0
In-Reply-To: <CAEaD8JNgLOKrWehiwSHnAC6zY8iDUFtE9kW5NYb0+knJhk573Q@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22e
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
X-List-Received-Date: Mon, 07 Aug 2017 21:39:14 -0000

On 2017.08.07 18:29, Vladimir 'phcoder' Serbinenko wrote:
> In several places it was misused. I've thrown them away and committed 
> the rest

Looks good. Thanks.

/Pete

