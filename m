Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1as6XK-0007t7-JJ
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2016 06:36:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57409)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1as6XH-0007ny-9E
	for grub-devel@gnu.org; Mon, 18 Apr 2016 06:36:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1as6XF-00007Q-Ta
	for grub-devel@gnu.org; Mon, 18 Apr 2016 06:36:07 -0400
Received: from mail-io0-x22e.google.com ([2607:f8b0:4001:c06::22e]:33567)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1as6XF-00007M-Lb
	for grub-devel@gnu.org; Mon, 18 Apr 2016 06:36:05 -0400
Received: by mail-io0-x22e.google.com with SMTP id o126so190536188iod.0
	for <grub-devel@gnu.org>; Mon, 18 Apr 2016 03:36:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=3pr55zNRcEiHagJ78KzpGoprRVISKZGja/VrAFoGvEU=;
	b=RdC0Oa/D8+wVDf/ZU1n3v6i9yv4kFPX655AWp/2fz5D8AtvA3kKHTddbZRppKKvwxK
	3QEmLNiCSKNEp4T+ueyLFyg+klMNC4wsTR7NCra+FPXusoL1FkxCsRud2xNUsZUKp3xB
	+odUZjp2odari5w70K1vQt4WpwcEW85o0i6jgUjm8Mq6IXZUet6zaKMGHAizUcohPj+T
	lDgRdZmk+EHLtAtHEoONnT55eBFrXJmS6GzKDXmaLnsS+QshdMAE8DfN9HOmtZUMPik3
	DMXiC9ABSc7xUElrtTPL9OvClue0pt6fZCSKczqXEF1aJflWBl04EtOCEb1sqiSFOx7A
	9ibg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=3pr55zNRcEiHagJ78KzpGoprRVISKZGja/VrAFoGvEU=;
	b=Hvlg9xBKGuN1gIKWd5L7sUBmhU7kMlAJWOSZ2wXxNV1JxlHmANIlLcMfUdef6RmrLp
	Y4SLqIt0MmyjfMWanvKQ4zAcP+hnI0JMMCb0URIoUHQemxB3Aqry6wZan+A8ce6U9aL/
	6xwQCOr+xG/dB6JmiB+Ai1ew8JOTCr89SaD0C8481jwqBBx+8+DfV2miZNm70NBDkFSQ
	fell/BLrExmTz/RshxXU7GXtYnpmhWgGlsjRwuyFfKOwI1AcHQj5qP1LSf3ub4uQVXur
	ccBTm9CfA8NA3ffUziniiMAFlFtnvTMTnW4AldoIJ736vZ9bH9LyQP8n1PwfqtnhA+n6
	PSHA==
X-Gm-Message-State: AOPr4FXEAYPYs19EIOYfBmvgp6Zlg29cBs+3/4ng5h21h47HqDyBnLpiSED+tMAxY+sNApM4s+0HO0d1F1FdZA==
MIME-Version: 1.0
X-Received: by 10.107.157.203 with SMTP id g194mr40149448ioe.82.1460975765018; 
	Mon, 18 Apr 2016 03:36:05 -0700 (PDT)
Received: by 10.107.16.218 with HTTP; Mon, 18 Apr 2016 03:36:04 -0700 (PDT)
In-Reply-To: <5714B34A.6050501@akeo.ie>
References: <570A5AB8.7040901@akeo.ie>
	<CAEaD8JNm61wut+sFkc104FP0pj-Y8FVa_dzpjEgGbRikxZ6vZw@mail.gmail.com>
	<570A7632.1060209@akeo.ie>
	<CAEaD8JO2Yp3RTfNjjqReiHoi=eWxMzWG7qg9=7yBa+Ts0RtTJQ@mail.gmail.com>
	<5714B34A.6050501@akeo.ie>
