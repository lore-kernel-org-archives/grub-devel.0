Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cK9Mg-00061R-Fa
	for mharc-grub-devel@gnu.org; Thu, 22 Dec 2016 14:49:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48564)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cK9Mc-000602-VK
	for grub-devel@gnu.org; Thu, 22 Dec 2016 14:49:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cK9MY-0005oJ-38
	for grub-devel@gnu.org; Thu, 22 Dec 2016 14:49:19 -0500
Received: from mail-lf0-x242.google.com ([2a00:1450:4010:c07::242]:33516)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cK9MX-0005nH-T2
	for grub-devel@gnu.org; Thu, 22 Dec 2016 14:49:14 -0500
Received: by mail-lf0-x242.google.com with SMTP id y21so17656784lfa.0
	for <grub-devel@gnu.org>; Thu, 22 Dec 2016 11:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=Jvaq24FnWyxgKk3dgv5HAdQrMT3tINxeqKY9wQKUJYI=;
	b=TakNn0gPHv36NsltFQTu3XLr4Uk1+Aw1uoc5Sorg63KLfxSvB2jhaitQ2nIoaRFSKl
	R7NkHQ8X8QYkkQ2XdAbYt1+Tzun3IrYOzDg702wSqkfANmqxUdfPFymmvRsZjHDwVQck
	jSv3etAz4lF6Z66IsjM1veOQMmEROwkTwDGf7x6aasG5A3QkcsbLqcEZf6p/Tf/Un6X4
	PWoLMkyoBiZbgQ+uLYohSBMSB+izkqLJeKaUs+q/WQ7o+e1UTRWFzL9Aw8lPQgHZ421U
	zuqyGThc0LaSHl4GGOsfpGn827sou3O9wJu8CdjCWVR1XutIMVYCRtLYdVrVjJXwm01p
	3uOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=Jvaq24FnWyxgKk3dgv5HAdQrMT3tINxeqKY9wQKUJYI=;
	b=nr3Oa2wQU0p/9Ajnt/gwmBNmL/gWzezmToQUAdjzZxQVR/jsOq2HJHU57iKujQ5WaE
	appKl/AQaIRYWDVHgBaJf5Rzxx6ZHeHTWlhiMA+7pPHsC4abQ/IMwEhI1tM4ecJmiGQt
	GMOs0+1AFM0MjsF+sb/3v6vEONq5Ul2sZm3R/JP6HQexHsVfpd8a++ajOn5yxG4xN/rj
	jhyK52u5CvBSMm0ZSbjPIdYRwOxKGNuKqIy7WxuhqUwMf7H2spKhvYtnYvC0CPTrFBLJ
	fDtZgf6aMQqhzIXE47Iog6x+uwgCP/Otpy0Bhq6yS++rYyfuwlDCMmnXOo75hWigKdG9
	E4rg==
X-Gm-Message-State: AIkVDXJqhq/YTehyU2YF+3HJ6vr5Y4D4F+pAL/gbyWy0/e9qdDHXsYzvHfBbiS0h6ljwTA==
X-Received: by 10.25.27.72 with SMTP id b69mr3520302lfb.160.1482436152320;
	Thu, 22 Dec 2016 11:49:12 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-110.pppoe.spdop.ru.
	[109.252.90.110])
	by smtp.gmail.com with ESMTPSA id k7sm7213512lfe.37.2016.12.22.11.49.11
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 22 Dec 2016 11:49:11 -0800 (PST)
Subject: Re: [PATCH] include sys/sysmacros.h for getting major() definition
To: Khem Raj <raj.khem@gmail.com>
References: <1482090557-15453-1-git-send-email-raj.khem@gmail.com>
	<7403132d-12f4-a41f-7259-d2004c01350f@gmail.com>
	<9DE3275F-0D26-4757-A74B-9FA574376DBE@gmail.com>
	<e7397ee7-4b73-db17-fde0-fb88b4a4cbcd@gmail.com>
	<E81FE129-9809-4569-A636-C85FDE2A1C07@gmail.com>
	<c2f3a5ec-f28c-086c-666b-5cf76030c2ab@gmail.com>
	<8C5E42F1-65CC-4DD1-8558-6BBD9B2EEB70@gmail.com>
	<5399704f-3d0e-0151-a02f-bbb7c605159d@gmail.com>
	<386ABE6E-4EF5-4A07-8B8F-B463941DCE42@gmail.com>
Cc: floppym@gentoo.org, The development of GNU GRUB <grub-devel@gnu.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <dc27643b-8135-327d-11c4-69cfccc291f6@gmail.com>
Date: Thu, 22 Dec 2016 22:49:11 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.5.1
MIME-Version: 1.0
In-Reply-To: <386ABE6E-4EF5-4A07-8B8F-B463941DCE42@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::242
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
X-List-Received-Date: Thu, 22 Dec 2016 19:49:20 -0000

20.12.2016 23:13, Khem Raj пишет:
> 
>> On Dec 19, 2016, at 8:39 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>>
>> 19.12.2016 03:12, Khem Raj пишет:
>>>
>>>> On Dec 18, 2016, at 12:57 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>>>>
>>>> 18.12.2016 23:44, Khem Raj пишет:
>>>>>
>>>>>> On Dec 18, 2016, at 12:41 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>>>>>>
>>>>>> 18.12.2016 23:38, Khem Raj пишет:
>>>>>>>
>>>>>>> Thanks for your review. On further investigation the issue seems to be autoconf related
>>>>>>> with commit
>>>>>>> http://git.savannah.gnu.org/cgit/grub.git/commit/?id=7a5b301e3adb8e054288518a325135a1883c1c6c <http://git.savannah.gnu.org/cgit/grub.git/commit/?id=7a5b301e3adb8e054288518a325135a1883c1c6c>
>>>>>>>
>>>>>>> grub is using AC_HEADER_MAJOR to find this out, however the check is failing
>>>>>>
>>>>>> Please attach config.log.
>>>>>>
>>>>>>
>>>>
>>>> This should be fixed in autoconf commit
>>>> e17a30e987d7ee695fb4294a82d987ec3dc9b974 which will be in 2.70. I do not
>>>> know what plans there are to release it. Can you test if using current
>>>> autoconf GIT fixes this? You will need to rebuild configure using
>>>> updated autoconf.
>>>
>>> I backported that patch into 2.69 and this fixed the issue. This patch can be dropped since its not needed with 2.70+
>>> and with the above back port for older autoconf.
>>>
>>
>> We cannot really force everyone to use bleeding edge that is not even
>> released. Could you please test attached patch with plain autoconf 2.69
>> or below?
>> <glibc-2.25-header_major.patch>
> 
> This seemed to work in my environment.
> 

Committed. Thanks!

