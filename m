Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YFlL1-0003z4-P6
	for mharc-grub-devel@gnu.org; Mon, 26 Jan 2015 10:12:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36122)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YFlKy-0003tb-A3
	for grub-devel@gnu.org; Mon, 26 Jan 2015 10:12:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YFlKu-0002vO-8a
	for grub-devel@gnu.org; Mon, 26 Jan 2015 10:12:24 -0500
Received: from mail-qa0-x232.google.com ([2607:f8b0:400d:c00::232]:41900)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YFlKu-0002v2-5F
	for grub-devel@gnu.org; Mon, 26 Jan 2015 10:12:20 -0500
Received: by mail-qa0-f50.google.com with SMTP id k15so7082850qaq.9
	for <grub-devel@gnu.org>; Mon, 26 Jan 2015 07:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=GpSNaWR3uO6Wi05odTAmF16e+oSR96t1kHBKPEHjguM=;
	b=HFVduNQ8IjOJ6vlsxnjLT4I5loVkMcCWWk+XYMjTEfURT5RlgRkqBIz/glmmNSiOgN
	JUqutocR6YK3n5VqUs8q7HE5mWmLXYsEaVyYrUWTiISIlh4X9GOJh9KfC6Jhh4aAisse
	dL/MLUmzj9yIBC4rqX9B232YV0ufqzT+pnME2X9c87ebsv6MZkPbRqdZRiWB0pVeFVUI
	XYTR/MPZhs6W57FStTN1qNoFP7tn8iAHQsSTnAZItsIn13ium1w+LVaAh3HLTHcanLdO
	nWxWUqkVyEhQekeFpBzhgAu7x91JpN4HM0Hra8qIrRa00zplEo0NFENI4eZUT2UJ2Xac
	AN0A==
MIME-Version: 1.0
X-Received: by 10.224.16.131 with SMTP id o3mr36751736qaa.31.1422285139788;
	Mon, 26 Jan 2015 07:12:19 -0800 (PST)
Received: by 10.140.142.206 with HTTP; Mon, 26 Jan 2015 07:12:19 -0800 (PST)
In-Reply-To: <54C65779.3070500@gmail.com>
References: <CAA91j0WwdvBfzPGvh3ioycGC9SqVShtinkd26xMN7mZ_WAdnFQ@mail.gmail.com>
	<54C65779.3070500@gmail.com>
Date: Mon, 26 Jan 2015 18:12:19 +0300
Message-ID: <CAA91j0WFSjQiZ+W5vbv_JH39Qg92SRGdvR4m3eyWOsKdwtKOAA@mail.gmail.com>
Subject: Re: configure.ac: Always add -D_FILE_OFFSET_BITS=64.
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::232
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
X-List-Received-Date: Mon, 26 Jan 2015 15:12:25 -0000

On Mon, Jan 26, 2015 at 6:04 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 26.01.2015 12:29, Andrei Borzenkov wrote:
>>> +CPPFLAGS=3D"$CPPFLAGS -D_FILE_OFFSET_BITS=3D64"
>>> +HOST_CPPFLAGS=3D"$HOST_CPPFLAGS -D_FILE_OFFSET_BITS=3D64"
>>
>>
>> We already have them unconditionally in config.h. This is confusing;
>> may be remove them from this file. OTOH we have AC_LARGEFILES that is
>> expected to figure out proper options (although I believe for now
>> there is just one system that needs it).
>>
> Do you mean AC_SYS_LARGEFILE ? Does it actually work?

It apparently works for other projects ...

>                                                                          =
               How exactly does
> it make its way to HOST_CPPFLAGS?

It does not, that is my point. We uncoditionally force both known
knobs statically in config.h. I'm fine with forcing it in configure
(then at least check for sizeof(off_t) will match what we have at
compilation time) but then they must be removed from config.h.

But yes, for now AC_SYS_LARGEFILE is pretty much useless here.

>>
>> This all looks rather messy.
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

