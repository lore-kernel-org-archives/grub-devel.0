Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cC89A-0004yp-Ev
	for mharc-grub-devel@gnu.org; Wed, 30 Nov 2016 11:54:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40385)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cC898-0004xF-M4
	for grub-devel@gnu.org; Wed, 30 Nov 2016 11:54:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cC895-0004Zf-EQ
	for grub-devel@gnu.org; Wed, 30 Nov 2016 11:54:14 -0500
Received: from mail-lf0-x22c.google.com ([2a00:1450:4010:c07::22c]:35649)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cC894-0004Y9-VA
	for grub-devel@gnu.org; Wed, 30 Nov 2016 11:54:11 -0500
Received: by mail-lf0-x22c.google.com with SMTP id b14so151265448lfg.2
	for <grub-devel@gnu.org>; Wed, 30 Nov 2016 08:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=c5a/Boixx6iMJkEeIdqiYUeTRqPMJ+1BBIOfMj69ha0=;
	b=zkBERauCesCWK0ZJLionG/ogTceH+tXGK3MPE1dOyShMSWfEi/Y0uQkDAvyV6xnpW9
	d4eT+vRd4aFQZPU9aIu48Yc5Xi1ZPgChCUfUmcLNekyTFhKvf/P8SfxV4SEeW/YaMoK3
	IHhIjOo11MZhMGh0uk31UZpS0yOo2rbmBpGcwGsqQD+MbmenJcTXhBR1Ub1JFob0pfU9
	uT+EhyXVTABVmLZS6Z7FK6E3TTwFDqJT9j9x+GNwX13JQ0G5m9QyCTs9NShKjUcr7o5A
	1BkIJgJkVPHLE2TOykd233pjn5J+XQYonFMqqLkXi6zD3rwqPSD66UlXlfF7onstOylx
	xW/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=c5a/Boixx6iMJkEeIdqiYUeTRqPMJ+1BBIOfMj69ha0=;
	b=il+OKerxsAMM9MVF8lfOTMMFjIQNS68pX2UmHHWiUQ6m4tYnTMEzty862yzIbuCK0K
	UJfSGe/DGulxZAofK3gGwwrAfXnnJTwQ6uAM0b2L6cs1/86MlS+XpTwu+97VeC7eJhK1
	REh+yBIA+AOTeryC5TMK88Rjn4vs5QMnkDLzMeEk9nBAoBkbpRHvetSuTSpdIdX+zO9z
	r04itV0D2Vub8VeKrvmE3WSciLG1ryb5ap8Etf2WWCzvMrU9g8xOEA5K9vx0TE8tPACb
	UjWIwrLBqiKz/eJWC5BUGFwpN1GPxkrHbJ3nZxWr7BH7s9ZCwvLSI9X+gHBD5uiwl/+G
	FASg==
X-Gm-Message-State: AKaTC01i5g/+e/PwwVcDZ5V+LihK7gw0V6xpprXFqK70l1h8cNT/1tduElKHLI4LI1bRAw==
X-Received: by 10.46.33.75 with SMTP id h72mr15502117ljh.27.1480524847356;
	Wed, 30 Nov 2016 08:54:07 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-110.pppoe.spdop.ru.
	[109.252.90.110])
	by smtp.gmail.com with ESMTPSA id 73sm14556913ljb.6.2016.11.30.08.54.06
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 30 Nov 2016 08:54:06 -0800 (PST)
Subject: Re: GRUB stdint.h is "leaky"
To: grub-devel@gnu.org
References: <CAEYzJUF9YiYaq+Gyecx87hU3j_rhKy4GVA7XqVe0RqeMR15guQ@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <fbbde8fc-b752-d9a5-6207-e71e0f8596ae@gmail.com>
Date: Wed, 30 Nov 2016 19:54:06 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <CAEYzJUF9YiYaq+Gyecx87hU3j_rhKy4GVA7XqVe0RqeMR15guQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22c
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
X-List-Received-Date: Wed, 30 Nov 2016 16:54:15 -0000

30.11.2016 18:42, Bjørn Forsman пишет:
> Hi all,
> 
> I noticed that grub-core/lib/posix_wrap/stdint.h leaks symbols. It
> pulls in <sys/types.h>, which in turn pulls in <grub/misc.h>. And that
> is how we end up with symbols like "grub_printf" from stdint.h.
> 

What exact problem does it cause?

