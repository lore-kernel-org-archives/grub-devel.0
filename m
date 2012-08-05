Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sy2Bd-0001Ll-ND
	for mharc-grub-devel@gnu.org; Sun, 05 Aug 2012 10:52:09 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45873)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Sy2Ba-0001LQ-LN
	for grub-devel@gnu.org; Sun, 05 Aug 2012 10:52:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Sy2BZ-0005Vn-Ae
	for grub-devel@gnu.org; Sun, 05 Aug 2012 10:52:06 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:48634)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Sy2BZ-0005VX-3k
	for grub-devel@gnu.org; Sun, 05 Aug 2012 10:52:05 -0400
Received: by weys10 with SMTP id s10so1639783wey.0
	for <grub-devel@gnu.org>; Sun, 05 Aug 2012 07:52:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=uNT/byYFHUOw8l3+PJCG7Bu6d2ER2k6dwFEEr4DLsYA=;
	b=HxvxZqDnj3oqYPbpa5JzkLGBdksaPQwwJO6jVYebql1xxVZNlDyUpolb8dWQZusEsm
	BjHsUmEnUDjJo18gh6/sG8hIIIfyOA7NCW57dT4EYHsykTSiQQhrQ309RLv2I0BC1/Io
	d1vcbCVGM0CamsAL7DYhC/RsU1jcm12Zlx3P7YCjVLEN/23twDQIO5MiVPsHLTJF6P9Y
	mjPahqtRhDZk+FjZdwlHlbE+BY2fhquEH4N30XWvgTbWXHjuiNpTq1P4viiMQXuDV07R
	Qg82k8WOaLalcOyxY2yWaGksUw5e4EjnXB0ZhsP/fUoj4/3duQhLWUmj953nqrL9OvWN
	kMJA==
Received: by 10.180.76.135 with SMTP id k7mr11251252wiw.7.1344178324303;
	Sun, 05 Aug 2012 07:52:04 -0700 (PDT)
Received: from [192.168.1.37] (c2433-1-88-160-112-182.fbx.proxad.net.
	[88.160.112.182])
	by mx.google.com with ESMTPS id cl8sm10049146wib.10.2012.08.05.07.52.03
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 05 Aug 2012 07:52:03 -0700 (PDT)
Message-ID: <501E8893.8070408@gmail.com>
Date: Sun, 05 Aug 2012 16:52:03 +0200
From: =?UTF-8?B?R3LDqWdvaXJlIFN1dHJl?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.5) Gecko/20120624 Icedove/10.0.5
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Strengthen the test for working -nostdinc -isystem
References: <5018684B.30803@gmail.com> <501E44D1.2010301@gmail.com>
In-Reply-To: <501E44D1.2010301@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Sun, 05 Aug 2012 14:52:08 -0000

On 08/05/2012 12:02 PM, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 01.08.2012 01:20, Grégoire Sutre wrote:
>
>> This prevents configure from believing that -nostdinc -isystem
>> works in some cases where it doesn't (NetBSD with non-native
>> gcc 4.4).
>>
>> The patch simply adds the requirement that #include<stddef.h>
>> works with -nostdinc -isystem.
>>
>
> Go ahead.

Done.  Thanks,

Grégoire


