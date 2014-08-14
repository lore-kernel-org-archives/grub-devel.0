Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XHywF-0002hj-Qv
	for mharc-grub-devel@gnu.org; Thu, 14 Aug 2014 13:35:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43879)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1XHyw8-0002hY-Cr
	for grub-devel@gnu.org; Thu, 14 Aug 2014 13:35:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1XHyvy-0003wO-Vf
	for grub-devel@gnu.org; Thu, 14 Aug 2014 13:35:40 -0400
Received: from mail-we0-x236.google.com ([2a00:1450:400c:c03::236]:41740)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1XHyvy-0003w0-8e
	for grub-devel@gnu.org; Thu, 14 Aug 2014 13:35:30 -0400
Received: by mail-we0-f182.google.com with SMTP id k48so1413537wev.13
	for <grub-devel@gnu.org>; Thu, 14 Aug 2014 10:35:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=Cap/D0WPUuK8O1JTGoXX7noXYdFfOlnypVyWCxsw/V8=;
	b=aSroDsazvHkU0WFt1VGLwoDLYCjdT1h6Vh/IPlz3Hj06F9nsECLlvM6dlkKRnv5oM+
	ONxov2xvInhZ6Rj2SYLkkpVQ98P++Gmkciyg1aoDaFNH8XNZsAY77p/BuzpugR6dbGXM
	YJCtvB2rzFHzuO3w0iIHY6RnXDbvHAwXeXPKE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
	:references:mime-version:content-type:content-transfer-encoding;
	bh=Cap/D0WPUuK8O1JTGoXX7noXYdFfOlnypVyWCxsw/V8=;
	b=S00BqhGeTK2DvKlvyH6frXDA0bXlMzXuH+N1oX9bOv66O27s9IsZmNXQcHe3A8ZnhR
	3Dc60SNRfKZ9hIBnKxAgdHM1s1JNzGa/1+y76YsALUrH8XJlXR/cKM8LGIw7WYWKwUxq
	7K6ogqvP5KsDYs89d+7iGKFs5oU1Kw7FWXuPXx/qGjL27CDW/fzBzy/kC8tiSZjOFjfX
	KxWpbPOWDRcNrLIkRGKiNiuiM88qJhZr0xipd+bLc0XODFYOXt/1VOd07L7EudeVh4s6
	kCVluv31WZapVzejQMtzv0MhC/uB2rr1TRetlJB1G28WCWS0GpiCMH4Lh7fXzK8Y4AIv
	HVfg==
X-Gm-Message-State: ALoCoQn0b5hSZ1Rjcrxs4MUwXisF95XQM51YMUh0IK9vvOjFmXedBuqPj/dzgQvScQ3vLQ+35dy7
X-Received: by 10.194.58.83 with SMTP id o19mr14516691wjq.20.1408037729135;
	Thu, 14 Aug 2014 10:35:29 -0700 (PDT)
Received: from rsbsd.rsb ([83.66.210.160]) by mx.google.com with ESMTPSA id
	lq15sm22131448wic.1.2014.08.14.10.35.25 for <multiple recipients>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 14 Aug 2014 10:35:26 -0700 (PDT)
Date: Thu, 14 Aug 2014 20:35:15 +0300
From: Beeblebrox <zaphod@berentweb.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: Two grub problems on FreeBSD
Message-ID: <20140814203515.6bf3717a@rsbsd.rsb>
In-Reply-To: <20140814210444.7bf9a68f@opensuse.site>
References: <20140814161724.1e376c65@rsbsd.rsb>
	<20140814210444.7bf9a68f@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::236
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 14 Aug 2014 17:35:46 -0000


> Fixed but how did you manage to not have grub-probe?
Sorry, what?
Did you mean gnu_gettext? (it's installed)
=20
> > 2. grub no longer recognizes latest version of zfs file systems
> > # grub-probe -d dev/ada1p1 =3D>
> > grub-probe: error: unknown filesystem.

> Do you mean - it recognized it before but does not recognize now? When
> was this "before" then?
Yes, that's what I mean. "Before" was about 3-4 months ago.

