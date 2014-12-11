Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xz62F-0005Rv-U5
	for mharc-grub-devel@gnu.org; Thu, 11 Dec 2014 10:52:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55381)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Xz627-0005Eu-E0
	for grub-devel@gnu.org; Thu, 11 Dec 2014 10:52:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Xz621-0005tz-9z
	for grub-devel@gnu.org; Thu, 11 Dec 2014 10:52:03 -0500
Received: from mail-ie0-f171.google.com ([209.85.223.171]:59214)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Xz621-0005tn-6T
	for grub-devel@gnu.org; Thu, 11 Dec 2014 10:51:57 -0500
Received: by mail-ie0-f171.google.com with SMTP id rl12so5000098iec.2
	for <grub-devel@gnu.org>; Thu, 11 Dec 2014 07:51:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=MvI/Gvw96pQF3FCoruadxTqx8m1XWPJ71jjVEvZhWEw=;
	b=RekW7cVYHkc56ucpkU6d+P1S14d1W0eCOoE8DDWi4F2C7RqlWFsw69GEyEzYm3weX3
	2LmA0j0RzsgXeYgHq572nArQMu8vmqambqVYQAu7qgidEYBjyvnkt/iSJDZkeOhSb8ZR
	SSRO93ZydwIH/lIScBpPLahWOAyn9h5Ho/FVTh4JFfb4ERFzNH/2ysVBq8AGQCm8iiN7
	br76tVgy5GufROAlF+HUfAJivtfPreH4HnlPzWsaeRbUfWs/98X4vBleMPgp3zQQ6Ab5
	Qktp6eueT/YaKucG/185rYsohRAhh304U1jxeWsM0gRHdtaRm2w9A8FrOFwTWHpFWtsJ
	RM4w==
X-Gm-Message-State: ALoCoQnRqGKDG/QPglfuZlAK6TYMZRM7922BOY4bkIaI2gRj5iYkbdbz3eeie3SjQsBESJD4IrBy
MIME-Version: 1.0
X-Received: by 10.107.9.96 with SMTP id j93mr10154209ioi.83.1418313116068;
	Thu, 11 Dec 2014 07:51:56 -0800 (PST)
Received: by 10.64.101.72 with HTTP; Thu, 11 Dec 2014 07:51:56 -0800 (PST)
In-Reply-To: <548488D7.7080008@gmail.com>
References: <E1XrvPQ-0003ij-5U@humel>
	<20141125114357.GD2361@bivouac.eciton.net>
	<20141127172521.2d8992bd@opensuse.site>
	<548488D7.7080008@gmail.com>
Date: Thu, 11 Dec 2014 15:51:56 +0000
Message-ID: <CAF7UmSyV8Z=nqYW6YHEm0+QJa+1jOFMLsd5nrfq03WkOZcABFg@mail.gmail.com>
Subject: Re: [PATCH] grub-core/kern/arm/misc.S: fix unaligned grub_uint64_t
	local variable
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.171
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
X-List-Received-Date: Thu, 11 Dec 2014 15:52:10 -0000

On 7 December 2014 at 17:05, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Please commit and push.

Apologies, I've been on holiday and then knocked down with a bad cold,
but I notice Andrei has now committed this - thanks!

/
    Leif

