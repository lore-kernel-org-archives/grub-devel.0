Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aq2Vk-0001zD-G6
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2016 13:54:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36687)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1aq2Vi-0001v6-A8
	for grub-devel@gnu.org; Tue, 12 Apr 2016 13:53:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1aq2Vd-0006oA-PQ
	for grub-devel@gnu.org; Tue, 12 Apr 2016 13:53:58 -0400
Received: from mail-wm0-x242.google.com ([2a00:1450:400c:c09::242]:35599)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1aq2Vd-0006mp-Hs
	for grub-devel@gnu.org; Tue, 12 Apr 2016 13:53:53 -0400
Received: by mail-wm0-x242.google.com with SMTP id a140so7429438wma.2
	for <grub-devel@gnu.org>; Tue, 12 Apr 2016 10:53:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=fG4KvH8mVYwlwDe65vbC7Gop/2LEDaiwtCOOUbTZBho=;
	b=mO8z3QwMCnNDtGi4QwFs6XrANUm+Ktyar3oY7sTvFbcVntZX8g/Ywbvz41osEN9KkQ
	YqmCJZTmuc8O6yuOJpXEXWqRJEKHmGVDI8MN5N6KAq/Zo/611eA7Dd+H7AD/kXOAHvJS
	IMrOGBd+j1rYsCo/fuSw1GbU4H5RmUXUB/dJAZEthw4g/I2jS8Tq5gMH4IBG0mf0Du5J
	UuNtVv4eYBOBKMg74+2EYDDuxcweu+JrN7lOeY0RIs2tWdTzDzmiX8HZhEQG98HZVY1+
	yW4oZrRwY1VcZxMXE2JDfSWZPPLLBJaCQAHOdrZ39oWf0yiUK1opU5FRkjwMsFCVGUKX
	lb/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=fG4KvH8mVYwlwDe65vbC7Gop/2LEDaiwtCOOUbTZBho=;
	b=clIrOER2hIk37uVknYuruc/YZPEYemYxCIuKfcMwqioPNjhLbEnXh2jBQf7+qUjVte
	VlO2an+w4Oe+5hPsGnjghZz5yH6Pnw23AcTMI8AruQbW2OO2T9d3l5p67T8+w3ac5HZm
	+IyNLslpO4BKDDbeAk60+Zp7uddB38IC8UHrLvDLu9eWPhSPVPyenXQjjY0cbcwzDf57
	sH5hUnrmAdoizPstkPx2+VdVYPWYXZ1gaEBeVBjAE8kkd/LnMVCeYn7oydnhYeRnDsjz
	bo6t+DrxXkqndzPY7FNA7xiNMkzAgYImyQXLW8JebvVvvkT9r93ypaUNDMnparAhstJQ
	InmQ==
X-Gm-Message-State: AOPr4FV6ga9Ah0uWq9fue27GR96Sh3M422q4698bE8y5S21Z20W45I4pid9Q09SocvG2rQ==
X-Received: by 10.28.165.142 with SMTP id o136mr5475929wme.31.1460483632599;
	Tue, 12 Apr 2016 10:53:52 -0700 (PDT)
Received: from [192.168.0.76] (cpe-70-123-244-133.satx.res.rr.com.
	[70.123.244.133]) by smtp.gmail.com with ESMTPSA id
	w202sm23887450wmw.18.2016.04.12.10.53.51
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 12 Apr 2016 10:53:52 -0700 (PDT)
Subject: Re: Bugs and tasks for 2.02[~rc1]
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Colin Watson <cjwatson@debian.org>, Peter Jones <pjones@redhat.com>,
	Andrey Borzenkov <arvidjaar@gmail.com>
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
From: Bruce Dubbs <bruce.dubbs@gmail.com>
Message-ID: <570D362D.1020505@gmail.com>
Date: Tue, 12 Apr 2016 12:53:49 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:42.0) Gecko/20100101
	Firefox/42.0 SeaMonkey/2.39
MIME-Version: 1.0
In-Reply-To: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::242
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
X-List-Received-Date: Tue, 12 Apr 2016 17:53:59 -0000

Vladimir 'phcoder' Serbinenko wrote:
> Hello, all. I went through the list of bugs and created a shortlist of bugs
> that need to be looked at for 2.02. I have marked them with plan_release_id
> set to 2.02.

[snip]

> I would like to come up with a complete list of 2.02 blockers in one week
> time, so that we can have a reasonable timeline

Is there an updated list of blockers?  Is there a time estimate for the 
2.02 release?

   -- Bruce



