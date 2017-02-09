Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cbtjK-0003JU-8d
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2017 13:46:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36711)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cbtjH-0003Hz-Rr
	for grub-devel@gnu.org; Thu, 09 Feb 2017 13:46:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cbtjC-0003Ix-Us
	for grub-devel@gnu.org; Thu, 09 Feb 2017 13:46:03 -0500
Received: from mail-lf0-x22a.google.com ([2a00:1450:4010:c07::22a]:36242)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cbtjC-0003Ii-Nx
	for grub-devel@gnu.org; Thu, 09 Feb 2017 13:45:58 -0500
Received: by mail-lf0-x22a.google.com with SMTP id z134so7792191lff.3
	for <grub-devel@gnu.org>; Thu, 09 Feb 2017 10:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=vebskWxzHbTh25DXy6yAog14J0KiUOkpDyCFTeBpZvo=;
	b=h8l61CwhXQfNWzRhY9BRzy8PR6CfJ0hXUoHo/heFlGgZKPfQJjv7nK3FAgzDNNH1x7
	quoP0kpHPd1K8KJcC/fBUigDqLXXx25Pg7S5gDK4/wPyUHjodfrQF0ITXTrzsq2/K5me
	O/x9Q/IjYELNSKxVZ/2f+ExZ4fakendAcpmsyGPtjyWpa5rmLl5yyDZE//HTE9CpQwKK
	2LpComqfkInshMzgTOEXX/H73eOGkTZPS4HQq312TOkwZKzf3iX5Qb3BUux6eQIB+oCg
	kX6CTlF4OnThNXkq90HYBf3Sx8NMHXM88jHIqYWDB8N8i8feMkldO4TCH71ztrTGLn+s
	ElDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=vebskWxzHbTh25DXy6yAog14J0KiUOkpDyCFTeBpZvo=;
	b=Hf9Nr2vMasMdTwE7dmZYmHKe8DSyBVJpLG5YNIT7L58ft1qHGwsbAfLIssr/xm9lWZ
	eg6wNWXxWClBhFxybArq5B5Wbf8DjK5T3xKjlDoGkVIqIJKtSWsyXGGX1LmKpNFfD8oS
	Eftc1xkV8EN6SoNQ4h2vhGP/g2qCCw7ezBfyAWjFIr7qgfPAl2bMxGIkTbjE6cqTIxCY
	jYSo9JaDKPPpr6G4L9g+2EenDsi52Ksxr+DHLo26aLVV4JBK7JNaecTF1QmewDwImR6F
	oXe8oXRhJccEINVbrZXTVEsFM8ZVj9Bn2gL7gQ735i+Y+hvQyCfAeZdCgs0G2GW9M33u
	xCdw==
X-Gm-Message-State: AMke39nGZ3100FHMfhGnuDqYXxR4HLpHIqo9HhggcDXsSRVFHMMBfyBM61E3xRQONDTwZw==
X-Received: by 10.46.21.18 with SMTP id s18mr1805717ljd.73.1486665957128;
	Thu, 09 Feb 2017 10:45:57 -0800 (PST)
Received: from [192.168.1.6] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129]) by smtp.gmail.com with ESMTPSA id
	b145sm3720290lfg.46.2017.02.09.10.45.56 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 09 Feb 2017 10:45:56 -0800 (PST)
Subject: Re: explicit refresh?
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <019f0697-f47d-4d7c-70cb-f050c9edf7c4@redhat.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <22e0899e-9aff-ea93-71a6-764c3ca6b1f6@gmail.com>
Date: Thu, 9 Feb 2017 21:45:55 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <019f0697-f47d-4d7c-70cb-f050c9edf7c4@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22a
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
X-List-Received-Date: Thu, 09 Feb 2017 18:46:05 -0000

08.02.2017 11:29, Laszlo Ersek пишет:
> Hi,
> 
> this is a dumb question and it's not appropriate for a development
> mailing list, but I couldn't find "grub-user" or "grub-users", so I'll
> ask here anyway...
> 

there is help-grub@gnu.org

> My laptop is connected to my workstation via USB-serial (USB for the
> laptop, serial for the workstation). Sometimes, by the time the laptop
> comes up and starts "screen", for viewing the serial output from the
> workstation, the workstation is already displaying the grub menu.
> Occasionally in this case, I can't see anything at all, there's no grub
> countdown, the cursor up/down keys do nothing (they certainly don't
> refresh the screen), but if I blindly press Enter, then the selected
> kernel entry is booted okay (and that kernel does produce serial output,
> and takes the LUKS password from serial fine as well).
> 
> So, Q1: what could cause the loss of serial output from grub when I
> connect to it "too late"?
> 
> Q2: when that happens, can I press something like C-r to force a full
> serial / screen refresh?
> 

There are no hot keys for "refresh everything". May be adding it would
be not so bad idea.

> I know that USB-serial adaptors are generally wacky, but this is a
> Prolific PL2303 adaptor which is (to my knowlede) usually considered
> reliable. Plus, my laptop has no physical RS/232 port (shame on you, all
> laptop vendors of today!), so this is the best I can do.
> 
> Thanks,
> Laszlo
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


