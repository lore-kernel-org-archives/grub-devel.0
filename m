Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c5Vfb-0003iP-Kc
	for mharc-grub-devel@gnu.org; Sat, 12 Nov 2016 05:36:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36968)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c5VfZ-0003iA-Dn
	for grub-devel@gnu.org; Sat, 12 Nov 2016 05:36:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c5VfV-0006c5-G6
	for grub-devel@gnu.org; Sat, 12 Nov 2016 05:36:21 -0500
Received: from mail-lf0-x229.google.com ([2a00:1450:4010:c07::229]:33722)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c5VfV-0006bj-97
	for grub-devel@gnu.org; Sat, 12 Nov 2016 05:36:17 -0500
Received: by mail-lf0-x229.google.com with SMTP id c13so28454111lfg.0
	for <grub-devel@gnu.org>; Sat, 12 Nov 2016 02:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=nezUvq3Df+Z70opdQo9qRr4mttiEiqJHKIvpe/TfpQU=;
	b=hDrk/g4t+5AExjdfqRR6BZfU48f9dyaaynMLmt39uX7rmEYj6NfWX2KcWG1axfc42g
	RoL4WAFO2oY2EtHyx1cZu6vXyeA6tzEBjmfNEOsHxatPJqTPz5R64GLdO9DqjSznKeRe
	qxHQYKDKSWKipGDYeMo3wCq59Dvd5jl6CvzK1b+0ZqJZ/x5ZmpVOpU2+E1HUPKuN619x
	Nj8zEMYJWt7MqpVX+8U3VzzroGaOnso3hd4IuT/YA8k6RykjHfhUwwSu4a8GWIvSWSf6
	Djg7TE7+vCb+IOhkSjlzEX/UK8/xP2Prkh1Et5mIzIbhr1lNlY6/pnvQqw4x2vOsyEqr
	lzHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=nezUvq3Df+Z70opdQo9qRr4mttiEiqJHKIvpe/TfpQU=;
	b=f0XlCKkcUbJf8jM8wk8tsEZCHFurG9yGfuzHgfsEjivklYJZ/i0hPPPAq4ZcWop8xk
	HhGPu0RusLT5wO3xwrpS0XMNYzUY/eCbT4q28Y5EJFjdTxnuhCrgWP9stv1OiWG4oJj2
	IhoFYlDT1hScUJezX6a84nVPJWRZ/YxluUfj9nROiJjmh3WoNRmekCSi013dEuQNJ6fB
	ZdDQnKHxtqrU0XSpAWPEQNpKj5p1ytWrPWU8kNzBnVyzvtV44jUGHK4ezBetAI2SBCMl
	rWaiGTJzES+8j4n3yE58fVLuZng+HoQc0z0OLUaFV1/TBHnIE2+7AcIFJz2FWaHBzAn9
	XjJg==
X-Gm-Message-State: ABUngvcYOpbGWfd7D9O17DTDFtB2e/swYzsIQ+ihG5QqKpE0U+/MWyfpORLAT83co2mqnQ==
X-Received: by 10.25.75.80 with SMTP id y77mr3949142lfa.173.1478946975556;
	Sat, 12 Nov 2016 02:36:15 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-55.pppoe.spdop.ru.
	[109.252.90.55]) by smtp.gmail.com with ESMTPSA id
	c66sm3089151ljd.44.2016.11.12.02.36.14
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 12 Nov 2016 02:36:14 -0800 (PST)
Subject: Re: grub translations outdated
To: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <75b786e9-da3a-35f7-e5e0-2af67e649523@gmail.com>
	<20161102182559.GC21819@router-fw-old.local.net-space.pl>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <61d4229a-a52f-aba9-eccb-3141c37d5fcc@gmail.com>
Date: Sat, 12 Nov 2016 13:36:14 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <20161102182559.GC21819@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::229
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
X-List-Received-Date: Sat, 12 Nov 2016 10:36:22 -0000

02.11.2016 21:25, Daniel Kiper пишет:
> On Sun, Oct 30, 2016 at 09:02:32PM +0300, Andrei Borzenkov wrote:
>> I noticed that translations at
>> http://translationproject.org/domain/grub.html stop with 2.02-beta2. How
>> translation templates for new releases are managed and appear on this site?
> 
> Here you can find more info: http://translationproject.org/html/maintainers.html
> 

I know this link. The question was more - what is process on GRUB side.

