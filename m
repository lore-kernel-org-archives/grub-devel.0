Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1atF4a-0008Hq-Hd
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2016 09:55:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48946)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1atF4X-0008Bd-OO
	for grub-devel@gnu.org; Thu, 21 Apr 2016 09:55:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1atF4W-0004h6-Rj
	for grub-devel@gnu.org; Thu, 21 Apr 2016 09:55:09 -0400
Received: from mail-io0-x22d.google.com ([2607:f8b0:4001:c06::22d]:36635)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1atF4W-0004h2-MR
	for grub-devel@gnu.org; Thu, 21 Apr 2016 09:55:08 -0400
Received: by mail-io0-x22d.google.com with SMTP id u185so86532552iod.3
	for <grub-devel@gnu.org>; Thu, 21 Apr 2016 06:55:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=FRyNN6o/Rr/p5ULiE5wlJINSwEN7Oybfa1j95Pluf+g=;
	b=0huInz+H5/3vAAQV2G5rnycPfKQOdwl0fzcJ7whG4zGUm2zXbyxeSezJY6dY2ObkHB
	WYe6lJhTmHG8iQjzrUr73XQmVdVvB4f6h4B+Ki3i8fU+nnyUZpAKV1L2nkBHIXVyad8f
	c7yHflmHFNMgJMtWaXapgfSIy8pWvLorsr8cmu0oWJfhPxiv1Q9J4MFia9pjhQ8lcsp7
	cHR8xPK1QLz5/i2wc89a4D/6XkGPzEGbEJk+BJ1vAPWxznpGpvKHginTB8v8xK7JS7Vv
	WlcinW6P0BCmvMaq79uO+wG7DLosbL/vT34ylQys+j9coCG9pc2Pzl8sU5F87xNG6PNR
	me/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=FRyNN6o/Rr/p5ULiE5wlJINSwEN7Oybfa1j95Pluf+g=;
	b=ZMpBzkOmvH2ZWqcP/2+XNZCTXzafKYK4S6QHdwFZNTZmEVDenPhCMGLolvixVa6Vhh
	9LLECU0Gv9swq+dSMaP6Qebrnl0TBYn/YOSLpALdhYbmkX7SG2Ql1mIlTHlg/LmTFOTI
	jSbFvBFASuK/Etxg9HoZzDzbGQFWzvmfiMV3enhL9Rtn75eYdgw43uRE0amYmrOeU0ym
	2yxFOmXXflGa/SMuMorzP3SYy1nzWoRpeW0wAG01o5cRDvzY1Sz3FpMapHhOt1FbSJt8
	Qh+Hxpw1BUTeYMj4xlK2E2r9/3KfHy95Wb+vVEbd3hvL6iq3SvB/2MzADUKG4w3/Eg4p
	/UIQ==
X-Gm-Message-State: AOPr4FVuLFw2DbGxKcHsw1xRnGtSj54Ooq25NQyQ7kPsy2u3oRyD44VoFj3ur9tRmnPjeHiE/UrQconjo6lZcA==
MIME-Version: 1.0
X-Received: by 10.107.159.137 with SMTP id i131mr15976070ioe.29.1461246908053; 
	Thu, 21 Apr 2016 06:55:08 -0700 (PDT)
Received: by 10.107.6.145 with HTTP; Thu, 21 Apr 2016 06:55:08 -0700 (PDT)
In-Reply-To: <CACsYzEAtqRbwS-EWMzaGy1ERNBoX_sdazZXcs=x437gaK700Yw@mail.gmail.com>
References: <CACsYzEAtqRbwS-EWMzaGy1ERNBoX_sdazZXcs=x437gaK700Yw@mail.gmail.com>
Date: Thu, 21 Apr 2016 16:55:08 +0300
Message-ID: <CAA91j0U0_xiF0xQvT2C0cdqCxEE0OcAvN=h+ycrnRR=rN5tahw@mail.gmail.com>
Subject: Re: hdparm --security-unlock with password prompt
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22d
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
X-List-Received-Date: Thu, 21 Apr 2016 13:55:10 -0000

On Thu, Apr 21, 2016 at 4:48 PM, W K <wmknapik@gmail.com> wrote:
> Hi
>
> I'd like grub to prompt me for a password and unlock my hw encrypted drive.
>
> I found a few threads about it dating back a few years, even a few patches,
> but I see the functionality is not there in the most recent grub version
> from git. It seems the patch is pretty simple (e.g.
> https://www.unixadm.org/software/grub2/0999-ATA-Security-Unlock.patch).
>
> Is there a reason this was not merged ? Can I expect the functionality to be
> added in the future ?
>

Author of this patch will need to submit it here.

