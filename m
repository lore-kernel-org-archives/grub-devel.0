Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ad2OG-0001EK-6p
	for mharc-grub-devel@gnu.org; Mon, 07 Mar 2016 16:08:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49055)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ad2OE-0001E9-Hc
	for grub-devel@gnu.org; Mon, 07 Mar 2016 16:08:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ad2O9-0006jY-GP
	for grub-devel@gnu.org; Mon, 07 Mar 2016 16:08:30 -0500
Received: from mail-lb0-x235.google.com ([2a00:1450:4010:c04::235]:33776)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ad2O9-0006jM-7L
	for grub-devel@gnu.org; Mon, 07 Mar 2016 16:08:25 -0500
Received: by mail-lb0-x235.google.com with SMTP id k15so146059862lbg.0
	for <grub-devel@gnu.org>; Mon, 07 Mar 2016 13:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=xtSC0BT3sSuoAikvMjbWRG5gr6wk24rc3Tnlt82WUME=;
	b=imQprM8Be4HEIwkuazjVQ2cX4Amg7anjIWULsoF6mDQleJUJGNySykUxU59Upf1n/o
	hGMhsxP/kU2Dk/F1+G6bQI2TIZj9cWKTW+RRWkA5xpz06CCOUMo6/+Uwpq2+4QLMUT1K
	bfFfsmfvAujOc96z+BAmaNRoqiwALthcx6kgg1aGe0cFu0nb5MckhojqHm3t85c+2pLG
	iZJbzB4VglhN76nTHBF37YYHAwz2u+xx26cgpaLOy19Dblrlv6hI3odwnC4WZ5Opr7hY
	6FbEGvowX2NmMwtU+sTa+/V/gl/jOPN9j7JCGoIY3ndqbUPW7ohgmphD2Ca8nE8Syoyo
	f8rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=xtSC0BT3sSuoAikvMjbWRG5gr6wk24rc3Tnlt82WUME=;
	b=WReYhMk9oSR7mIrw6e8LuqWk/1s9wbKJfDAq0iUO3yLi5bQ79a9PwPfxNPdVPexlps
	jYDYdjl3a/tOSWJZ46LnaoPvtFZlGQjWXbCURCCHd4zqjKqCHlNlFyfvoz/DaFu7RVua
	BU58b8gB7UYeHzTCoDjH3P8iR3dZUSTbqTLgxg6E2fDagpAwNm3YOzsGYXtQIBbczlzu
	YlZb3+dcMnysDp95Ia7BF+QtLUR7UHp7UVl5hgrFIKsBb5TGBdKP6LyWZGGSd6+m2K0z
	CpWKLvyP7KV/27/J9te8UzMHc3e4LOSDP0FRsQYna6EL83JwoAYY5I+2VJdGn6fg9whk
	/v+g==
X-Gm-Message-State: AD7BkJJj2/sdAsL68ns/m2LUBALFcUq+knWDCCutBK3VLMa2l9eYeQNXtyD+31BVID0inw==
X-Received: by 10.25.83.8 with SMTP id h8mr271558lfb.167.1457384904314;
	Mon, 07 Mar 2016 13:08:24 -0800 (PST)
Received: from [192.168.1.42] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159]) by smtp.gmail.com with ESMTPSA id
	n185sm3018586lfd.11.2016.03.07.13.08.23
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 07 Mar 2016 13:08:23 -0800 (PST)
Subject: Re: Bugs and tasks for 2.02[~rc1]
To: Peter Jones <pjones@redhat.com>,
	Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<20160304200641.GC27106@redhat.com> <56DA9AE8.3010006@gmail.com>
	<20160307190016.GA13163@redhat.com>
	<CAEaD8JOWrxf3pytScdZdzcrF1sLR4Fu1VVKgJd5ct3zDg3V4fw@mail.gmail.com>
	<20160307210331.GC13163@redhat.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56DDEDC6.6080903@gmail.com>
Date: Tue, 8 Mar 2016 00:08:22 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
In-Reply-To: <20160307210331.GC13163@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::235
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Colin Watson <cjwatson@debian.org>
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
X-List-Received-Date: Mon, 07 Mar 2016 21:08:31 -0000

08.03.2016 00:03, Peter Jones пишет:

> I'm curious as to why you think "linux16" doesn't work for Linux,
> though.  We use it 100% of the time in Fedora and RHEL, and upstream x86
> kernel maintainers have expressed a preference for it.  Using "linux"
> instead seems to break much more, for example EDD often does not ever
> get exposed to the kernel when it's used.
> 

Every now and then I thought about adding EDD to linux loader but as
nobody actually complained I never felt like doing it. Not sure what it
is used for as well. How knowing BIOS disk order is useful on Linux?

