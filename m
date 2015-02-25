Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQehF-0005hC-Ar
	for mharc-grub-devel@gnu.org; Wed, 25 Feb 2015 11:20:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52625)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YQehD-0005gI-AO
	for grub-devel@gnu.org; Wed, 25 Feb 2015 11:20:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YQehA-0004n8-A2
	for grub-devel@gnu.org; Wed, 25 Feb 2015 11:20:23 -0500
Received: from mail-wi0-f172.google.com ([209.85.212.172]:59501)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YQehA-0004mW-4g
	for grub-devel@gnu.org; Wed, 25 Feb 2015 11:20:20 -0500
Received: by mail-wi0-f172.google.com with SMTP id l15so34556830wiw.5
	for <grub-devel@gnu.org>; Wed, 25 Feb 2015 08:20:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=JCprcdl/CsYxiG/RS69flukcQ8bh//EWLW377gATdhE=;
	b=FcehgpLircEThWmjRkv2Tv014ltpyNq2oq0JU+dOvC5diMHVNU6CAN6/OvWrBNu9RU
	wofNeuJQTueSa/Rqpu0p9ID0slhpkU7QPG8vguTqaIgfhwL5eIgwDsPnAo6KtPDKrxN9
	MAQGwsb0FrfxxA+tLbTXU/wYRzWDjbuJuvQo9F/QHIrqi0EcG48Wooz59JwPiCjm4AMJ
	IPcqvGo70wB55csY73XJ3wGkHNpV1vJMf0Gg7jKNiSAboBspMaWl3lF1aeoJxewPM2lR
	gR4MMmwygNN1VKDvSUgCcIPKDH/mo+LhqCXYHSmdeI15BPNxY7TP1m76VccwrYoxOMhe
	LB1A==
X-Gm-Message-State: ALoCoQkQhi2B/FBr8IQMpXPSs175zpV9yS+bD9XfpsS3UshWhnH+zEBVVrVC0VYqNppK1Dv1gxcm
X-Received: by 10.194.216.138 with SMTP id oq10mr7585186wjc.133.1424881219553; 
	Wed, 25 Feb 2015 08:20:19 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by mx.google.com with ESMTPSA id a1sm65494959wjs.40.2015.02.25.08.20.18
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Wed, 25 Feb 2015 08:20:18 -0800 (PST)
Date: Wed, 25 Feb 2015 16:20:15 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Image scaling performance
Message-ID: <20150225162015.GS4278@bivouac.eciton.net>
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
	<CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
	<CAEaD8JOb4eVQRa+o6Fq0qVTqRsvKb5dFJ=Oa4wb1o-Nbss7hNw@mail.gmail.com>
	<CAN9vWDLGndjv1xcQ=LVwJXaCP6vqDZiZAqVYFK80hNbc7Hgjag@mail.gmail.com>
	<CAEaD8JMOX+G23vTCKzMRjZXtGsfkosJvb8tyN9UOC_uv9qvF1g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JMOX+G23vTCKzMRjZXtGsfkosJvb8tyN9UOC_uv9qvF1g@mail.gmail.com>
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
X-List-Received-Date: Wed, 25 Feb 2015 16:20:24 -0000

On Tue, Feb 24, 2015 at 12:39:31PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> > thx I'll try that but wouldn't it make more sense to implement a hw
> > version of this function?(do I need a different compiler?)
> >
> AFAIK there isn't a consistent division instruction across all ARMs and
> which is enabled on boot time.
> You can implement hw version of division but it will crash on some machines.
> Division is a slow operation on any platform and should be avoided as far
> as possible.

For 32-bit ARM, only the later processors (Cortex-A7, -A12, -A15,
-A17) have SDIV/UDIV.

/
    Leif

