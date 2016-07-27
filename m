Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bSHXQ-0006VU-Dj
	for mharc-grub-devel@gnu.org; Wed, 27 Jul 2016 01:37:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53069)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bSHXO-0006VJ-Ll
	for grub-devel@gnu.org; Wed, 27 Jul 2016 01:37:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bSHXK-0003Ru-Il
	for grub-devel@gnu.org; Wed, 27 Jul 2016 01:37:45 -0400
Received: from mail-lf0-x229.google.com ([2a00:1450:4010:c07::229]:34877)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bSHXK-0003Rq-9S
	for grub-devel@gnu.org; Wed, 27 Jul 2016 01:37:42 -0400
Received: by mail-lf0-x229.google.com with SMTP id f93so19458653lfi.2
	for <grub-devel@gnu.org>; Tue, 26 Jul 2016 22:37:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=TNkouS8VsDM/eZiwxE3qav+TVGjVo7yCgMflA7mBQ1M=;
	b=sxzFsbj8KyNHj6nUNNHzRyt1Me3NuzG0A2xT+KHq4V5A3vCaFKVVdVosfcIXfFfZ+h
	PmYqUtzy2JZn6LtEoOv7F/E5N/4i5GtOh9+B8IZ7BUXtRWSWoGKnoDEhth8PuBbVzCia
	aNMiwG/e9x7wIC1FEN3oT7ncy+oD3rtLXwZtB94mtSkiZoxjUpaHTNWjz4F2ag2kvTPd
	CCduYRnqm0RqY4FKF2cW9J3I90qoGnnjjiC6xtqfXCZ7chE6tK6/FMRgQcAdRdOAIp7N
	/XoGSmygdGzMInEvANYxIB/KzOiHN5XKpyQlRQoiMUN1tsEIkL2mKG3zeca4wSoCgJxI
	O6qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=TNkouS8VsDM/eZiwxE3qav+TVGjVo7yCgMflA7mBQ1M=;
	b=b6/I98b88mOpKGFWBJcTj1HS8BpmjL0xrLiMUejvs3NQVrl/R6+E9sIKvYzd7Nj+if
	eTxzl1SnHsCPGHk9vOC27TsjEKWRWKv0NkNtvbn9AEV37A0gLqeSQr74e1YlZAvUkYcn
	HKfSVmknfs0U7on2yAq1yt5pUK8cTeUkmqBp/81iuVCmB9Oem3xudYQCihyaWrizOQkx
	zzkAk9+IH/JWPPSVhRIYKeLZXdQllRGvxEAocfZ0c1EZTCYgbJgNxj5dXKdDyhSjcCXh
	Ph7VyDCKhIW0KgjGxdn+suhRA+mzCNtx3z5U6nVpX9k64tlA80QEleZT1ubBxXthCmZy
	BJhA==
X-Gm-Message-State: AEkoousvG1CieTaOKUZzwWK9REWchJXz/EVKA9NBIE1fqcHuSRUctsZOu635kPLnlDl+LA==
X-Received: by 10.46.0.5 with SMTP id 5mr10655379lja.59.1469597860883;
	Tue, 26 Jul 2016 22:37:40 -0700 (PDT)
Received: from [192.168.1.44] (ppp109-252-91-231.pppoe.spdop.ru.
	[109.252.91.231])
	by smtp.gmail.com with ESMTPSA id 136sm671522ljj.0.2016.07.26.22.37.39
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 26 Jul 2016 22:37:40 -0700 (PDT)
Subject: Re: Patch for German keyboard layout for the at_keyboard input
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <5738BDB1.2070005@posteo.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <97ebcfd2-0d7b-e9cb-8462-ce15e8bcf659@gmail.com>
Date: Wed, 27 Jul 2016 08:37:39 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <5738BDB1.2070005@posteo.org>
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
X-List-Received-Date: Wed, 27 Jul 2016 05:37:47 -0000

15.05.2016 21:19, fgndevelop пишет:
> 
>  Also I patched at_keyboard.c. It has a minor typo, in line 91 both scancode 0x52 and
>  0x53 are mapped to the same GRUB_KEYBOARD_KEY_NUMDOT. This is wrong, scancode 0x52
>  has to be mapped to GRUB_KEYBOARD_KEY_NUM0 (as that's what it is).
> 

set 2 was apparently reversed too. Applied, thanks!


