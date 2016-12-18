Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cIiWA-0005vD-Th
	for mharc-grub-devel@gnu.org; Sun, 18 Dec 2016 15:57:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56814)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cIiW8-0005uu-Va
	for grub-devel@gnu.org; Sun, 18 Dec 2016 15:57:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cIiW4-00062N-5y
	for grub-devel@gnu.org; Sun, 18 Dec 2016 15:57:13 -0500
Received: from mail-lf0-x22e.google.com ([2a00:1450:4010:c07::22e]:35780)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cIiW3-00061e-Ur
	for grub-devel@gnu.org; Sun, 18 Dec 2016 15:57:08 -0500
Received: by mail-lf0-x22e.google.com with SMTP id b14so41832505lfg.2
	for <grub-devel@gnu.org>; Sun, 18 Dec 2016 12:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=Er6saxjDnHZlGan5jT85cGJ3wyl0+bQsvKQFG/V+23c=;
	b=Zg/kSJG/zykVOGDdAciBjToQiHeSUVFcIhUHLuzXSOHchhCJR6GJnZruWogJHNe/L/
	b672Zj1UvkU0kpw0bqu9bgq3nWZq5EskzeUPCuZPdnqEUZW5yhjlMYnEv3eZd554/FcL
	B7GJB3ivvgRe4+EDLHJB99nGN3FHvEPca2pyy4f1DdU/7GwO+A6N+Ogo0H7a8W6Qkfh+
	+fZawg1VAlznp2CRvvm87Syfv+oot9UsIfG8Qs13n7e+eA5+m0ad2mzB6UB/qVGK+q6j
	fWETkli8kGRsgDP0ZEaEFvNc1btjXurz/esQ6YA2jv6kAASSdlgi3nT+8t2su/JucmOj
	M1gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=Er6saxjDnHZlGan5jT85cGJ3wyl0+bQsvKQFG/V+23c=;
	b=J6zLADNO6vX6zTWnWahGR64ZhOdMCcwd31XzOMYam9s9kMCBTzGLuUYMI+a+GbgXbt
	lluLonxvD+iwKpkDOVXbpYvyJNOVug4dCCLj1qJn/Qnu3nCUGHL/ZZr29+SxtpFYIHvP
	uSVzRjC18YsyzGWZHXqDXlGP5YRH5dnUV8f4WboxCDuMq8YiUy4KgHw6/dAdHjTAUQR8
	kbQCWSpcQ3KNm+hiN0C0zHhNV8P+Qtvh8BEeeDVu6MACpq40m6ZqGCppSmUK/SgTmoso
	NRv8/b/DHyA5v2URANvPpfKSs7ZyQDQnUTl2GLqKqlvItKGdlqB2iju4T4HC3Lf5ppPu
	fqeg==
X-Gm-Message-State: AIkVDXK3/OZi4O34E6jWpkHMgwuwG4vCGdxmg01nGEHL0A6toQSjzfGma2RYfKCnzMO5Aw==
X-Received: by 10.46.1.227 with SMTP id f96mr6035251lji.14.1482094626437;
	Sun, 18 Dec 2016 12:57:06 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-110.pppoe.spdop.ru.
	[109.252.90.110]) by smtp.gmail.com with ESMTPSA id
	c25sm3205753ljb.32.2016.12.18.12.57.05
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 18 Dec 2016 12:57:06 -0800 (PST)
Subject: Re: [PATCH] include sys/sysmacros.h for getting major() definition
To: Khem Raj <raj.khem@gmail.com>
References: <1482090557-15453-1-git-send-email-raj.khem@gmail.com>
	<7403132d-12f4-a41f-7259-d2004c01350f@gmail.com>
	<9DE3275F-0D26-4757-A74B-9FA574376DBE@gmail.com>
	<e7397ee7-4b73-db17-fde0-fb88b4a4cbcd@gmail.com>
	<E81FE129-9809-4569-A636-C85FDE2A1C07@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <c2f3a5ec-f28c-086c-666b-5cf76030c2ab@gmail.com>
Date: Sun, 18 Dec 2016 23:57:05 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.5.1
MIME-Version: 1.0
In-Reply-To: <E81FE129-9809-4569-A636-C85FDE2A1C07@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22e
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
X-List-Received-Date: Sun, 18 Dec 2016 20:57:14 -0000

18.12.2016 23:44, Khem Raj пишет:
> 
>> On Dec 18, 2016, at 12:41 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>>
>> 18.12.2016 23:38, Khem Raj пишет:
>>>
>>> Thanks for your review. On further investigation the issue seems to be autoconf related
>>> with commit
>>> http://git.savannah.gnu.org/cgit/grub.git/commit/?id=7a5b301e3adb8e054288518a325135a1883c1c6c <http://git.savannah.gnu.org/cgit/grub.git/commit/?id=7a5b301e3adb8e054288518a325135a1883c1c6c>
>>>
>>> grub is using AC_HEADER_MAJOR to find this out, however the check is failing
>>
>> Please attach config.log.
>>
>>

This should be fixed in autoconf commit
e17a30e987d7ee695fb4294a82d987ec3dc9b974 which will be in 2.70. I do not
know what plans there are to release it. Can you test if using current
autoconf GIT fixes this? You will need to rebuild configure using
updated autoconf.

