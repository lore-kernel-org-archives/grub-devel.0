Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cBjDe-0002C0-DZ
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2016 09:17:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44946)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cBjDc-0002Az-DQ
	for grub-devel@gnu.org; Tue, 29 Nov 2016 09:17:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cBjDV-0007aB-PZ
	for grub-devel@gnu.org; Tue, 29 Nov 2016 09:17:11 -0500
Received: from mail-qk0-x22f.google.com ([2607:f8b0:400d:c09::22f]:35368)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cBjDV-0007Zb-JB
	for grub-devel@gnu.org; Tue, 29 Nov 2016 09:17:05 -0500
Received: by mail-qk0-x22f.google.com with SMTP id n204so175428946qke.2
	for <grub-devel@gnu.org>; Tue, 29 Nov 2016 06:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=BsNDRmVSSRMmuGbq9Trfl5I6qyK24b60VvgpQWTg1iU=;
	b=W6Yc2UGEsI6PKNYdKxV+68PEUITYRcxSIpW0ACBIxP0jks2mJN66fg5PtzfeXa0A2X
	Bxp1nVQf5A9GMV1JHpnCaMkDBhyLqw3VdyGItVopXsGMihd2qrTZiQSA1XVXwjBYjjqG
	kcBQh26xC6NeYaUtcn+dJAqZKWTlZjwFgvgOVd4dtZjQl6Ixy23DPD7zrui65uW8fqYI
	AYbB1LUhkFVtCLUhzsWz5XsXqM45k8NeIsSL/mkMwM16ZKwHrX1WxaTwXjJIo/4vSe6w
	os1NIaPE91ycVYBsMK8XiRfbb8sEWnIKDwiGJ/pQbEsZoipR3h8ebN0CA319fvGq1T6s
	8CWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=BsNDRmVSSRMmuGbq9Trfl5I6qyK24b60VvgpQWTg1iU=;
	b=QScdvT4Uvpnt1WftlpiJ8dEn+aNU0pTui1hEyvrZslP5dKhCjuXENPGIRMbik9UK6p
	doKkWKHATraEKOy4tc7rE82YgBTtm89HAxAs2zQY8Vuqo2n82LZFU0lZq6LHZaPMGqps
	9Rbg4wu6gFqFzrW+BI3E4aFkjbxbEgZ/0ThA3FtTzuXJkwBZcH6kxguSUpcu3mKF2NcQ
	8e4huQuq+2lIjwqo+7uDoONHHW/sBu9Y7tYn50Ez700vn923FE9S8/7PvguvHNIp2bCd
	0XoXRwcjrueIzVX3GH7kNFmvBrnAs++NfCSEUyCO9ONcFmz5tRbI9Sh75Rk3V2DpkIuJ
	5Njw==
X-Gm-Message-State: AKaTC03+4aRwQgvGyx1xOh7ToHF+gHCfruwpIVXoQ2UoWWjJIK2Qq4ea/12Ym2qJ+5hnNHHqC1A7205ktnZJBw==
X-Received: by 10.55.105.129 with SMTP id e123mr25869481qkc.173.1480429023905; 
	Tue, 29 Nov 2016 06:17:03 -0800 (PST)
MIME-Version: 1.0
Received: by 10.237.55.67 with HTTP; Tue, 29 Nov 2016 06:17:03 -0800 (PST)
In-Reply-To: <583D880B.6070905@oracle.com>
References: <583D880B.6070905@oracle.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Tue, 29 Nov 2016 17:17:03 +0300
Message-ID: <CAA91j0UKTdEUR2RYPN77e5DKkteP7gH425eGF8R65Fm84xH+Vw@mail.gmail.com>
Subject: Re: How to enable MM debugging?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::22f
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
X-List-Received-Date: Tue, 29 Nov 2016 14:17:13 -0000

On Tue, Nov 29, 2016 at 4:52 PM, Stanislav Kholmanskikh
<stanislav.kholmanskikh@oracle.com> wrote:
> Hi!
>
> Does anybody use MM debugging? If so, what is the recommended/working
> way of enabling it?
>
> These steps do not work:
>
> 1. Run ./configure with '--enable-mm-debug'. It reports:
>
> With memory debugging: Yes
>
> 2. Then build and install the binaries, and install the boot loader
>
> 3. Then set 'grub_mm_debug=1' in the grub's prompt.
>

This environment variable is not used.

> grub> set grub_mm_debug=1
> grub> insmod ofnet
> grub>
>
> During initialization, ofnet calls grub_malloc(), so I expect some debug
> messages to be printed on 'insmod ofnet'.
>
> Am I missing something, or is it a bug?
>

Either patch grub to assign grub_mm_debug=1 in grub-core/kern/mm.c or
create simple command to do it at run-time. The latter may be
considered for inclusion, although honestly I am not sure how
particular useful mm debugging is.

