Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aiSL8-0005Ak-Ap
	for mharc-grub-devel@gnu.org; Tue, 22 Mar 2016 15:51:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42465)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aiSL6-0005AF-9S
	for grub-devel@gnu.org; Tue, 22 Mar 2016 15:51:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aiSL1-0007Mz-8L
	for grub-devel@gnu.org; Tue, 22 Mar 2016 15:51:40 -0400
Received: from mail-lf0-x22b.google.com ([2a00:1450:4010:c07::22b]:35788)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aiSL0-0007Mv-WC
	for grub-devel@gnu.org; Tue, 22 Mar 2016 15:51:35 -0400
Received: by mail-lf0-x22b.google.com with SMTP id d192so4427686lfg.2
	for <grub-devel@gnu.org>; Tue, 22 Mar 2016 12:51:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=fFlI1HogcDy4vFqoBF3PIznY+yDEqNeYpHeoGYZX6lk=;
	b=dsWYFDHrJgIhSi5HfkkvKjv1e0LpGH18f5Q9CGwnGxp78eimZQPPdym/kWDAR9sJ9n
	FMaQ/GBWAIUr4IRJexfCbC4wYb297Mu67YHZI+gRztxnIgCbespJaw2xqpvucoT/1hKG
	XZRIuXv9wa0YA6uJvUZa3yp3zzwuLF1BxS3Nj3yrL+Y9uBQzs2CA5kNdrc9mf9ZZ+qBp
	CV534OTINA+1Rg+m2/pozH+EEJu3fkQ/5UTd6gSFCDA82fRwR+LvXFoybQNuFKBOxmyF
	8MD9+eW843zzLnBsp/DJd1e5Ewo0g2SymOow4ol6TpWIF7IQSvQKo9oPJ/P40GGNhAwn
	hpRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=fFlI1HogcDy4vFqoBF3PIznY+yDEqNeYpHeoGYZX6lk=;
	b=Hv+A/4tXKVGcU/WeGPVwqsV9UsAFHfkxLeaV+NFfpDD6JeTLRRRwJgmySPmaGe0b0l
	JDbJXvNEYDh1uJFfYOSJ3J35g8Dra3957XnOYyB27vtcXAzfKQpnIHiuikJH86jffrvb
	3aV72sBnefaFKkGqWfbGMJvBv67yuEBgjitN6zDN5HV7zQXbVQ7tI0/NJXLnqNYdUcNd
	OPcK1KinXPQrsJanpqwgWE1WypwcuwK27Dh1YpuIKvcxVvn9GAbjvC09g9toPSRsU08y
	lUiBhKFPiveARCeIAAbM8Q1t7nym8Wq/PeyLkMWgwzmmFB7tdt/cUoLS1u9k/AHD54Nz
	HoTw==
X-Gm-Message-State: AD7BkJIiBXS+9tdstZyICCuOT7fDjvwYZ+tHY1VDOYsZLG5nhS2/r6xg1kt6Xjz9kncrDg==
X-Received: by 10.25.208.196 with SMTP id h187mr14664310lfg.34.1458676294059; 
	Tue, 22 Mar 2016 12:51:34 -0700 (PDT)
Received: from [192.168.1.42] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159])
	by smtp.gmail.com with ESMTPSA id 95sm5431005lfu.15.2016.03.22.12.51.32
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 22 Mar 2016 12:51:32 -0700 (PDT)
Subject: Re: Bugs and tasks for 2.02[~rc1]
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	The development of GRUB 2 <grub-devel@gnu.org>,
	Colin Watson <cjwatson@debian.org>, Peter Jones <pjones@redhat.com>
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<CAEaD8JPfxD4ToeYjkapUK-CkyFrQ-3XL8yK3aEoBC2QbeXvLtQ@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Enigmail-Draft-Status: N1110
Message-ID: <56F1A243.2010800@gmail.com>
Date: Tue, 22 Mar 2016 22:51:31 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.6.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JPfxD4ToeYjkapUK-CkyFrQ-3XL8yK3aEoBC2QbeXvLtQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22b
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
X-List-Received-Date: Tue, 22 Mar 2016 19:51:41 -0000

22.03.2016 21:48, Vladimir 'phcoder' Serbinenko пишет:
> Sorry, for delay. We have a busy period at work but it should end soon.
> I've put up the list of tasks for 2.02 in a doc:
> https://docs.google.com/document/d/1O6wveo1_WsAyEHMD041xMYvhDTDp3jQYzmqkgBx57HM/edit?usp=sharing
> .
> If some of them turn out too much work or too tricky, they can still be
> removed. If your task is not in the list, you have asked for 2.02 and I
> haven't specifically replied to you that it's not ok for 2.02, then I've
> forgotten it. In this case please email me privately.
> 

> Coverity fixes
> Bug reports marked with targhet release 2.02
> [not a blocker] Hardware-specific bugs
> multiboot2+EFI
> EFI linux protocol
> multiboot2 relocatable
> Huge PV domains
> [openbsd] 2.02-beta3: build fails - getroot.c:(.text+0x2b): undefined reference to `getrawpartition'

Two build fixes are committed. autogen.sh is nice to have but not urgent
for 2.02

> 2.02-beta3 remove attempt to free stack space and initialize variable before possible use

iso9660 part committed. zfs not sure, it is triggered by non-standard
build options; it needs some discussion how to solve it generically -
there are many places where static analyzer is confused by checking for
grub_errno.

> [PATCH 2/2] arm efi: Use fdt from firmware when available
> [PATCH 1/3] push/pop errno in initrd read file path
> [PATCH 3/3] pxenet: process transmit interrupts when out of resources
> Fedora patches [was Re: Bugs and tasks for 2.02[~rc1]]
> verifier framework

That's too late for 2.02, really.

> [PATCH] efidisk: prevent errors from diskfilter scan of removable drives

Is applied.

> linux16/linux/linuxefi mess

Support for EFI handover will make linuxefi redundant. But I'm not sure
how you suggest eliminating linux16 vs. linux.

> [2.02][PATCH] bootp: export server IP as environment variable

Should I commit it?


What about

- disk IO buffer alignment for small read (I personally prefer the first
version of Leif's patch that exposes alignment in core, it also allows
us to print it in ls output)

- F2FS support

- SMBIOS patches

- getroot: Correctly handle missing btrfs device identifiers.​

- arm64,xen: add xen_boot support into grup-mkconfig

- [RFC] Add exitcode support​ (or, better, suggestion in this thread to
change default exit code on EFI)

- something also needs to be done about
[PATCH] broken ESC navigation if authentication is used​

