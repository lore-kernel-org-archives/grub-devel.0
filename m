Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bcaaY-0004Ty-Nr
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2016 11:59:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57307)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <carlo@endlessm.com>) id 1bcaaW-0004QZ-4c
	for grub-devel@gnu.org; Wed, 24 Aug 2016 11:59:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <carlo@endlessm.com>) id 1bcaaS-0005az-1i
	for grub-devel@gnu.org; Wed, 24 Aug 2016 11:59:35 -0400
Received: from mail-ua0-f172.google.com ([209.85.217.172]:34691)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <carlo@endlessm.com>) id 1bcaaR-0005ar-Ri
	for grub-devel@gnu.org; Wed, 24 Aug 2016 11:59:31 -0400
Received: by mail-ua0-f172.google.com with SMTP id k90so35992304uak.1
	for <grub-devel@gnu.org>; Wed, 24 Aug 2016 08:59:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=endlessm-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=Mt1fajOg0R5sGW1d05RNOGlIaIdMowTngxRIA2NqmAk=;
	b=s69mgzhyn7jwHB4daOwC8wjsrOV1AKhLj5ARkfkrodAtiSeTxUbgSjXyHKFElFSBlU
	4ckb1BQ18sCg8nhpBZqM1otoSgkI4/EO0o8Wma+qm96XA6XIYMyl+vX5KH2N4y2aZ+uR
	L+7PLxo+CECgiKWJxQg1Cq0raSIBm9WuDeK+Avm9GKSXM4/Y1dqNi78cvxey99OvGi5q
	mZ9J3UGLNZISvwRLz7v8iP04d4sA3m30Xh6s5QZimqkAZDe8d1Rhs4YRuj5BMifYiKEv
	iFDU6xVBtkLy8J2SKZ3dfUopfCZlpzKwvgzY9SlKk0HCKcBxRqhEsm0NQkCnAz32Hx8B
	QZ1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=Mt1fajOg0R5sGW1d05RNOGlIaIdMowTngxRIA2NqmAk=;
	b=hO+4/CXNJ42S73S/JtrTEcOv8mJyBw+QLVU3kh/2tOlt9VZzEe91NqS5vbrYhCh8ZA
	pcxUChKPhKM5VixwA5njPiuAMIV5iQbOe4nglcBn8EOH8doOyUrTY04+MFX5aQd+z0Rm
	4IdJOswGPJ+Wu6urH5WoMRbCxC+VIOFBvvSGhLp861Y5E/NoeDOGPYfCPMkOf8HG6x1g
	OIOOLOGrm2fPxvbhvRhxhrUDOyZDhtvjJtIWNdpvQw/VE+vpcbbJnGsq4gKCD8bEX6Xe
	cHyvHWFQfIop7gr1zkynfu4ytJArrZgtuI1YvRrmAUeM6zL0+EETGeYAk5KNpdjlsq2G
	5/FA==
X-Gm-Message-State: AEkoouu+iFikqZ84zVKi/jnOG3xq8CHkdu2rv6bFpuVF6a2miUynkGSWcMQu/JUejpd367tPFpD3yZLJCkDrYZbD
X-Received: by 10.31.6.202 with SMTP id 193mr2104232vkg.53.1472054310514; Wed,
	24 Aug 2016 08:58:30 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.103.31.210 with HTTP; Wed, 24 Aug 2016 08:58:30 -0700 (PDT)
In-Reply-To: <CAEaD8JNq8FFwgnW+uO3K7Sc6CfJ6v4h2J0E+o4nMMKzmmh6UPg@mail.gmail.com>
References: <1472045782-11346-1-git-send-email-carlo@caione.org>
	<CAEaD8JNq8FFwgnW+uO3K7Sc6CfJ6v4h2J0E+o4nMMKzmmh6UPg@mail.gmail.com>
From: Carlo Caione <carlo@endlessm.com>
Date: Wed, 24 Aug 2016 17:58:30 +0200
Message-ID: <CAL9uMOGL=Cjag=bpMgkBUWt2V=DuEpcVeTXfri0=jWJmsFsKmA@mail.gmail.com>
Subject: Re: [PATCH] Issue reading >4GB loopback image via grub exfat
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.217.172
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
X-List-Received-Date: Wed, 24 Aug 2016 15:59:37 -0000

On Wed, Aug 24, 2016 at 5:53 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> You forgot to attach the patch

I didn't. This is the cover letter, the patch is '[PATCH] FAT/exFAT:
Fix wrong size detection for files > 4GB'

Cheers,

-- 
Carlo Caione  |  +39.340.80.30.096  |  Endless

