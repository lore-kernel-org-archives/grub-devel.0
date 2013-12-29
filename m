Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VxFjG-0003qs-Fc
	for mharc-grub-devel@gnu.org; Sun, 29 Dec 2013 07:44:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56614)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxFj9-0003mE-5q
	for grub-devel@gnu.org; Sun, 29 Dec 2013 07:44:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxFj3-00047F-6n
	for grub-devel@gnu.org; Sun, 29 Dec 2013 07:44:19 -0500
Received: from mail-ie0-f171.google.com ([209.85.223.171]:62982)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxFj3-00047B-1q
	for grub-devel@gnu.org; Sun, 29 Dec 2013 07:44:13 -0500
Received: by mail-ie0-f171.google.com with SMTP id ar20so11210296iec.16
	for <grub-devel@gnu.org>; Sun, 29 Dec 2013 04:44:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=80QfOGUTv963eAvtlCpFX8UzG4w3DyTrSdSo4Mf5oQE=;
	b=PWkCuO7SmIVlmBHw6ipnujuRtlJcN+f+CxBLF20evlYQNYgpe9ssaOlGnfZgbOGhjg
	cY3Vi4mugTeE62jkR4l9kD/SpeJPYNegPp0OPrThxiOVEzzxp+HYf/KSArgcwnCvRDF2
	F5RwAcWSvTOiagYqEHa+JV6XNju1C8B8T9Ad25OEpuB37+kprVJ8GXg9OXMJgdUG4/el
	tHBDJ1C5DXemoiEebB1BKOKxHp6JKQI/9ya+NflvKC5yDfNj3lgUaEo1zvP0fpiZycWE
	oIWm7EHklxOTihmC5c0t2jAtWJiCH6B+dzjjvVIrIfwZX3+pBZNM3IKjISnfO1dSOmWK
	CsZQ==
X-Gm-Message-State: ALoCoQl6BSwpNcLIg4ZlMipziP3iCYxMtkpzL8QH9xPLGypOfM2QSp+zGNBbDJJdEjBoxz+7riXf
MIME-Version: 1.0
X-Received: by 10.50.227.139 with SMTP id sa11mr32966157igc.46.1388321052245; 
	Sun, 29 Dec 2013 04:44:12 -0800 (PST)
Received: by 10.64.172.133 with HTTP; Sun, 29 Dec 2013 04:44:12 -0800 (PST)
In-Reply-To: <1388294644.918.99.camel@opensuse.site>
References: <1388171255.918.80.camel@opensuse.site> <52BF0657.806@gmail.com>
	<1388252883.918.88.camel@opensuse.site>
	<1388257239.918.92.camel@opensuse.site>
	<CAF7UmSxjGcM5EQ8emMAaoQ8f_Cb7Qrf51k5vkuQzAWS0Sj8qkg@mail.gmail.com>
	<1388294644.918.99.camel@opensuse.site>
Date: Sun, 29 Dec 2013 12:44:12 +0000
Message-ID: <CAF7UmSwUcPmAfjzunGQyt6gVkoM7yfVR5Vi3QVF_EfKTu_4i1g@mail.gmail.com>
Subject: Re: aarch64: relocation 0x105 is not implemented yet.
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.171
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
X-List-Received-Date: Sun, 29 Dec 2013 12:44:25 -0000

On 29 December 2013 05:24, Andrey Borzenkov <arvidjaar@gmail.com> wrote:
> =F7 =F7=D3, 29/12/2013 =D7 01:55 +0000, Leif Lindholm =D0=C9=DB=C5=D4:
>> It shouldn't, but difficult to say without knowing more details.
>> Can you run the mkimage with -v and pinpoint the triggering module?
>
> This comes from .eh_frame section and fails for kernel.exec already.
>
> RELOCATION RECORDS FOR [.eh_frame]:
> OFFSET           TYPE              VALUE
> 000000000000001c R_AARCH64_PREL32  .text+0x0000000000009b70
> 0000000000000044 R_AARCH64_PREL32  .text+0x0000000000009b78
>
> Also there are ABS32 relocations in various .debug_* sections but I
> presume they are handled by --strip-unneeded.

Ah, yes (Fedora also saw this):
https://plus.google.com/u/0/106265217227408958782/posts/RYNT8RwFHDB

While it might be interesting to dig out what causes this toolchain differe=
nce
vs. Linaro, I am reasonably confident this relocation cannot be generated
in actual C code with -mcmodel=3Dlarge. So my suggestion would be to ignore
this relocation. Or should we explicitly strip .eh_frame?

/
    Leif

