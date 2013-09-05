Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VHU2l-0000as-Og
	for mharc-grub-devel@gnu.org; Thu, 05 Sep 2013 03:31:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50747)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VHU2f-0000W1-7I
	for grub-devel@gnu.org; Thu, 05 Sep 2013 03:31:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VHU2Z-0002H1-DG
	for grub-devel@gnu.org; Thu, 05 Sep 2013 03:31:49 -0400
Received: from mail-vc0-x22c.google.com ([2607:f8b0:400c:c03::22c]:46532)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VHU2Z-0002Gv-91
	for grub-devel@gnu.org; Thu, 05 Sep 2013 03:31:43 -0400
Received: by mail-vc0-f172.google.com with SMTP id m17so897402vca.3
	for <grub-devel@gnu.org>; Thu, 05 Sep 2013 00:31:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=/qIoGUMrqXeUoxcG3uyZZhb6SXtkEVTZQKLB+Ha0BI0=;
	b=GyJoSF2xcrdpWGIFNbnYjZCj+GuiSl5hFHLT/j76cE7iZx57whwjHPeBmJRw2XTVnP
	VrcIqL4Zjox6t/ZJVEYTIVLrcRyJQWuNkKZpM1PHTZoIWpd4Pb1Kry47llkjSE6n/ZNf
	tu/9hpSTS/Y0f14iy8qmVjLAurx6QlxOAcGmo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=/qIoGUMrqXeUoxcG3uyZZhb6SXtkEVTZQKLB+Ha0BI0=;
	b=PmH0vMvT8jnrIMaif988TNj/y2GixWJmt+2CZvvJ9sHCzzQgSAYEERnClIpmfB725+
	AZDGcKTCwcXaw8n5INbjohwQTO9ebwamA2NHHbxi2NGe+Q2TdWscNhOmW6YP2ipc/rW3
	nkg+Zs5oUCLmVbREj1x9xoPZIBMpJnF125ZB2t6Z1ZWn8w/DMsS0ZDoPc2O5ppeL+96b
	zBoofoM99DMbgnULm73WTV5jKe4i037ci3BC7KPD9jBABdPsRlXqCAWOI5ZRxaLeHswR
	gVpI/EB7iWvGvIKJBEtm4bECLPIckBOpNxM3QwtwwmpN61iRk4i1wxHVsDHR2dhfGTo6
	pEbg==
X-Gm-Message-State: ALoCoQnJsrtW4LGZH/ZirJgmxZznC44FIKuH5pUCtyBRuKfQnywk375J9osLi1mYgMI2866b+3tm
MIME-Version: 1.0
X-Received: by 10.52.230.74 with SMTP id sw10mr4936822vdc.6.1378366302817;
	Thu, 05 Sep 2013 00:31:42 -0700 (PDT)
Sender: rsb@berentweb.com
Received: by 10.220.76.68 with HTTP; Thu, 5 Sep 2013 00:31:42 -0700 (PDT)
X-Originating-IP: [94.123.98.65]
In-Reply-To: <CAPSTskuR14ZOh45rVpyD4Xg2RtUD3F_J-w8R5hu0xcBfWmSAaQ@mail.gmail.com>
References: <CAPSTskuR14ZOh45rVpyD4Xg2RtUD3F_J-w8R5hu0xcBfWmSAaQ@mail.gmail.com>
Date: Thu, 5 Sep 2013 10:31:42 +0300
X-Google-Sender-Auth: Wx2yVqhxGfscGfqmwlTzlbLGZgI
Message-ID: <CAPSTskuOHNKABc+2_WYP2jigN+x8PSB8zyM6zjSGj-6Wx5EPOQ@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::22c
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
X-List-Received-Date: Thu, 05 Sep 2013 07:31:55 -0000

Where would be the correct place (forum, list, etc) to get help on this issue?
(getting grub2 to recognize and boot from FreeBSD ZFS zpools)
Regards.

On Fri, Aug 30, 2013 at 10:23 AM, Raif S. Berent <rsb@berentweb.com> wrote:
> My system is FreeBSD_9.2-stable_amd64_HDD-layout=GPT
> grub version=grub2-2.00_1, and grub is on its own partition (/boot/grub)
> zpool version: 5000, with root on the zpool
> FreeBSD's bootloader is able to boot this pool, while various grub2 attempts
> have failed. I think the reason is that grub2 has problems with recognizing
> FreeBSD's zpools. As an example of why I think this:
>
> # grub-probe /dev/ada0p2 (partition where zpool resides)
> grub-probe: error: cannot find a device for /dev/ada0p2 (is /dev mounted?).
>
> # ls /dev/ada0*
> /dev/ada0   /dev/ada0p1  /dev/ada0p2  /dev/ada0p3
>
> Regards.

