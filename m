Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cW85O-0007lT-Cr
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2017 15:53:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43792)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cW85L-0007lM-5a
	for grub-devel@gnu.org; Tue, 24 Jan 2017 15:53:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cW85K-0001p3-41
	for grub-devel@gnu.org; Tue, 24 Jan 2017 15:52:59 -0500
Received: from mail-ua0-x22a.google.com ([2607:f8b0:400c:c08::22a]:33861)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthew.garrett@coreos.com>)
	id 1cW85J-0001oo-WA
	for grub-devel@gnu.org; Tue, 24 Jan 2017 15:52:58 -0500
Received: by mail-ua0-x22a.google.com with SMTP id 35so143780154uak.1
	for <grub-devel@gnu.org>; Tue, 24 Jan 2017 12:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreos.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=lNeZSymgv7v+7s6F3Pq1Yb8T5cY8a4E7u1cLkQ/L7yM=;
	b=K9IJH/DDFXlY2FrnpKqlVTO69tksTLGVGXbGBDknQ1HYQyDdTKOlIoshg5SPe8/IV4
	+5sAGpvD7Twb4xPlGu2sBYF9yhNHH4X91Ok5tL/eW+XYlcZoX2jcBoritIy5IYHDCzsz
	xv8+geAWY4fw5tvHU2RLhNfPJ9DJONOwurxkA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=lNeZSymgv7v+7s6F3Pq1Yb8T5cY8a4E7u1cLkQ/L7yM=;
	b=cEDTvzarlNGwV7tYMp4PoNkTylCuylmORzuFH+P90XnJq2gRICzqksDRSa0NqpXu8b
	Fpv9sZ1RGandAGFieFvI/chjHCbmJ3+cdNXre0CP0eCbCi8zPkUQwItdgGROya6UAcmW
	KToW2bLDrEXk3b59nHJGEt9FqAlHbaqoCB95pnL88yrr4It+Eru0Ez0LbkptX4q56GKL
	eLBCSviUpMu4rLuyXtntEOF9+ml2Y7BRgSMcWvrrXYZ7VB15xAFgvdD9aPs211YQaEi/
	xHLsbDRGqJQlNjzqvyToGYQfSdLXW8U9WV8X94MW7jJk5C4dNexd/I3E1UcrOiYu4maF
	n5aQ==
X-Gm-Message-State: AIkVDXIg7TRecf/Zmrl0KLMYA3xDnHWEHd+9/f9Ltd0oj/qY/MUjqx3pUxFNsjY4iSnKiXzex2TWAtL4cXIrF5GE
X-Received: by 10.176.91.155 with SMTP id y27mr19938151uae.151.1485291174513; 
	Tue, 24 Jan 2017 12:52:54 -0800 (PST)
MIME-Version: 1.0
Received: by 10.103.148.26 with HTTP; Tue, 24 Jan 2017 12:52:54 -0800 (PST)
In-Reply-To: <71fb5b8f-0e1c-f6ca-0a85-200f60695268@gmail.com>
References: <20170124003601.24612-1-mjg59@coreos.com>
	<20170124003601.24612-4-mjg59@coreos.com>
	<71fb5b8f-0e1c-f6ca-0a85-200f60695268@gmail.com>
From: Matthew Garrett <mjg59@coreos.com>
Date: Tue, 24 Jan 2017 12:52:54 -0800
Message-ID: <CAPeXnHs513QK19YKe369SMSC2c0W1kqfS5vaNSpbf3GqcR-uFA@mail.gmail.com>
Subject: Re: [PATCH 3/4] Don't allocate a new address buffer if we receive
	multiple DNS responses
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::22a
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
X-List-Received-Date: Tue, 24 Jan 2017 20:53:00 -0000

On Mon, Jan 23, 2017 at 7:55 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> This was noted previously by Josef, we discussed it and my position is
> that resolver code requires redesign to correctly merge multiple answers
> and prioritize A vs AAAA requests.
>
> Do you get actual errors with current master? If yes, could you provide
> more information what this patch fixes?

Ah, yeah, it looks like this is unnecessary with the current state of
the code. I'll drop it, thanks!

