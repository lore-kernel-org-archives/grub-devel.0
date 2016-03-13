Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aezXw-00071n-UT
	for mharc-grub-devel@gnu.org; Sun, 13 Mar 2016 01:30:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58357)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aezXu-00071D-Su
	for grub-devel@gnu.org; Sun, 13 Mar 2016 01:30:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aezXq-0007OK-IV
	for grub-devel@gnu.org; Sun, 13 Mar 2016 01:30:34 -0500
Received: from mail-lb0-x234.google.com ([2a00:1450:4010:c04::234]:35625)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aezXq-0007OG-9p
	for grub-devel@gnu.org; Sun, 13 Mar 2016 01:30:30 -0500
Received: by mail-lb0-x234.google.com with SMTP id bc4so202248056lbc.2
	for <grub-devel@gnu.org>; Sat, 12 Mar 2016 22:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=6c4JD0E1O4Ef7/MOz8LhFT6jlqYkShqXJf99TNKj/Ho=;
	b=Y42RCKXhIZHshb8mZO4ZfAUrfGn6jcilxjqDVz51fZf9jD9uQzGT3e+rhHxZgsRQhC
	c93RAxV7paTP1pIq3cAd1ehQLB6CsKhlfVGxMUoKTSLsiZgZjdkUEic+Nkrsd68LN7YN
	5lK5U30LO3MWHKX6XQJ4aXU/0NOQtroBNqiPFs3ihLhXIvHLCzXPNHXYkx3M3gS4e7wu
	AyL53oO0gtWtvvpN4E7dxUKM/VUPULM8ixoE7uC85hfertxunZ2PheyjuGHq1NIHPwhB
	BZoCC7YS9eORsnWLokqJxOG9zekGJ3uyxxdkaBOCOO/U1rrN6zEd3n92jo5MiYl6mlcr
	j54g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=6c4JD0E1O4Ef7/MOz8LhFT6jlqYkShqXJf99TNKj/Ho=;
	b=eRGryI4ZuUjYIyK3WoLMl6i8RdhcidjrICq0+d80b/Om0T+Pwspprhxtsp3M6eOCUZ
	1X8x3StvT5gT9sslHrX/nwyeiDK4LpqzjwL4fD6CRb1dmxFRomeoDxBxavfULlDsU4sc
	rVIg+xRMfn7uuTyliE0naZsQdlmuge7T0HQASqlRFlv0Z/a1Dplb521kZPSBXdrcaFuX
	tEAUDyDR6Z2lQxSVJEjPT/wygd1Zw4kmWlUUaVpMOzZCBH6+ofS12TcNZvWsz0H+m1+K
	rW2XpeAT2b3FCy5m8YSMh/L2g7Sty3U5WocGeGOXNNGyuc4rGx673du0yFu0zmVIzzYs
	um2g==
X-Gm-Message-State: AD7BkJJ+4VaxHUjWeOjy7O+VBP631IxELcfjIX37iMyKtHqyBzdrMh4cjUXH58wNVoHOsw==
X-Received: by 10.112.160.232 with SMTP id xn8mr4716630lbb.22.1457850629412;
	Sat, 12 Mar 2016 22:30:29 -0800 (PST)
Received: from [192.168.1.42] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159]) by smtp.gmail.com with ESMTPSA id
	qn2sm2657816lbb.49.2016.03.12.22.30.27
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 12 Mar 2016 22:30:27 -0800 (PST)
Subject: Re: Bugs and tasks for 2.02[~rc1]
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	The development of GRUB 2 <grub-devel@gnu.org>,
	Colin Watson <cjwatson@debian.org>, Peter Jones <pjones@redhat.com>
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56E50903.1080701@gmail.com>
Date: Sun, 13 Mar 2016 09:30:27 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.6.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::234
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
X-List-Received-Date: Sun, 13 Mar 2016 06:30:35 -0000

02.03.2016 18:01, Vladimir 'phcoder' Serbinenko пишет:
> 
> Please bring up any tasks that needs to be done in your opinion for 2.02
> and not mentioned as separate thread with [2.02] in subject line.
> 

There were several coverity defects that had been marked as "Fix
submitted" by you quite some time ago but apparently fixes were never
pushed. Could you check if you still have them and submit?

