Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ag9Wl-0002W4-25
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2016 07:22:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48186)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag9Wi-0002R8-2C
	for grub-devel@gnu.org; Wed, 16 Mar 2016 07:22:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag9Wh-0005Vg-6Q
	for grub-devel@gnu.org; Wed, 16 Mar 2016 07:22:08 -0400
Received: from mail-io0-x233.google.com ([2607:f8b0:4001:c06::233]:35504)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag9Wh-0005VU-2S
	for grub-devel@gnu.org; Wed, 16 Mar 2016 07:22:07 -0400
Received: by mail-io0-x233.google.com with SMTP id g203so55074148iof.2
	for <grub-devel@gnu.org>; Wed, 16 Mar 2016 04:22:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=nJhKjiTfMVbYBnj2l/N16PP7ics9WP8EOcwWt8c/3Vs=;
	b=U/9H5SqdgnC4YB4lucjyMyvWvQIG4SvqRRIefk/++yFgsfNDauVBcNy69ag+IqpMbY
	wchmarGqqM7JkforedggkjdL+N+DjQHL7aBhkDciHd4BVsUn5Up/FvGGT/XLe7SvM8HX
	cHCQ51SihlZNR5K2j8aUfpN/lQveywVfaM5LXWBZY3xx9sHnxbgJyfdcUAzm7TThI4Me
	d5EUmFTtnw30KidRfpXBnfZpqR6Fmvc37u2VeJzFNACD7Nlk8dcmbtvibF2OMJ00auXz
	wvXFIpbWIwoX1Yzu/W5eNWDRm0ElevAsbfFnyouLnHjwCT0yRvlFBrbLBXxZMvFEVyLs
	jcAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=nJhKjiTfMVbYBnj2l/N16PP7ics9WP8EOcwWt8c/3Vs=;
	b=Po4jP7KiWUDW+15dc6zpj3uLSOSJp5bIApGUSERKCJfD9nMboTtLWxPkFdVXMZOroG
	SaeZsWGSOe0dE6f8+PS/D0UVY/tDHudyWtKI8FLLOWTvEPT5UysxtMi2kw3I+SFps3BP
	ks8kPXi2IbJoz50sxrog9WcIttspT1ccqorWx1rzWlhC9Lf0oWwWkP60tHAszKqjGImd
	Kq9nNMW5oB2Fin8rSVxwk9wqLzq0hN0fhP2WjqnfcgRn5rM2PeKU6+3uacaMo3Gn/3Kp
	lCv+3glXIXsV8fu5+1LnazBT1dMGX0/MiNhDfpSXA9WqStg8fsCoxf0rQEi/ef2ydCJe
	kpCQ==
X-Gm-Message-State: AD7BkJKVxwB7NyrxZhDD3u0vFmYHm9OGxUoIgZBVzETjZhERfpzGKpDIa2H4wT032pwCOejJgoH1IFpZbeCFFw==
MIME-Version: 1.0
X-Received: by 10.107.148.202 with SMTP id w193mr3438048iod.82.1458127325546; 
	Wed, 16 Mar 2016 04:22:05 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Wed, 16 Mar 2016 04:22:05 -0700 (PDT)
In-Reply-To: <CAEaD8JMkJUh0-wm-X6-AQ3kQn+6cWeHKdJ3YR3pD-S_5pKuo6g@mail.gmail.com>
References: <CAA91j0XKJLbGvJ1TDSXwjGo4bRkmk9hc88M5XsqEcB+5bJ0C7Q@mail.gmail.com>
	<CAEaD8JMkJUh0-wm-X6-AQ3kQn+6cWeHKdJ3YR3pD-S_5pKuo6g@mail.gmail.com>
Date: Wed, 16 Mar 2016 14:22:05 +0300
Message-ID: <CAA91j0V0iUO=mMDa=XNV4Y53wHgsq3LDog57Ry1cVCHmNsRw2g@mail.gmail.com>
Subject: Re: binutils 2.26: PIC vs. PIE
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::233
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
X-List-Received-Date: Wed, 16 Mar 2016 11:22:09 -0000

On Wed, Mar 16, 2016 at 1:47 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
>
> On Wednesday, March 16, 2016, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>>
>> At least x86 32 bit kernel built with binutils 2.26 does not boot.
>>
>> https://bugzilla.kernel.org/show_bug.cgi?id=114671
>>
>> I have a feeling that we may be affected as well (we do build with PIC
>> and we do use self relocating image and we do not use PIE).
>
> AFAICT we explicitly use -fno-PIC and don't use self-relocatable images on
> x86. Do I miss sth?
>

No, I did :) Thanks!

> TARGET_CFLAGS="$TARGET_CFLAGS -fno-PIC"
>
>    TARGET_CFLAGS="$TARGET_CFLAGS -fno-PIC"
>
>    TARGET_CFLAGS="$TARGET_CFLAGS -fno-PIC"   TARGET_CFLAGS="$TARGET_CFLAGS
> -fno-PIC"   TARGET_CFLAGS="$TARGET_CFLAGS -fno-PIC"
> TARGET_CFLAGS="$TARGET_CFLAGS -fno-PIC"   TARGET_CFLAGS="$TARGET_CFLAGS
> -fno-PIC"   TARGET_CFLAGS="$TARGET_CFLAGS -fno-PIC"
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

