Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aePWR-0005q1-Cr
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 11:02:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42784)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1aePWP-0005lM-5S
	for grub-devel@gnu.org; Fri, 11 Mar 2016 11:02:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1aePWJ-00023L-BR
	for grub-devel@gnu.org; Fri, 11 Mar 2016 11:02:37 -0500
Received: from mail-wm0-x22a.google.com ([2a00:1450:400c:c09::22a]:33499)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1aePWJ-00023E-5n
	for grub-devel@gnu.org; Fri, 11 Mar 2016 11:02:31 -0500
Received: by mail-wm0-x22a.google.com with SMTP id l68so23865312wml.0
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 08:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-transfer-encoding;
	bh=JyoZ7QUTxFTQmSR4R0muqRNR+zY4eFQz1EehP4wk0cI=;
	b=fAPvkNASdgGQd/spSW7FhOQkBKmvTMI+I9OlwFPcNkX6TTsTkfCcKUw6xZ/xZYDh4u
	TdjCK4ypakvWgmvD+9m8cpxr3ub13j66aYnid8EV+NPUQN4Gp80QA6sqkEyvbMU1NbMv
	X1i2WnqkKH7TxRrh3I+n3PCIZSxYw/lbguBfLdxCkIke5/j63zJhDIi0e9frGjzgssUi
	icM4+ia05wpjC1wU86qRMKLe125kexgFOOdNpY9rvNmw9/f+Kja2NfnjFldoRIyzhaCu
	O3i1UCh3SVcIuZ89y6eMLgv56VbhDGn+VxXN/rTwDX6wxy8ZXhQZQ7gxnZ4qutIL4uTA
	wEMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:content-transfer-encoding;
	bh=JyoZ7QUTxFTQmSR4R0muqRNR+zY4eFQz1EehP4wk0cI=;
	b=HVWcxfOaDHcCktyIO1zZws+suwErKqLlEJfeLCCeVdn9anSfiOUDAz5mgefMgNS0t/
	tgaB1I825QOv1sM5zp5qNR8woX77qgn3trhStm2+Zw+pVckbmG0Ln1qIaMVPRlmvwATB
	/06Mn41OlrYGLgbNNCLfSw3h/McnYAwqcJ6Hwq90BMRLh+Nx52LQsXm5Lh8O+5YHKR9O
	c9FkI+qJj1EaPXnINTQnnJV+tdmY6l6FzMZtSFLAQZcNEqYHbppyrCo0N/o8BX7JuHk7
	LU8XNjs4iaLGJ+0kya9GeU0zoNxJR6lwsEQvpgY5s/zCONf1KWFPJQ8wFBMUi4bg7SHB
	jC2g==
X-Gm-Message-State: AD7BkJLVntwDn36FQd75J3mLlj6Xb2LrNlzsGu4dCPfEjRbl0GjzJQeGQtmhYKXpkHJReg==
X-Received: by 10.28.18.194 with SMTP id 185mr3930497wms.14.1457712150197;
	Fri, 11 Mar 2016 08:02:30 -0800 (PST)
Received: from [192.168.1.119] ([90.74.0.155])
	by smtp.gmail.com with ESMTPSA id
	vw2sm9043434wjc.43.2016.03.11.08.02.29 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 11 Mar 2016 08:02:29 -0800 (PST)
Message-ID: <56E2EC14.7040608@gmail.com>
Date: Fri, 11 Mar 2016 17:02:28 +0100
From: adrian15 <adrian15sgd@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.8.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: 2.02~beta3 release
References: <56D30278.1090204@gmail.com>
In-Reply-To: <56D30278.1090204@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22a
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
X-List-Received-Date: Fri, 11 Mar 2016 16:02:38 -0000

Super Grub2 Disk 2.02s4 which it's based on:

2.02~beta3

is available. More information at:

http://www.supergrubdisk.org/2016/03/11/super-grub2-disk-2-02s4-released/

.

Well, I usually don't make those announcements here but I wanted to let 
you know that I have told my users:

"
If Super Grub2 Disk 2.02s3 let you boot into your OS but Super Grub2 
Disk 2.02s4 does not let you boot into your OS please report it so that 
we can report it back to the grub team which tries to release a Grub 
2.02 stable release.
"

So, yes, hopefully someone will give us some feedback on regressions and 
we can pass it to you so that you can make a better rc1.

Thank you for hard work on Grub.

adrian15

El 28/02/16 a las 15:21, Vladimir 'φ-coder/phcoder' Serbinenko escribió:
> Hello, all. I've just released 2.02~beta3. The goal of this release is
> to chase bugs so that we can move to 2.02 release. So from now on if you
> think that your patch should be included in 2.02 rather than in 2.03,
> please add [2.02] to the beginning of your email subject
>
> The tarball is available at
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
> and signature at
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig
>
> Signed with following fingerprint:
>   E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209
>
> It's also available as a signed tag grub-2.02-beta3 in official git
> repository.
>
> If you don't have xz support alternatively you may consider files
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
> and signature at
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

-- 
Support free software. Donate to Super Grub Disk. Apoya el software 
libre. Dona a Super Grub Disk. http://www.supergrubdisk.org/donate/

