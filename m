Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YIibZ-0001xS-Al
	for mharc-grub-devel@gnu.org; Tue, 03 Feb 2015 13:53:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36273)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YIibX-0001uo-AW
	for grub-devel@gnu.org; Tue, 03 Feb 2015 13:53:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YIibW-0000Sg-3v
	for grub-devel@gnu.org; Tue, 03 Feb 2015 13:53:43 -0500
Received: from mail-pa0-x22a.google.com ([2607:f8b0:400e:c03::22a]:55925)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YIibV-0000S3-TS
	for grub-devel@gnu.org; Tue, 03 Feb 2015 13:53:42 -0500
Received: by mail-pa0-f42.google.com with SMTP id bj1so99717646pad.1
	for <grub-devel@gnu.org>; Tue, 03 Feb 2015 10:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=UlyfCHZR6NERoxWAoIBBIXTfTqMzlsaq/mtfCzn0Z2M=;
	b=YZTAXvCi5PNlaWbET5wD0ffH0HjwhzC9pjRbywCeB0GihviNX3loMGKcz5AezK72sH
	mx3XWGDjaBXPvXAie1jCi6XyM8mQU+YfKv4JR78s+c/s/Je1JA/CJWpW6HY6G3Kyl7J9
	5kCwQyA61kwFv6Gmdo2dLLHHliNwv8cdf0RELmmPyuQpZISl7TbLqO4GSF/U3phoOQXm
	2r0GbLGSI9uQe1+m9PblFcBNfYHtr8UAwbDTQy8kLVUsGLCCH/aQJdDYs54ezem8yHZu
	+S3XHi7aeAhQRS/upeItbzxckHjR/EQda0sVbPyUHq1xzyzn7H62fSZs2wn9C3rW+a1t
	gP6A==
MIME-Version: 1.0
X-Received: by 10.68.226.69 with SMTP id rq5mr40425147pbc.116.1422989620888;
	Tue, 03 Feb 2015 10:53:40 -0800 (PST)
Received: by 10.70.88.35 with HTTP; Tue, 3 Feb 2015 10:53:40 -0800 (PST)
In-Reply-To: <20150202224855.GT4278@bivouac.eciton.net>
References: <87r3u92hln.fsf@gmail.com>
	<20150202200657.GS4278@bivouac.eciton.net>
	<CAEvUa7kneeNQgn9SiJmhOG-mO3Dx+Esnnj1BPfA5cw3rLUVL7A@mail.gmail.com>
	<20150202224855.GT4278@bivouac.eciton.net>
Date: Tue, 3 Feb 2015 13:53:40 -0500
Message-ID: <CAEvUa7k7=vkE-Cvo8p1CitYJtYbCOC1NrzHDgOLZaMK7je7Vbg@mail.gmail.com>
Subject: Re: [PATCH] Add a module for retrieving SMBIOS information
From: David Michael <fedora.dm0@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c03::22a
Cc: Andrei Borzenkov <arvidjaar@gmail.com>, Rajat Jain <rajatjain@juniper.net>,
	Stu Grossman <grossman@juniper.net>,
	Raghuraman Thirumalairajan <rthirumal@juniper.net>,
	Sanjay Jain <sanjayj@juniper.net>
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
X-List-Received-Date: Tue, 03 Feb 2015 18:53:44 -0000

On Mon, Feb 2, 2015 at 5:48 PM, Leif Lindholm <leif.lindholm@linaro.org> wrote:
> On Mon, Feb 02, 2015 at 05:01:32PM -0500, David Michael wrote:
>> >> There was some interest on help-grub about supporting SMBIOS access
>> >> upstream.  I've updated the module I wrote a while ago to work with
>> >> current GRUB and added documentation.  Is this acceptable to be applied?
>> >> Are there any comments or suggestions for improvement?
>> >
>> > Any particular reason for making it x86-only?
>> > Since the code correctly does _not_ scan memory for the tables on any
>> > EFI system, this should work without modification on arm/arm64 too.
>>
>> It's marked as x86-only mostly because that's all I've tried, and I
>> didn't want to accidentally break builds for other configurations.  I
>> don't have any ARM hardware for testing the module.  Maybe an emulator
>> would suffice; I'll have to look into it.
>>
>> Are you able to try the module with an ARM system?  I'd be happy to
>> update the patch with your suggested changes if it works.
>
> I have a software model with some dummy tables, and with one
> modification (below - one I think will be necessary for amd64 too),
> the command seems to be functional.

Okay, thanks, I'll send an updated patch in the near future with your
suggested changes.

> I'm hoping we'll get around to implementing SMBIOS support for arm64
> QEMU shortly, so that these things will be easier for others to
> test. Or if you'd be interested, I could show you how to test it on
> the ARM Foundation Model.

I can check out the ARM Foundation Model until QEMU is ready.  I
haven't used it before, so if you've already got a working setup, I'd
be interested in seeing your testing instructions to get started.

Thanks.

David

