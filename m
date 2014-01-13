Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W2hGC-0007sn-9m
	for mharc-grub-devel@gnu.org; Mon, 13 Jan 2014 08:08:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56462)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W2hG8-0007pG-SN
	for grub-devel@gnu.org; Mon, 13 Jan 2014 08:08:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W2hG7-0003Cp-LY
	for grub-devel@gnu.org; Mon, 13 Jan 2014 08:08:52 -0500
Received: from mail-wg0-x22e.google.com ([2a00:1450:400c:c00::22e]:39465)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W2hG7-0003CX-F9
	for grub-devel@gnu.org; Mon, 13 Jan 2014 08:08:51 -0500
Received: by mail-wg0-f46.google.com with SMTP id x12so4201891wgg.25
	for <grub-devel@gnu.org>; Mon, 13 Jan 2014 05:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=BREYW75niWdR0runBGcjRVkEaO9dyDLXhXH2TiKgmX4=;
	b=WsBLeMm2mbMQ4oVlYV+xLZBlQ1emKKx/FZqzaxn7yvtUCoNnL0TGjeKw7LBtJ6o320
	F9BU+zo53xpHKztVnVmK2WOt2Uzig8JC5l8wjGAPTMLlO2T04jakPBPo2PyVg9NOEzP7
	USgc7LNEP1opjsZaJaQFDQANNMe/OwI4ZHCihEm82tYeWZy4z37I8VkzCNGlPvUCSdiv
	LuXJtnOwYvUm1dGu9cnJt00wpQEK8NwYTGXr0ICXhtPn5qkyFnN9Y36cYy81WY7BSdIN
	CVYyW3s2Bvl/b54MsMpoPiHjpifIsPeLLysVHbwH9Uo8U0lv5XkPVn/IKz4H4mcpicU0
	qCgQ==
MIME-Version: 1.0
X-Received: by 10.194.236.9 with SMTP id uq9mr21688548wjc.31.1389618530042;
	Mon, 13 Jan 2014 05:08:50 -0800 (PST)
Received: by 10.216.237.133 with HTTP; Mon, 13 Jan 2014 05:08:49 -0800 (PST)
In-Reply-To: <CAOx4COU3yqu1W6SwvGL_ak5Di5iaUtiDyRXOdPpsrcSp0wiqSA@mail.gmail.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
	<4B3D9706-740B-49A2-8314-FF3893071A12@colorremedies.com>
	<20131016065045.51027e72@opensuse.site>
	<CD46B769-CB60-4513-A082-54325A140E1E@colorremedies.com>
	<526DB36A.7090201@gmail.com>
	<20131219201350.289470c7@opensuse.site>
	<52B3376A.7030301@gmail.com>
	<CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>
	<52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
	<52B90B83.3090104@gmail.com>
	<20140110222338.02c17964@opensuse.site>
	<CAOx4COV7H6aWy4ugad3jEr4fJ+7T95TjT+Unw609+DvtFPA_XQ@mail.gmail.com>
	<CAA91j0X=H7bkTBxcMhm20Dr72dZAzAcSF-fGYeN0oOf8omd10w@mail.gmail.com>
	<CAOx4COU3yqu1W6SwvGL_ak5Di5iaUtiDyRXOdPpsrcSp0wiqSA@mail.gmail.com>
Date: Mon, 13 Jan 2014 17:08:49 +0400
Message-ID: <CAA91j0V_mForfyPTVrBkfJ8SK29bd-qSD8jWX9Vv1wdn2wyUKQ@mail.gmail.com>
Subject: Re: booting btrfs
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22e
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
X-List-Received-Date: Mon, 13 Jan 2014 13:08:54 -0000

On Mon, Jan 13, 2014 at 1:12 PM, Michael Chang <mchang@suse.com> wrote:
>
> OK. To be more verbose, the question of mine is that I'm uncertain if
> we don't explicitly install to a partition using blocklists, the
> /fs/core.img would still automatically get blocklists of itself
> updated on it's own diskboot.S header or stay with default?
>

On i386-pc you boot core.img by using "multiboot". It bypasses
blocklists completely so it is irrelevant. On EFI you get standard EFI
binary that you can "chainload".

>>>>
>>>> BTW 30_os-prober will happily fetch boot entries from every existing
>>>> snapshot, presenting them all with identical names and "merging" all
>>>> boot entries from all snapshots because it generates the same menu id
>>>> (it includes only fs UUID, but no subvolume information).
>>>
>>> Are you suggesting to use os-prober, instead sourced by master config
>>> directly for inclusion of boot entries of snapshots ? Or I've
>>> misinterpreted it?
>>>
>>
>> Oh, sorry for confusion. I simply meant that current 30_os-prober is
>> buggy and needs fixing. I think I have an idea how.
>
> You meant fixing 30_os-prober or getting btrfs snapshot booting to
> work ?

I mean fixing 30_os-prober

