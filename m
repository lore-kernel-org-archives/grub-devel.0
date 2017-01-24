Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cW4YF-0006be-G0
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2017 12:06:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37578)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cW4YC-0006XK-Vk
	for grub-devel@gnu.org; Tue, 24 Jan 2017 12:06:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cW4Y9-0003AV-RL
	for grub-devel@gnu.org; Tue, 24 Jan 2017 12:06:32 -0500
Received: from mail-lf0-x243.google.com ([2a00:1450:4010:c07::243]:34074)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cW4Y9-00038b-Js
	for grub-devel@gnu.org; Tue, 24 Jan 2017 12:06:29 -0500
Received: by mail-lf0-x243.google.com with SMTP id q89so18225070lfi.1
	for <grub-devel@gnu.org>; Tue, 24 Jan 2017 09:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=pVn4E+XyHUycKEVO/tJmvstO//sQPkeeOwgYNVm6dpc=;
	b=FvyMTdUVjiZKAgNSzECQB5xkzWZj/xhb9VvURYxko9wkyUZ8nisATJmJqxw73mDmxH
	TTyDhBzToWS1yYjaa4KKjx1tqkkwIfhw5EMsF0SM/fd3tTHgdlv47815w9TjA2LhHG3E
	CFnCe6LC8SH3+vHDZpxZQCAVIAAkOKeGy1G+9lMzNlCiek8PTgKoMIdA3YvO6Tf6BoIf
	vkG/i0qILqbCru9hqi5MrYdpLSMAFBe4FnJV1RIeZPbMiAb3VY0bV8nUE1Y3MEQ6lJgj
	fL1dlyxssxgZm7630NL488yMTcgWlVuMBUR8MeXihvwGGilG76d/bQBsx0M2zOt2Actd
	g/1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=pVn4E+XyHUycKEVO/tJmvstO//sQPkeeOwgYNVm6dpc=;
	b=k/HLa1udF9dby6OYuY+ThWC7frLUOzzdtbAmg7PGyGQq9aET4SZZ4BjlqVPBtCE6e6
	MB/4DK7+Jt6oeMEDqp5a4hcc0KXeuqsDNTfiCgTi2fxRgMpHJ/sn7pps3yeZQYQxpsIw
	x9C/A4wYsHTTpNyqQDfO5nAxpdXdPY74+4wtNu1r/zSJnp2nY3JtpUzlpGJqCNYU5qxG
	oDDDUKbdZ5DBbxeL9/1Dl++PUFbqMr+aYy5+wDq88ipZzaLPa2wdYyVrguEX3Nq1zQkt
	v0+vXPjWhaVKsyul3YyJHi82Am1v0PYUfjVWiAJXic3Z2k8Rryb+PwjgUgTe27NlQ0mE
	cKsA==
X-Gm-Message-State: AIkVDXLt4sPJc8FVueP+OKZrZg44vlF/Ft7VNO1kwxl/q0pDzrJyS8vID3HZ7vLsGO2m0w==
X-Received: by 10.25.21.96 with SMTP id l93mr11390302lfi.136.1485277588264;
	Tue, 24 Jan 2017 09:06:28 -0800 (PST)
Received: from [192.168.1.3] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129]) by smtp.gmail.com with ESMTPSA id
	h76sm7484164lfg.39.2017.01.24.09.06.27
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 24 Jan 2017 09:06:27 -0800 (PST)
Subject: Re: [PATCH v2] osdep/linux: handle autofs entries in
	/proc/self/mountinfo
To: grub-devel@gnu.org
References: <1484758044-6258-1-git-send-email-arvidjaar@gmail.com>
	<1484843824-16723-1-git-send-email-arvidjaar@gmail.com>
Cc: felix.von.s@posteo.de
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <048fc574-5c37-c9b2-188c-2e54d95a5a77@gmail.com>
Date: Tue, 24 Jan 2017 20:06:27 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.5.1
MIME-Version: 1.0
In-Reply-To: <1484843824-16723-1-git-send-email-arvidjaar@gmail.com>
Content-Type: text/plain; charset=windows-1251
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::243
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
X-List-Received-Date: Tue, 24 Jan 2017 17:06:34 -0000

19.01.2017 19:37, Andrei Borzenkov пишет:
> These entries have placeholder for device name and so are useless for our
> purpose. grub failed with something like
> 
> grub-install: error: failed to get canonical path of `systemd-1'.
> 
> When we see autofs entry, record it (to keep parent-child relationship) but
> continue to look for real mount. If it is found, we process it as usual. If
> only autofs entry exists, attempt to trigger mount by opening mount point
> and retry. Mount point itself is then kept open to avoid timeout.
> 
> Recent systemd is by default using automount for /boot/efi so this should
> become more popular problem on EFI systems.
> 
> Closes: 49942
> 
> ---
> 
> v2:
>   - remove bogus autofs check in main mountinfo read loop, it was result of
>     misunderstanding
> 
>   - consolidate cleanup code to avoid memory leak on retry.
> 
> If there are no objections in next days, I'll commit it. It was confirmed to
> fix the problem.
> 


Committed.

