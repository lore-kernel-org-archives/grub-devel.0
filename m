Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UO102-0006F4-Gs
	for mharc-grub-devel@gnu.org; Fri, 05 Apr 2013 03:23:50 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44605)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UO0zl-0006DW-4A
	for grub-devel@gnu.org; Fri, 05 Apr 2013 03:23:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UO0zP-0006to-Kq
	for grub-devel@gnu.org; Fri, 05 Apr 2013 03:23:33 -0400
Received: from mail-lb0-f172.google.com ([209.85.217.172]:60062)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UO0zP-0006tK-9d
	for grub-devel@gnu.org; Fri, 05 Apr 2013 03:23:11 -0400
Received: by mail-lb0-f172.google.com with SMTP id u10so3480590lbi.31
	for <grub-devel@gnu.org>; Fri, 05 Apr 2013 00:23:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:in-reply-to:references
	:x-mailer:mime-version:content-type:content-transfer-encoding;
	bh=u9M0bclNHidh9/ycxbye/c6Yj2f0WPmxwtP1B54XcDw=;
	b=0iuWU08TbdI1Y61y0cNiXG0HYMfSvirJkgOJbDdZ2C9jUYz5wQQIF3IJBROOTGbpHG
	TwDkLp+7r61y9i36LcV0nMIrKny8uryM1hx5mB/svqI/dcSnCXmRB1+mPSywQ8u8TjGn
	yz8k90xQwSFQw+/xYxzakJ8hRLyGU9Axahw8fI+f6XFRR0bkQPabGIML66Y2gg1vbzjx
	CDq5vZdru7mGv2p2qIaqfz/5eGtaVee1RsnxQbKHkkfjfiXjPVwLhgi3J3hSaFJ7jJ+r
	jomPwLdr4dUFJmSUe80dd6UF3LBYqIPNCJRAmktttuTidpwsFhHl6HyKheqikweXcmLz
	BnWQ==
X-Received: by 10.112.145.8 with SMTP id sq8mr5351258lbb.55.1365146590185;
	Fri, 05 Apr 2013 00:23:10 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPS id jh4sm5191443lab.7.2013.04.05.00.23.09
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Fri, 05 Apr 2013 00:23:09 -0700 (PDT)
Date: Fri, 5 Apr 2013 11:23:08 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] suppress error message "/grub2/locale/en.mo.gz not found"
Message-ID: <20130405112308.7b444bd0@opensuse.site>
In-Reply-To: <20120925215229.GA25791@riva.dynamic.greenend.org.uk>
References: <1348469509-21079-1-git-send-email-mchang@suse.com>
	<20120925215229.GA25791@riva.dynamic.greenend.org.uk>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.172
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
X-List-Received-Date: Fri, 05 Apr 2013 07:23:49 -0000

В Tue, 25 Sep 2012 22:52:29 +0100
Colin Watson <cjwatson@ubuntu.com> пишет:

> On Mon, Sep 24, 2012 at 02:51:49PM +0800, Michael Chang wrote:
> > We don't insert gettext module if message catalog file missing to
> > prevent error message from being logged.
> 
> I already posted a patch against the gettext module itself with a
> similar rationale, which I think is a better place for this:
> 
>   https://savannah.gnu.org/bugs/?35880
> 

Anything against applying this? Was used successfully in openSUSE for
quite some time.

