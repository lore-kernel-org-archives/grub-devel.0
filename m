Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bYZ7K-0006Gh-55
	for mharc-grub-devel@gnu.org; Sat, 13 Aug 2016 09:36:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33569)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bYZ7I-0006GY-Ha
	for grub-devel@gnu.org; Sat, 13 Aug 2016 09:36:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bYZ7F-0003QH-Dp
	for grub-devel@gnu.org; Sat, 13 Aug 2016 09:36:48 -0400
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:36036)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bYZ7F-0003QC-7C
	for grub-devel@gnu.org; Sat, 13 Aug 2016 09:36:45 -0400
Received: by mail-wm0-x22e.google.com with SMTP id q128so21225022wma.1
	for <grub-devel@gnu.org>; Sat, 13 Aug 2016 06:36:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=tIhYVzOHGyScanF9krPIR/gWttvg1q+E+7d6dW5z1m4=;
	b=K9W1zXskJpFUfA4s/SyN4m6Q5fseImqhsKTQOwpfK97gJn/UA+8RXATiQ6b5MThuSH
	LrUJTZdIjAx7mGCX4XZHFp4ERNMiKjRdCDsytYtTqvmHMh3Bj8UkraBCuSz0eUjas+IA
	v4xhtJ1DqvqbA6mMd1rDUvnTul7PCOrnnGEJGBKG3P9I2t0lyr+vorZG2lGuBu8EMha3
	WVlhbKk3M9K7SnPctZSr/oH0jed4fuXON2ZyNnNK+W+wZ3+2TVKeJKVOh/c7n03fFOq+
	oeW0rEQIU9dBski79zppQHE5Gefmw5Z08jURgLOY7C9JjbLXTEriI7Zyms3qZLh+KSOh
	f7vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=tIhYVzOHGyScanF9krPIR/gWttvg1q+E+7d6dW5z1m4=;
	b=TpjSXb+x7I4NKn1fKo/uwlT73D5QIu5cNwh+FCckqAwYRTsLhINzyM6NJ6mUNJKIU1
	eJ4eI1cad5oYb3koo1Ci3N3Noukf07b+/JTBXq/gF3ylaqpv/rJVC+aZZsVnVooIeMkT
	TBqLywG1rNpLNn+ne5LXqMTC4zpwJoSZqkvTRlyPT1pB0o1T9UzaHXXLYJ1gTUMmiBQh
	TB/GXP4CJWxSnTaZoY+kVaYnEDTIgkIsKaoB65361zCRPSbstJFiLPaeZ7XpjXs9kBbQ
	c08xXOlB6yOyLeaxspQ30l3EDt8xbkxhTPynPtnAJ5NmbHsnUv4x3N0oQLqKHcbQUNIq
	tN+Q==
X-Gm-Message-State: AEkoouth1AmTrGLE5EBWIcYcUr5JSABaTZwIRCJXRju/4c+xzFM0dAWHmNtGGxXDYM3Wvg==
X-Received: by 10.25.16.162 with SMTP id 34mr3682966lfq.127.1471095404177;
	Sat, 13 Aug 2016 06:36:44 -0700 (PDT)
Received: from [192.168.1.43] (ppp109-252-91-231.pppoe.spdop.ru.
	[109.252.91.231]) by smtp.gmail.com with ESMTPSA id
	k63sm1717591lfe.48.2016.08.13.06.36.42 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 13 Aug 2016 06:36:43 -0700 (PDT)
Subject: Re: [PATCH] Add missing va_end() to xasprintf() in grub-emu
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <57AEE043.4010600@akeo.ie>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <61dcc45e-3113-9f65-01c2-964ad6c8c27f@gmail.com>
Date: Sat, 13 Aug 2016 16:36:42 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <57AEE043.4010600@akeo.ie>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Sat, 13 Aug 2016 13:36:49 -0000

13.08.2016 11:54, Pete Batard пишет:
> Hi,
> 
> I believe there's an unbalanced va_start/va_end pair in grub-emu.
> This patch fixes it.
> 

Applied. Thanks!

