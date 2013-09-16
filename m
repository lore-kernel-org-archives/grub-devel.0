Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VLWKn-0002sy-MF
	for mharc-grub-devel@gnu.org; Mon, 16 Sep 2013 06:47:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52347)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hamo.by@gmail.com>) id 1VLWKk-0002sR-PV
	for grub-devel@gnu.org; Mon, 16 Sep 2013 06:47:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hamo.by@gmail.com>) id 1VLWKj-0005xj-BX
	for grub-devel@gnu.org; Mon, 16 Sep 2013 06:47:10 -0400
Received: from mail-wi0-x22b.google.com ([2a00:1450:400c:c05::22b]:34028)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hamo.by@gmail.com>) id 1VLWKi-0005vh-U0
	for grub-devel@gnu.org; Mon, 16 Sep 2013 06:47:09 -0400
Received: by mail-wi0-f171.google.com with SMTP id hm2so3202290wib.16
	for <grub-devel@gnu.org>; Mon, 16 Sep 2013 03:47:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=2slWDEdOPOVOOrB5Qre6CLIfJeFDa0rahOwSFp70DN8=;
	b=hRSZPTP899oPziO2Fv/v/6TCaYV/z7SDMqOG+tjmDpPzxvEmixId6/JSV2yN2x0WJb
	b3NFDOmqpvPVTmcNbx74VB4QzeGrZXyCRWDekKqVmRJ7Vd/L/Xb7prplc9IwjCSi2bYy
	dOy6Wr7ecwIl6DW+/4RWOZu4aDtV5xqDD/6mH93k3++y8ODWniEsAMCQUm6rK0/BrhR9
	prMj9oyA+E6Ab15pzNHsUZndsOn6piTsmxPWtW6Qe1KrGMuLCGJVG1fdvPwz3f0Zvf6I
	URaJLac1vDDqw/Oy+pSRtdW621+8FNsC7S1dDEkwOHHOZsd2J9kik4heE6wSHOvp+Tm0
	rfWg==
X-Received: by 10.194.89.233 with SMTP id br9mr21573147wjb.15.1379328427978;
	Mon, 16 Sep 2013 03:47:07 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.194.30.6 with HTTP; Mon, 16 Sep 2013 03:46:47 -0700 (PDT)
In-Reply-To: <20130916092625.GA1803@riva.ucam.org>
References: <CAO_0yfO+S5+2jjHZGe1Uh9Q4Nw+t+tx1iLWTWm9M0ZhL0yJSWg@mail.gmail.com>
	<20130916092625.GA1803@riva.ucam.org>
From: Yang Bai <hamo.by@gmail.com>
Date: Mon, 16 Sep 2013 18:46:47 +0800
Message-ID: <CAO_0yfOE=Ep9ErTKxYUPVzzLRn7JSGhQ4p7vjajFcHOTLw3e2w@mail.gmail.com>
Subject: Re: [RFC] [PATCH] Allow user defined key to interupt sleep command
To: The development of GNU GRUB <grub-devel@gnu.org>, cjwatson@ubuntu.com
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22b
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
X-List-Received-Date: Mon, 16 Sep 2013 10:47:12 -0000

Hi Colin,

Thanks for your review. Please see my inline comments.

On Mon, Sep 16, 2013 at 5:26 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Mon, Sep 16, 2013 at 04:49:46PM +0800, Yang Bai wrote:
>> At now, sleep --interruptible 3 can only be interupted by ESC key.
>> With this patch, we can special a key such as sleep --interruptible
>> f10 3 and we can type F10 to interrupt the sleep. This can work as a
>> hotkey handler.
>
> This patch still duplicates key aliases from
> grub-core/commands/menuentry.c, only it's slightly out of sync and has
> its table in a different order for no discernible reason.  This is an
> excellent illustration of why that table should be in only one place in
> the source code.

What about moving this table out of the commands/menuentry.c and put
it into include/grub/term.h as a map from key's name to GRUB_KEY_CODE?
And every code uses this struct just include this header.

>
> Changing "sleep --interruptible" to require a string argument breaks a
> user-visible interface.  Please do not do this.

What about add an repeatable option maybe called "--key" so this will
not break a user-visible interface and handle multi-key?

>
> Requiring the hotkey to be configured in two locations (once in the
> menuentry command, once in "sleep --interruptible") is cumbersome.  It
> also does not support recognising multiple hotkeys (i.e. any of those
> configured for any menuentry command) at the hiddenmenu stage.
>
> This patch does not pass hotkeys on to the menu.  As a result, you will
> in practice end up pressing the hotkey twice to actually boot the
> hotkeyed menu entry.

Maybe we can use this as:

if sleep --interruptible --key f10 3; then
  menuentry blahblahblah...
else
  set normal_boot=true
fi

if normal_boot; then
  blahblahblah
fi

So that we can map a special hotkey to a special menuentry.

>
> I think you have misunderstood the UI requirement here, and as a result
> I don't think this patch is the right approach.  Sorry.
>
> --
> Colin Watson                                       [cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