Date: Mon, 18 Apr 2016 13:36:04 +0300
Message-ID: <CAA91j0XFgJ=z3z-MW0neWsdWUBozFEo+hUt5ZcxaF8+ZYj0g0Q@mail.gmail.com>
Subject: Re: [PATCH] fs: remove implicit compiler calls to memset/memcpy
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22e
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
X-List-Received-Date: Mon, 18 Apr 2016 10:36:08 -0000

On Mon, Apr 18, 2016 at 1:13 PM, Pete Batard <pete@akeo.ie> wrote:
> On 2016.04.18 07:50, Vladimir 'phcoder' Serbinenko wrote:
>>
>> You can use asm to get around msvc limitations. Sth like
>>
>> .global memcpy
>> memcpy:
>>        jmp grub_memcpy
>
>
> Yes I'm well aware I could try to create my own library (or equivalent) that
> redefines memcpy/memset, using some workaround to avoid the MSVC compiler
> error (if needed, I could create a compatible aliasing lib with gcc). But
> that's something I'd prefer to avoid because it's never that simple in the
> MSVC world, and I'm also compiling for multiple archs (x86 and ARM, possibly
> more in the future), which makes assembly workarounds an annoyance. Besides,

grub so far was relatively good at localizing platform and compiler
specific code. It sounds like something that fits well.

> I already have to patch the GRUB source anyway, with some MSVC specific
> quirks (some of which I doubt you guys would like [1]), so adding some more
> to my current patch series to remove the implicits is not exactly a big
> deal. But of course, I sure wouldn't mind minimizing the amount of code I
> need to patch to use GRUB in my scope, which is the whole point of this
> submission.
>
>> Where implicit memcpy is inserted is pretty much unpredictable
>
>
> You're missing the purpose of my request. I'm not asking the GRUB project to
> do anything about predicting where memset/memcpy are going inserted, or even
> attempt to be preemptive about that in the future. I'm simply asking it to
> address the ones that were isolated with 100% accuracy (compiler flag to
> generate assembly with source + grep on said assembly) from using the
> current GRUB source in the specific context that I have.
> There's no "predictive" component in what I am requesting here, not even an
> implied one.
>

Compilers quite likely avoid calling external functions in this case;
so it prevents optimizing code on other platforms/compilers.

> So, in case that is the crux of the issue, should this patch be integrated,
> I am not asking any GRUB contributor to try to keep conscious of or try to
> identify potential implicits as they go about modifying fs or any other
> parts of the code. It is in fact of little consequence if someone comes in
> and breaks the applied implicits removal the day after it is applied, as I
> am using GRUB as a git submodule, therefore it'll remain tied to the
> specific git rev where it isn't broken. And if I try to update the
> submodule, and identify breakage, I will of course submit a new patch to
> this list as needed.
>
>> and we're
>> not going to maintain memcpy-free environment because of this
>
>
> Again, this is not what I am asking. This is a simple "you scratch my back,
> I'll scratch yours" request, that, in a way, is pretty much akin to asking
> the GRUB project to add extra parenthesis in _very specific_ parts of
> source, to make it more palatable when these specific parts are used with
> compilers that are not officially supported by the project, and as a one-off
> thing (i.e. without asking for anyone to be tasked to maintaining that new
> parenthesis layout going forward).
>
> If you want to say: "Well, we don't official support MSVC, so we're not
> going to pick a patch that is essentially aimed at improving MSVC support,
> especially if only applies to a limited set of sources", that's fine with
> me.

Personally I would welcome any patch aimed at improving MSVC support
as long as it is not added at expense of another platforms. We do
support native grub on Windows so it is just logical to support native
Windows build environment. It is just that no current grub maintainers
is using MSVC so if you volunteer to step in it would be great.

> But please don't try to imply that the patch has a much larger scope than it
> actually does, as your justification for rejection, or that it is going to
> require any extra work/maintainance from GRUB contributors once applied.
>
> Regards,
>
> /Pete
>
> [1]
> https://github.com/pbatard/efifs/blob/master/0001-GRUB-fixes-for-MSVC-compilation-part-1.patch#L366-L410
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

