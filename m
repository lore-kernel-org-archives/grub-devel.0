Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bl8Ur-0000vA-SL
	for mharc-grub-devel@gnu.org; Sat, 17 Sep 2016 01:49:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34517)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bl8Uq-0000v4-Am
	for grub-devel@gnu.org; Sat, 17 Sep 2016 01:49:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bl8Um-0002Ew-6l
	for grub-devel@gnu.org; Sat, 17 Sep 2016 01:49:03 -0400
Received: from mail-lf0-f43.google.com ([209.85.215.43]:33799)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bl8Ul-0002Ee-VV
	for grub-devel@gnu.org; Sat, 17 Sep 2016 01:49:00 -0400
Received: by mail-lf0-f43.google.com with SMTP id y6so2824218lff.1
	for <grub-devel@gnu.org>; Fri, 16 Sep 2016 22:48:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=gyoqySx3efRee8nrDi+9Y1yTqODdaOJQmyKbuY7kTXA=;
	b=pLRK7PMPpJMGV7O7cL/Sc9pyNJRErdhL5g4/t7EWYyk4Ca+dULJNyZuvuYkYzBFRp2
	zEuOJCkqXO80FqvtKaooYINTFHQJGodu9DyV6SjkZzw53EgvtwL89FyLSegMR4Kqr/0l
	8Yco9ZKilOmql2sycV0fhh7fH4AMH/rPDzXVfTBU5FnfMTi03EY8cZ7tSC8x2jMtmBms
	X6tQkbtSPcsO/+T8wXHNdPk0LrKPf2CJt1Sx969H4Jdhkxy0Y4fYR8pCdBY0BzY01y7s
	vRT9aWG9xAiLuG+KUQC29XQM0f/3Mq/Rx8j3DJajw5wUlcO8LmwJGG9MOux+A+sQoWeQ
	Pc0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=gyoqySx3efRee8nrDi+9Y1yTqODdaOJQmyKbuY7kTXA=;
	b=Vc6TTK7FR9RERlJzpv7/zFQXBlj51mWHcZwFO/9TqJffHB3GllsGffX8Acp6hJOkbu
	dFwUFX4G635Wz+vcElGqfnG95x3Ufhl2dcc9g+vxx+JAfOUYqOqUKMgNJIQfq3DL9b/s
	Y8T5/zBhSa50zmgWa6wuMskBUj3W3gyOEyy0RPbFxVqLPkGxkfzsEzztJc9aiylHaIaC
	J0f4nlMsAfi3PuJCpGDdvK6YLFUvATM2aCtGS+0krWK8Yg0Ii7LwqsiJNCMCn7BjWiaT
	8IN2YqLWCJpKIBcN1wF5T0KI/Wf0fOoOqt2Wfs0Y3htlyCHNk0PL6yqoR05uhppLy08b
	M8GA==
X-Gm-Message-State: AE9vXwPOhf/I2fXBQdiy2gsazP/H51qU/3ZoCtZaIiJhoXCvZvx2MGn28fw25dmltOKfrQ==
X-Received: by 10.25.213.14 with SMTP id m14mr7522234lfg.55.1474091278308;
	Fri, 16 Sep 2016 22:47:58 -0700 (PDT)
Received: from [192.168.1.44] (ppp109-252-90-102.pppoe.spdop.ru.
	[109.252.90.102]) by smtp.gmail.com with ESMTPSA id
	184sm2992232lfz.22.2016.09.16.22.47.57 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 16 Sep 2016 22:47:57 -0700 (PDT)
Subject: Re: How to use grub regex?
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <CAA0a8nVrmw3RUe7rMZZ44S9_BbrxJ1SDn9jUZ65QZ0xb+7GWAg@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <d2d3733c-b383-b362-c5bd-840d716b10bc@gmail.com>
Date: Sat, 17 Sep 2016 08:47:56 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <CAA0a8nVrmw3RUe7rMZZ44S9_BbrxJ1SDn9jUZ65QZ0xb+7GWAg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.43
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
X-List-Received-Date: Sat, 17 Sep 2016 05:49:05 -0000

17.09.2016 01:53, Mat Troi пишет:
> Hi,
> 
> I want to find out if a string contain certain word in grub.  I am thinking
> about using grub regex.
> 
> Problem:
> set string = (hd0,gpt1)/blah/blah
> I want to find if cd is in string, how do I do that?
> 
> 
> I tried "regex --set=foo 'cd' $string
> echo $foo
> 
> There isn't anything in foo, so I guess my regex is not correct.
> 

You search for 'cd' and there is no occurrence of 'cd' in string; why do
you expect anything to be returned?

