Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeRNc-0004Lv-1N
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 13:01:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48817)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aeRNZ-0004HC-4V
	for grub-devel@gnu.org; Fri, 11 Mar 2016 13:01:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aeRNV-0006Tj-17
	for grub-devel@gnu.org; Fri, 11 Mar 2016 13:01:36 -0500
Received: from mail-lb0-x229.google.com ([2a00:1450:4010:c04::229]:32787)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aeRNU-0006TI-LS
	for grub-devel@gnu.org; Fri, 11 Mar 2016 13:01:32 -0500
Received: by mail-lb0-x229.google.com with SMTP id k15so167418487lbg.0
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 10:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=lM4Qf5qGcKDv4UUtOcxs/QeodserdhmfzCN90EimiOM=;
	b=xcR+89zH/T0IF/iAYZURY929LQBrnBquSoOKBI20998rQQGn1SGkNzmHPrqOJ4I3RJ
	cGzp7mT+dSn9BR/OsDBbDa92AcrNVBgy48VACwQDSGMss539O0rYnznfqHZ+mr+kP4tB
	gjn/eV52Zo3uy+0OtBYoqNxXH3U+pJXPfaPcRXDoq4aO6g7fgBlb8qQBsf7ZrNr8D2cK
	wSsjhFiVBGbT3i/PfdmXU/mdKPHKUv/T0ih07Luf/hIvV48W6UEgyPp+a0d13GjJYomL
	RHnf7qIsHMQIbnO/Oi4urPA35xLn7WG9YvqiqqP/QGstU796UTThVycJpVd8DsHWwta9
	G6XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=lM4Qf5qGcKDv4UUtOcxs/QeodserdhmfzCN90EimiOM=;
	b=fKX8qF6vugjWLWyCRUbyofdKGoMf2jvM7/17f0Y1Q1gluOt+unmuw0ynH+zks9erUa
	vlhuUImzd0JGtrXGDKbC5N0dC/zz6+BNm3RcwwEBQwlQAxC/Sz0DPvcVtLPnrWfhGk3A
	VlMBWooX1vU0mdJw0y9wfUdL485hdzzCqBu0j1f3iRH7fBwoOfZ5JJXzN5dRbXzf4W+5
	98jNGil7gI6FRzmeKrEQIeo2cx5Hv67Ox8pTv0EQwhG7SDqHfkjh4AdxHdnZVRS2vrkO
	xZJHdxqT147t8p9mSBrEug9Z61b98DqMs2BJj3ZASQuvuanp7ni4j9sFdj4JZ9Gm1dXk
	t7Fg==
X-Gm-Message-State: AD7BkJLNMHmfStawfx1sYT5913puB3/AYGBI5gCxbuDJbrUkvQWjA03BwJ5S4Drt+9a4mA==
X-Received: by 10.25.42.13 with SMTP id q13mr3835314lfq.96.1457719291626;
	Fri, 11 Mar 2016 10:01:31 -0800 (PST)
Received: from [192.168.1.42] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159])
	by smtp.gmail.com with ESMTPSA id nv8sm1492958lbb.7.2016.03.11.10.01.29
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 11 Mar 2016 10:01:30 -0800 (PST)
Subject: Re: Bugs and tasks for 2.02[~rc1]
To: Peter Jones <pjones@redhat.com>
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<20160304200641.GC27106@redhat.com> <56DA9AE8.3010006@gmail.com>
	<20160307190016.GA13163@redhat.com>
	<CAEaD8JOWrxf3pytScdZdzcrF1sLR4Fu1VVKgJd5ct3zDg3V4fw@mail.gmail.com>
	<56DDE5B0.6080002@gmail.com> <20160307211053.GD13163@redhat.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56E307F8.60403@gmail.com>
Date: Fri, 11 Mar 2016 21:01:28 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.6.0
MIME-Version: 1.0
In-Reply-To: <20160307211053.GD13163@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::229
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	Colin Watson <cjwatson@debian.org>,
	The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 11 Mar 2016 18:01:38 -0000

08.03.2016 00:10, Peter Jones пишет:
> On Mon, Mar 07, 2016 at 11:33:52PM +0300, Andrei Borzenkov wrote:
>> 07.03.2016 22:57, Vladimir 'phcoder' Serbinenko пишет:
>>>>
>>>>>>> I would also appreciate if distros would tell which patches they would
>>>>>>> carry if 2.02 was released as it is now. If some patches are in more
>>>> than 1
>>>>>>> distro we probably need to look into including them.
>>>>>>
>>>>>> Well, I have a bunch of patches that need to be clean up (or even
>>>>>> re-examined), and I've also got the secure-boot branch here:
>>>>>>
>>>>>> https://github.com/vathpela/grub2-fedora/tree/sb
>>>>>>
>>>>>> Which is all the patches distros should be carrying to work with Secure
>>>>>> Boot correctly.  This branch is also recently rebased against master,
>>>>>> though I'm not sure what the current thinking is regarding their path
>>>>>> upstream.
>>>>>>
>>>>>
>>>>> Personally I'd rather include support for it. I'm tired of linux vs.
>>>>> linuxefi nightmare, and patches have been in the wild long enough.
>>>>
>>>> So what's the path forward, then?  Just make all efi use linuxefi, like
>>>> linux vs linux16?  That's pretty close to what I've got already, except
>>>> on arm where it's just "linux" in EFI mode as well.  But we could make
>>>> those aliases for the same thing on that platform easily enough.  Or do
>>>> you have something else in mind?
>>>
>>> RedHat/Fedora config is too platform-dependent and platform is detected at
>>> mkconfig time rather than at runtime. This is a problem as runtime and
>>> mkconfig can be different. Case that I see often is coreboot failing due to
>>> use of Linux16 (which is a valid protocol for coreboot and is used for
>>> memtest but Linux crashes with it) but other cases exist, like enabling or
>>> disabling of SCM or moving disk to another computer. Can we fix this by
>>> introducing some helper to detect it on runtime? It can either be a
>>> function or a real command
>>>
>>
>> Yes, of course, that was what I actually mean - get rid of special
>> linuxefi and just fold processing into standard linux command. We can
>> simply always call shim protocol if available on EFI; it should return
>> success if secure boot is disabled so should be transparent.
>>
>> What is really a problem (or at least rather more involved) is
>> chainloader. If secure boot is enabled, we effectively need to implement
>> complete relocation of PE binary, bypassing EFI. I remember several
>> interesting bugs in this code in openSUSE :)
> 
> We've already got something like that (I think derived from the SuSE
> patch) here:
> https://github.com/vathpela/grub2-fedora/commit/4ea532fc9f8af1b1b23f424e3205c5eebfa8f877
> 
> I think at this point it seems to generally work.  Note that we're
> bypassing EFI for loading, but we're still calling into shim for the
> verification, so there's not a validation loophole here.
> 
>> One more thing is module load. Currently patches disable it and use only
>> modules included in core.img. I think we could relax it and allow module
>> loading from internal memory disk. This will allow distribute signed
>> image as grub-mkstanalone, making available full GRUB functionality.
> 
> I'm not seeing what this accomplishes.  We don't have major limitations
> on e.g. bootloader size on these platforms, so linking in the modules
> we're comfortable supporting the first time is not a big deal.  Maybe
> I'm just missing your point though?
> 

Modules included in image are loaded and initialized when GRUB starts;
we may not want to do it for every module (in some cases modules are
mutually exclusive). Including only selected module almost sure means
you will miss some command when you need it (I remember attempts to
debug problems on EFI and finding that none of usual lsefi & co are
present). Having them in memory disk makes full functionality available
without any unintended side effect (except slightly increased size).

