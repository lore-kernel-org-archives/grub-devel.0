Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cWGxS-0005Bk-LF
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2017 01:21:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60506)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cWGxQ-0005BB-IW
	for grub-devel@gnu.org; Wed, 25 Jan 2017 01:21:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cWGxP-00046G-PX
	for grub-devel@gnu.org; Wed, 25 Jan 2017 01:21:24 -0500
Received: from mail-ua0-x22e.google.com ([2607:f8b0:400c:c08::22e]:34861)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthew.garrett@coreos.com>)
	id 1cWGxP-000464-KF
	for grub-devel@gnu.org; Wed, 25 Jan 2017 01:21:23 -0500
Received: by mail-ua0-x22e.google.com with SMTP id y9so153003949uae.2
	for <grub-devel@gnu.org>; Tue, 24 Jan 2017 22:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreos.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=xL3NWPwihSae7hY6myCBubg/6t4eaq6IwyIYhlYp8Fw=;
	b=pNcxOTmiDiaMWuFzNpLJpKEzKJTOD7UIrvCO22SNPA4xFkgiy6YMcwbsrw6FafcHd/
	OLOGCAjdn0QzFVpzj9LJIX8mr1yT7uE3vK842/8O/nvHs3ipURvvNShSb0k4HCS6zpy0
	SVHsMUZFiFFyHWis6uFCKfNQSuCxZkDxswLxw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=xL3NWPwihSae7hY6myCBubg/6t4eaq6IwyIYhlYp8Fw=;
	b=Hask4+oAGroIaoXTEuvqTYCWLNyj9waGJNzUARVNnL1oXd1B0QuRxhrz70aEioF+Qr
	I2eQ7OBVpgclohZRQZs81n0wwwQdK8yvVXZIFbA/NRghMhHciqQwncYU7GTPRUBY1bxL
	b9cwK30zpTDWEinJ6PhLAWj3qCxZ4uaPZ9TSlhxw9qGc6RipGBP1ZU71QXuv3LNxglVQ
	wkaT/tXwlrj1ipXkaeolEjnUYhBaZdJM+gFXzqAzpNil7Jyvsd9cD9f15QCjDtdDjP0L
	UiviHpJDbf0KvEZ6pmc2PyMFP3uVpFIsSgqVzD67FuZSpunJzZ/cFvlTipdFE9b4pNBD
	gqdw==
X-Gm-Message-State: AIkVDXJLXY0S3dNCfdKQaWJh3MmuGoGMMnbDMKcae6Aj5r/tmnaseQ846gyJ6Zl8bNiemdXu42gBueCINCV0y5Ap
X-Received: by 10.176.65.101 with SMTP id j92mr21335837uad.57.1485325282772;
	Tue, 24 Jan 2017 22:21:22 -0800 (PST)
MIME-Version: 1.0
Received: by 10.103.148.26 with HTTP; Tue, 24 Jan 2017 22:21:22 -0800 (PST)
In-Reply-To: <20170125061847.GB16351@linux-9gqx.suse.de>
References: <20170124003601.24612-1-mjg59@coreos.com>
	<20170124003601.24612-5-mjg59@coreos.com>
	<411c7ef8-85a2-afd8-7446-0fd8d3d98616@gmail.com>
	<CAPeXnHvEWz_3Dwmkqn+y3SBRKuQB=SdBK+4x-NmZnc1LbGagJA@mail.gmail.com>
	<20170125061847.GB16351@linux-9gqx.suse.de>
From: Matthew Garrett <mjg59@coreos.com>
Date: Tue, 24 Jan 2017 22:21:22 -0800
Message-ID: <CAPeXnHsg4e+F_do3oZU9g56MeHLabH0qTC6Hrj2GQB8-hnm3UA@mail.gmail.com>
Subject: Re: [PATCH 4/4] Allow protocol to be separated from host with a
	semicolon
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::22e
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
X-List-Received-Date: Wed, 25 Jan 2017 06:21:25 -0000

On Tue, Jan 24, 2017 at 10:18 PM, Michael Chang <mchang@suse.com> wrote:
> On Tue, Jan 24, 2017 at 12:50:37PM -0800, Matthew Garrett wrote:
>> The DHCP server will return a string in the boot_file field. If you
>> want to indicate that this file should be obtained over http, the
>> easiest way to handle this is to provide a boot file in the form
>> (http,host)filename. Unfortunately dnsmasq uses commas to tokenise its
>> configuration parameters and there appears to be no way to override
>> that, which makes it impossible to provide a boot file in this form.
>> Allowing the use of an alternative character avoids this problem.
>
> To my understanding, you can (and have to) use the url form in boot-file and
> specify vendor-class-identifier to "HTTPClient" to let the UEFI firmware knows
> this as a response to HTTP boot request and handle that boot-file accordingly,
> then continue with that url loaded and run as NBP.

We're passing the bootfile to grub in order to obtain further
configuration, so the firmware isn't relevant here.

