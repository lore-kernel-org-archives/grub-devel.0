Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQekl-0007gR-D7
	for mharc-grub-devel@gnu.org; Wed, 25 Feb 2015 11:24:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54025)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YQekj-0007fq-9R
	for grub-devel@gnu.org; Wed, 25 Feb 2015 11:24:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YQekg-00068t-IK
	for grub-devel@gnu.org; Wed, 25 Feb 2015 11:24:01 -0500
Received: from mail-wi0-f177.google.com ([209.85.212.177]:38446)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YQekg-00068f-CO
	for grub-devel@gnu.org; Wed, 25 Feb 2015 11:23:58 -0500
Received: by mail-wi0-f177.google.com with SMTP id bs8so6287601wib.4
	for <grub-devel@gnu.org>; Wed, 25 Feb 2015 08:23:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=oWZqzLHXQhzGpzScr6xFwRj/l4EqdWwF8XbGw+g6yeA=;
	b=Mx18JrAY3/sgDtZ4zSoNsNM4xLFXAx9fbOuGMQLD5Osk4Fq+SuiTjLz9Bezt1ApUhE
	WicQ229r2JS7SnMpOuLPLavAz7+A99w3fmyZZklEXB6osSc3g/1Zo+rjicLp/zyLg0jE
	m1W7Dtjvv+BTpzday0bBSIqR/te1d9MufefnKHeXcVM7Hq5rKCE6wUIWBcvPG9IjwwCU
	ghfD+xF3tcBo67OniGiryX4bHiNWRqeY79hIr8ecbJe1ooRILoz3dB+evaFhXLfwCbRa
	63qVKPpzQJH6Y1Qol6GhWSJzcBxHwoWoS8+AhMKqntfocxuyQYBqjjnqXSLUeab6B6dr
	R22g==
X-Gm-Message-State: ALoCoQk87S3BOTDW830m817vMgCVPjOybzh0NURFuyD3t9hCNGGnSPdnqNPrHs9e3DmHnX0z/vxq
X-Received: by 10.180.76.4 with SMTP id g4mr41689709wiw.43.1424881437506;
	Wed, 25 Feb 2015 08:23:57 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by mx.google.com with ESMTPSA id cb9sm9193323wib.10.2015.02.25.08.23.55
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Wed, 25 Feb 2015 08:23:56 -0800 (PST)
Date: Wed, 25 Feb 2015 16:23:53 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Image scaling performance
Message-ID: <20150225162352.GT4278@bivouac.eciton.net>
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
	<CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
	<20150225154540.GR4278@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20150225154540.GR4278@bivouac.eciton.net>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.177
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
X-List-Received-Date: Wed, 25 Feb 2015 16:24:02 -0000

On Wed, Feb 25, 2015 at 03:45:40PM +0000, Leif Lindholm wrote:
> > >> Some technical info:
> > >> ARMv7
> > >> Linaro GCC 4.9
> 
> I don't see any calls to any of the __aeabi helpers generated for this
> file with current head. Which specific Linaro toolchain are you using?
> (mine is"Linaro GCC 4.9-2014.09").

Scratch that, I do see them. Just failing to drive the tools properly.

/
    Leif

