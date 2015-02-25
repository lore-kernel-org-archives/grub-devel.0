Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQe9n-00064o-6e
	for mharc-grub-devel@gnu.org; Wed, 25 Feb 2015 10:45:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44080)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YQe9k-00061W-Pn
	for grub-devel@gnu.org; Wed, 25 Feb 2015 10:45:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YQe9g-0000yC-L6
	for grub-devel@gnu.org; Wed, 25 Feb 2015 10:45:48 -0500
Received: from mail-wi0-f172.google.com ([209.85.212.172]:33426)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YQe9g-0000y3-8f
	for grub-devel@gnu.org; Wed, 25 Feb 2015 10:45:44 -0500
Received: by mail-wi0-f172.google.com with SMTP id l15so34289239wiw.5
	for <grub-devel@gnu.org>; Wed, 25 Feb 2015 07:45:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=6/E8bv4CI4OnVKlVxNgGPggVe2qI822iE+2KCmr+8gA=;
	b=IR1E3fYwnvA45CSJBNCmKj5wWd+on6qSRhRbUS1iV7jG7CzQOI1v3uOBVu6BuZxd++
	ub023VNaqrW5GpyBDOlLfVKwzGnkangL/EkVwWJTRUShsJ1LOUZwwldhnw9fpCc2bLaW
	QKYS0QBEDajuNOGN2/BgKXnBRlVWX914Iq5y2Kgppoez4SHNIT2enXHrLoCh6E1nJwpn
	BfYfLXFLdhKFNCC7WgiHI/Vx06Wju+kLSot3GGRtrhkVqiN+cpK7mbG7MyaE/dIW3d/z
	GPcYeJBpD98czCn1LusLf+88/8F6+aO46T40Zdo7mzHKGfmn0zYMBpjwcbfi79jbTl+v
	O/1w==
X-Gm-Message-State: ALoCoQlti6e2i6P0ku9WADyCRHlbrKKmGqT2i6kKRDXzFDo1t2K6Xr985kgFORbSrDBwHeS296ge
X-Received: by 10.194.179.194 with SMTP id di2mr7537784wjc.4.1424879143333;
	Wed, 25 Feb 2015 07:45:43 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by mx.google.com with ESMTPSA id
	kj8sm65356051wjc.29.2015.02.25.07.45.42 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Wed, 25 Feb 2015 07:45:42 -0800 (PST)
Date: Wed, 25 Feb 2015 15:45:40 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Image scaling performance
Message-ID: <20150225154540.GR4278@bivouac.eciton.net>
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
	<CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.172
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
X-List-Received-Date: Wed, 25 Feb 2015 15:45:50 -0000

On Tue, Feb 24, 2015 at 11:00:41AM +0100, Michael Zimmermann wrote:
> the function seems to use __aeabi_uidiv. I'm not sure if this is a sw
> or hw implementation.
> Full code:
> ASM: http://pastebin.com/FnPRZt1H
> pseudo-C: http://pastebin.com/dH3YBk46

> >> Some technical info:
> >> ARMv7
> >> Linaro GCC 4.9

I don't see any calls to any of the __aeabi helpers generated for this
file with current head. Which specific Linaro toolchain are you using?
(mine is"Linaro GCC 4.9-2014.09").

Also, scale_nn gets inlined into grub_video_bitmap_scale for me.

(Just trying to understand what is causing the difference.)

/
    Leif

