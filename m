Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1asWe0-0006Tt-Ih
	for mharc-grub-devel@gnu.org; Tue, 19 Apr 2016 10:28:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43609)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1asWdu-0006A6-8u
	for grub-devel@gnu.org; Tue, 19 Apr 2016 10:28:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1asWdk-000219-Cm
	for grub-devel@gnu.org; Tue, 19 Apr 2016 10:28:36 -0400
Received: from mail-yw0-x236.google.com ([2607:f8b0:4002:c05::236]:35783)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1asWdk-00020e-94
	for grub-devel@gnu.org; Tue, 19 Apr 2016 10:28:32 -0400
Received: by mail-yw0-x236.google.com with SMTP id g133so16673558ywb.2
	for <grub-devel@gnu.org>; Tue, 19 Apr 2016 07:28:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=Rc2k9uZYNCrP9VID0Whxap9FYGOQNkG07XJdJe+Spo0=;
	b=k7SRz7hmBhWcAmUkU2WpIiIes/nWoEuknZqAnEcplB4Gx/pdtLx3wrrvCAcGYX21Eu
	neD44MvocCVj651kGeAj1TUgTtYOlBCYxUJlxwCOPDzx2qDY5E5BsbrQZyPGQFVCVIv3
	W47Z0DKQNEZxit3XLhglk2a65g3VmeQynbRVk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=Rc2k9uZYNCrP9VID0Whxap9FYGOQNkG07XJdJe+Spo0=;
	b=AfRa5qTnH4S/l9PuHUFqv9u0+r4IzaQlMtId7DvbHo23WX6RQPli0kLVazMnCnZeBv
	G0COkuxO0llXrPylUSXLMoUwxuf3Ow/+gFY0wmX9IQ4Edxm6GlIqJqgBCZUqiYYf7FZ/
	mgjyCkGA5q2VIk0pV8HN3nez2veGIllt8FW9fygcjbQRfOj4ozHr1O8c4f7vExo/Lk2g
	b18BfGZP/TNRNnCmw3mvYn4qXQVweY9LYzINFLYyZhuObg8bofetPcsUkVex1qM41EI0
	M9FUrlwiN/vBJCPnmaCxJHfy6uWhHEcrfb34A+PEaSyPwLacL/PNhNqHvtltrZHhyq7C
	8DWg==
X-Gm-Message-State: AOPr4FUY9U8UfdddPo+/YSNHeZQj4XGuWhivcuZfBIKSaFGfhu/WYQtVPYZqpJtycMRBbuquitUYeTXg3pwWRoep
MIME-Version: 1.0
X-Received: by 10.13.205.69 with SMTP id p66mr1467211ywd.255.1461076111498;
	Tue, 19 Apr 2016 07:28:31 -0700 (PDT)
Received: by 10.129.129.195 with HTTP; Tue, 19 Apr 2016 07:28:31 -0700 (PDT)
In-Reply-To: <CALrw=nFvZQsjiCZiVZt=RPw8iUtuteexVLXGErayuZ_1HUUgMQ@mail.gmail.com>
References: <C91F0381-2C9A-4A8A-AEE4-4743F238D34B@cloudflare.com>
	<56FB59AD.9020804@gmail.com>
	<CALrw=nG2FmniQUb4hWG6g-O8rz_O5xsnBMYeMbV3RzTzvNooDg@mail.gmail.com>
	<CAA91j0XHd4LAd3u=OYTK8Q=aHY4UBgLbKv75G87zaNMGc7ChQg@mail.gmail.com>
	<C8482B7F-BC89-4927-A6F0-DE059B210638@cloudflare.com>
	<570884B6.2000302@gmail.com>
	<CALrw=nFvZQsjiCZiVZt=RPw8iUtuteexVLXGErayuZ_1HUUgMQ@mail.gmail.com>
Date: Tue, 19 Apr 2016 15:28:31 +0100
Message-ID: <CALrw=nHq+2kova4Lt+MawyF4+iaVHh4syVVYjkZgvNwweLpZ8Q@mail.gmail.com>
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
From: Ignat Korchagin <ignat@cloudflare.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::236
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
X-List-Received-Date: Tue, 19 Apr 2016 14:28:45 -0000

Was preparing test data for the above patch. I wanted to reuse files
and keys in tests/file_filter. There are two files: keys and keys.pub.
I assumed first one is private key, while the other one is public.
However, it seems that keys is public as well. Is the test private key
for this public key available?

On Sun, Apr 10, 2016 at 7:34 PM, Ignat Korchagin <ignat@cloudflare.com> wrote:
>> TBH I still think that simply setting READBUF_SIZE to 64K is the simplest solution.
>
> I would agree, but I was just a little concerned about allocating
> large buffer. I'm not sure whether GRUB is considered to be able to
> run on very resource constrained environments and it seemed that
> per-subpacket allocation is better. But if you are sure it is OK for
> 64K buffer I can rewrite the code to allocate it once before using it.
>
>> Just sign files and send new signatures and keys, I will commit them.
>
> Will send with updated patch.
>
>> This does more than just searching for keyid, it also hashes content, so name is misleading.
>
> Any suggestions?
>
>> So you allocate full subpacket length anyway. Why not set READBUF_SIZE to max size then from the very start?
>
> See the comment about large buffer. This does per-subpacket
> allocation, which should be less then overall subpacket length.

