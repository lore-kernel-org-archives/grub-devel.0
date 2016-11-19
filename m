Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c8AYw-0001sU-J7
	for mharc-grub-devel@gnu.org; Sat, 19 Nov 2016 13:40:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38007)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c8AYv-0001sO-7Y
	for grub-devel@gnu.org; Sat, 19 Nov 2016 13:40:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c8AYq-0008SJ-AR
	for grub-devel@gnu.org; Sat, 19 Nov 2016 13:40:29 -0500
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:38044)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c8AYq-0008S5-2x
	for grub-devel@gnu.org; Sat, 19 Nov 2016 13:40:24 -0500
Received: by mail-wm0-x22e.google.com with SMTP id f82so84143663wmf.1
	for <grub-devel@gnu.org>; Sat, 19 Nov 2016 10:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=INicZv6QUa+VQPaKNzo6nTWTcmkLIST2N6O3V6hGwdg=;
	b=dPs4UEYd3EB5tzh80eH6e2xhwFvN/qDEQPHOXZvoalW7fDSrG62PE03/gUPybOgcCC
	udjGN9DSM7bIQCHah2bLceCu4NY+MyvnhqMA2w59yIELs+2p4ov/uP5mY1SWsLGn0jpR
	llsNLAMfDKb09iRqusTVm/Aa0N9qks6rgMc0WnpoFkKGyvyerFd20iimAifUInjAW5+4
	B6AtUzUPSKE1XUgzNNK3+yrKLEtEb68uVbbT+aBLIaKG+M1iQLkbC15Y9OYCgq8uIY6d
	lSPPMMFxu7pyvKjE22/lNWvMoJ2GADDRupaJPofE2lK0estJVQF8l/ws6AAngx85sOTI
	7b2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=INicZv6QUa+VQPaKNzo6nTWTcmkLIST2N6O3V6hGwdg=;
	b=EA+XLrgXp8imlEYvw0qMUvvrHz5MQEIfC5PrGp5QVtgc5kHLsj5iXersmxP6jfRkNg
	e182CymQlRdCGOyW0tjikpOEWteCB1tlHCeLi58VwcbEmhYsW0kkQwi27J1xrqUEb6Xq
	WCqPB0GJzRqzTnIYMm7lysJvGO9plTrE+Y0C883948fJDjlWxCgmzAsotP63kFYUNOvV
	GirST620TvclZJOehHqvFFJtbN8jta28VZd+vOsEbSS6K4IjOgsNhQCxFduHI0Q5cWXN
	jF6AFKWjMTlnvlU3H4OPkDc11ldF+WAgYaHLGS5XPeQgZ8jNBWxy9qjX0RF4XmAZB5oU
	XR9Q==
X-Gm-Message-State: AKaTC01NUyRBNYjasJVMB6V/8CHlGQARloSyt7t9NPSaypzvbgFm8rZermy9h7iEtTBTYw==
X-Received: by 10.25.33.131 with SMTP id h125mr1255033lfh.49.1479580822543;
	Sat, 19 Nov 2016 10:40:22 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-55.pppoe.spdop.ru.
	[109.252.90.55]) by smtp.gmail.com with ESMTPSA id
	e78sm3797365lfg.23.2016.11.19.10.40.21
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 19 Nov 2016 10:40:22 -0800 (PST)
Subject: Re: [PATCH] disk/mdraid1x: Fix >2TB RAID detection with BIOS
To: Robert LeBlanc <robert@leblancnet.us>
References: <20161117200907.18342-1-robert@leblancnet.us>
	<d84c54f4-0199-37d9-15c2-4442aac9c89d@gmail.com>
	<CAANLjFp2L+8sHS5cDWT-wMb9wfqqit_qdEr82xvZHZaTiVoHRA@mail.gmail.com>
	<3d20e6ef-8c14-fea3-84a7-96b28c648fef@gmail.com>
	<CAANLjFpLuJVttcK+ZYr_6NS3KvH2=Vd1zbw06JBe_Z=TPc6DGQ@mail.gmail.com>
	<d76994da-21f3-c2cb-b824-1041a1153e73@gmail.com>
	<CAANLjFq9LTUDNU+cHofAgRmMovKg1bWusoXTogoatzXmW9JqDg@mail.gmail.com>
	<a12638d9-965b-76d8-9b48-9e5f985ddbb4@gmail.com>
	<CAANLjFqpNO2o4uKQyRq2R=XV5s=9r_iXyruXi3-9+3tHv99qWA@mail.gmail.com>
	<2473dccf-4466-3cab-3fef-76f6366fe28a@gmail.com>
	<CAANLjFovjy5-JEjM6SLKgLvn5hDJQHaxVWwoQTXi8FM12w=6GQ@mail.gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <6805a023-9bd3-3e09-fddb-dd7095e73295@gmail.com>
Date: Sat, 19 Nov 2016 21:40:21 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <CAANLjFovjy5-JEjM6SLKgLvn5hDJQHaxVWwoQTXi8FM12w=6GQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22e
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
X-List-Received-Date: Sat, 19 Nov 2016 18:40:30 -0000

19.11.2016 20:57, Robert LeBlanc пишет:
> On Sat, Nov 19, 2016 at 1:59 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>> biosdisk mdraid1x
> 
> Here is the screenshot of the output.
> 


So it does not even mask LBA to 32 bit, it really returns 2TB. What
system (motherboard) is it? What is disk controller? How drives are
connected (directly to motherboard or some external adapter)?

