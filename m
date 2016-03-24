Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aj3A0-0001ck-HR
	for mharc-grub-devel@gnu.org; Thu, 24 Mar 2016 07:10:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56735)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aj39t-0001Z0-0Q
	for grub-devel@gnu.org; Thu, 24 Mar 2016 07:10:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aj39r-0006Yc-Ef
	for grub-devel@gnu.org; Thu, 24 Mar 2016 07:10:32 -0400
Received: from mail-lb0-x235.google.com ([2a00:1450:4010:c04::235]:34456)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aj39r-0006YP-7C
	for grub-devel@gnu.org; Thu, 24 Mar 2016 07:10:31 -0400
Received: by mail-lb0-x235.google.com with SMTP id k12so27963760lbb.1
	for <grub-devel@gnu.org>; Thu, 24 Mar 2016 04:10:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=JJd4/0gBqohDFrevX7XowvGFehX2FXcD3YXwI8TfCkU=;
	b=YDSElgp6JGPWkl/z/ViA6ztajAFcwS4hzEw27uxV+4NQ0EsMVOj4qAnO/A7b84A4I1
	3jZ/a+bnEPQjItYC9fB9c2kkQUWeaAURA/2dcWQ6iCStjrQ9HJ0fJvw11fbHxzjdlZvm
	RYWRGzoXcSSTLCY1b9Dr3C1rJO9/ksGBzHuiMtVdYodL0Aluax176uwp9t9vLx59O49u
	xnbbD6836huqBsipUphgCWOtkC7pzdVV2qvB9rseBMoVn6lVegUx+votD/Ahr5cHLRI0
	kMAJ438G/h5I8wvOFO20STMEuuz9K7tNWkJ1rAJOaauYslJvSOh/VjfY4r5j3ooOwAQU
	odQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=JJd4/0gBqohDFrevX7XowvGFehX2FXcD3YXwI8TfCkU=;
	b=a0UwIaL8JUB4iWhxokA2d4MtuTYZvQJpdNn/8XPh2om82Aqzi8PYIi1oqjwKQjC7+y
	gRYBp2l6y1mKvz/q6dao2wK8k4gDxuZB/mTZlelSkOlrkp3Pa7MC3P27YpDK7C0JWhwX
	bc/QbGWNtp55beWnDr8wPVFC8FIKFfc2TdBsMXgIBQii7UZWBCf4b5y9GHUz+KYiS6iE
	nfxz3eS7RkPHO4/WmG9FbxYU9Flk8P8Z6lrWhpiB5FuCHZXgdmO3vtjvmAFxLpUvlfsd
	XJ4VRLWQkOMuKbo6+ioePbWd1Hd6AmKKkFfU4H3ndvDwLfFBLFHH3QfOCFteWxR6SWdZ
	IKlw==
X-Gm-Message-State: AD7BkJLGktsOpQKJOcbC/seNotqKNamxRmWT2gbrxjON+DG1OWOiRQiGvcDzNVgmGFxdIeNHsbzHyJIM4o6Ycg==
MIME-Version: 1.0
X-Received: by 10.112.72.199 with SMTP id f7mr2206115lbv.17.1458817830374;
	Thu, 24 Mar 2016 04:10:30 -0700 (PDT)
Received: by 10.25.163.196 with HTTP; Thu, 24 Mar 2016 04:10:30 -0700 (PDT)
In-Reply-To: <20160324102037.GA30805@gmail.com>
References: <20160324102037.GA30805@gmail.com>
Date: Thu, 24 Mar 2016 14:10:30 +0300
Message-ID: <CAA91j0UEHzSz5f2g6bTY_gwSADBvreSa5qzn-Hgp+rQE7K=J_A@mail.gmail.com>
Subject: Re: at_keyboard breaks rebooting of system
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::235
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
X-List-Received-Date: Thu, 24 Mar 2016 11:10:38 -0000

On Thu, Mar 24, 2016 at 1:20 PM, Olaf Hering <olaf@aepfle.de> wrote:
> While trying to enable a german keymap in grub2 I run into some grub2 or
> BIOS bug on my Esprimo M9400. After 'terminal_input at_keyboard' reboot
> just hangs, in grub2, Linux and Xen. Poweroff still works. In Linux the
> cursor stops blinking when the reboot is supposed to happen. In grub2
> the cursor does still blink.
>
> It looks like at_keyboard is required to get a non-US keymap in grub2.
>
> Any idea what might be the culprit, anything I can try?
>

One potential problem is that at_keyboard directly competes with BIOS
for input characters. It probably should disable BIOS keyboard
processing on i386-pc platform while is is active.

There was alternative suggestion (because at_keyboard was too
unreliable) to use extended BIOS keyboard service.

https://lists.gnu.org/archive/html/help-grub/2015-07/msg00004.html
(and thread that led to it)

... hmm ... I thought there was a followup but I cannot find it.

