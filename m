Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1clHuH-00025W-Su
	for mharc-grub-devel@gnu.org; Tue, 07 Mar 2017 11:24:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59705)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1clHuA-0001yI-BO
	for grub-devel@gnu.org; Tue, 07 Mar 2017 11:24:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1clHu9-0007MY-2e
	for grub-devel@gnu.org; Tue, 07 Mar 2017 11:24:06 -0500
Received: from mail-ua0-x241.google.com ([2607:f8b0:400c:c08::241]:36279)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1clHu8-0007JI-Sc
	for grub-devel@gnu.org; Tue, 07 Mar 2017 11:24:04 -0500
Received: by mail-ua0-x241.google.com with SMTP id y16so1371575uay.3
	for <grub-devel@gnu.org>; Tue, 07 Mar 2017 08:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=EaWoQZj49fbgOAcp8sIJzXcaVP4ngz8apS3SCzw1Er4=;
	b=bFCeka9sj8SJ2gDDvIhue8t2ORVI+m6O03dhySxyeyfL6x3NQYFswOZQ0hgvojlRkG
	D+SaHbygDsAzYrzploVJjZUaEqiSYxsHSNYSCQiZ0M10pkIto/1UBdxNETMTTUFGgF65
	NsoUBJfXMqT0Emvjl9WzBhsvUyRDh5sgxoL4LKfhhMKd72sEMr5jNz8x4BmfazGyDo76
	PshoXQcxHP4EiZ2nXZuqmgBUUilzg8SOOIF6wR2wDno5JKKecYmuN9TrD3u2UL/y1it+
	3v7JHPQoETfRwXK1RPDUAMjKZDnZnCDhwxCiVbCvZK/dYkKimpzknMImztTHXjWyxdKP
	0K5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=EaWoQZj49fbgOAcp8sIJzXcaVP4ngz8apS3SCzw1Er4=;
	b=Mw2Gte8/+49ziF3thiU2dYvTdxQ6Et534XzBBzmF78uP0KnvcHy/ewf5DHfhyN7NP+
	OAaOIYZ5kDKZA1jrIII42Ya8tzC6V5fppc4/ow/y8cUH/wIL2e/1+ZckW9hWVBpsQTc5
	FVwee37dnvRy8JUYGPiKk8NACDmdQyGEMTeyB+8o8/pdN+FZD7w1D3d1OpYn4KU3nC/4
	odOkVPaoNt9ZNDCd7MmT/ItCKg8e6/7RtcV9DyokNRjkGOFZoy5wTXmc0lEyjsarOGWS
	pRKqkr0iSBmJp7gYh4RJxyzHuxvqXxXFjWhQvKqho4aUTxla9EGHh9W4c3W/N9DmVqIj
	gtnA==
X-Gm-Message-State: AMke39mRNErZ0BwrXxrUc1eROO8UOGOue/vO59ab0qgDY+bsOx6S/YmPjg3duu+GmbwRE7Tu2MtQHtDCHcx7Wg==
X-Received: by 10.37.162.67 with SMTP id b61mr369879ybi.123.1488903842647;
	Tue, 07 Mar 2017 08:24:02 -0800 (PST)
MIME-Version: 1.0
References: <E2038AA59DBA7C47A3E5F307432A734C3180A89E@DGGEMA505-MBS.china.huawei.com>
	<0F096E795C1FFC47A7AE6BB0F7A9C1764BDD05B1@nkgeml513-mbs.china.huawei.com>
	<20170307155811.GM16034@bivouac.eciton.net>
In-Reply-To: <20170307155811.GM16034@bivouac.eciton.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 07 Mar 2017 16:23:49 +0000
Message-ID: <CAEaD8JN9Dw=fyu+DiHytv+Z_BZApdox9B7YiKKvZAEKdTCHnfA@mail.gmail.com>
Subject: Re: Grub2: add UEFI support for accessing memory address above 4GB.
To: The development of GRUB 2 <grub-devel@gnu.org>
Cc: yanjianlong <yanjianlong@huawei.com>
Content-Type: multipart/alternative; boundary=94eb2c1a0186a554bb054a267034
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::241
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
X-List-Received-Date: Tue, 07 Mar 2017 16:24:12 -0000

--94eb2c1a0186a554bb054a267034
Content-Type: text/plain; charset=UTF-8

On Tue, Mar 7, 2017, 08:15 Leif Lindholm <leif.lindholm@linaro.org> wrote:

> On Tue, Mar 07, 2017 at 01:55:01AM +0000, Yufuping wrote:
> > Who can add the new feature for grub2:
> > Add UEFI support for accessing memory address above 4GB.
>
> Presumably you mean for x86_64?
> Since GRUB supports all 5 architectures currently supported by the
> UEFI specification, 3 of which are 64-bit, it is useful to be a bit
> more precise.
>
> > When using grub2 as PXE downloading engine, grub2 can get initrd
> > file from network and put it to memory above 4GB.
>
I'd like to know more about the usecase. Generally you should avoid
downloading or loading too large files in bootloader. I.a. TFTP protocol
has problems with files over about 100MIB. Generally you should download
only kernel + initrd and rest of the system should be on iSCSI or NFS.

>
> I can think of nothing particularly related to PXE here.
> The x86_64 port currently sets GRUB_EFI_MAX_USABLE_ADDRESS to
> 0xffffffff or 0x7fffffff, depending on toolchain configuration.
>
> ARM64 sets it to 0xffffffffffffULL, and that works fine.
>
> I seem to recall that the x86_64 port was being restricted due to
> known bad firmware encountered in the past. It could be that it would
> be worth adding an option to configure for enabling access to higher
> addresses, alternatively for retaining compatibility with the broken
> systems.
>
I'm opposed to a config option for this. We don't want to have several
variants of grub binaries for the same platform. If we want to support
>4GiB memory we should detect the buggy firmware on runtime. It's pretty
easy: buggy firmware didn't map memory above 4GiB. We can then either avoid
memory above 4GiB or map it ourselves.

>
> > The feature should support UEFI BIOS boot mode.
>
> I do not understand this statement.
>
> /
>     Leif
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c1a0186a554bb054a267034
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, Mar 7, 2017, 08=
:15 Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org">leif.lind=
holm@linaro.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On T=
ue, Mar 07, 2017 at 01:55:01AM +0000, Yufuping wrote:<br class=3D"gmail_msg=
">
&gt; Who can add the new feature for grub2:<br class=3D"gmail_msg">
&gt; Add UEFI support for accessing memory address above 4GB.<br class=3D"g=
mail_msg">
<br class=3D"gmail_msg">
Presumably you mean for x86_64?<br class=3D"gmail_msg">
Since GRUB supports all 5 architectures currently supported by the<br class=
=3D"gmail_msg">
UEFI specification, 3 of which are 64-bit, it is useful to be a bit<br clas=
s=3D"gmail_msg">
more precise.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
&gt; When using grub2 as PXE downloading engine, grub2 can get initrd<br cl=
ass=3D"gmail_msg">
&gt; file from network and put it to memory above 4GB.<br class=3D"gmail_ms=
g"></blockquote></div><div>I&#39;d like to know more about the usecase. Gen=
erally you should avoid downloading or loading too large files in bootloade=
r. I.a. TFTP protocol has problems with files over about 100MIB. Generally =
you should download only kernel + initrd and rest of the system should be o=
n iSCSI or NFS.</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex">
<br class=3D"gmail_msg">
I can think of nothing particularly related to PXE here.<br class=3D"gmail_=
msg">
The x86_64 port currently sets GRUB_EFI_MAX_USABLE_ADDRESS to<br class=3D"g=
mail_msg">
0xffffffff or 0x7fffffff, depending on toolchain configuration.<br class=3D=
"gmail_msg">
<br class=3D"gmail_msg">
ARM64 sets it to 0xffffffffffffULL, and that works fine.<br class=3D"gmail_=
msg">
<br class=3D"gmail_msg">
I seem to recall that the x86_64 port was being restricted due to<br class=
=3D"gmail_msg">
known bad firmware encountered in the past. It could be that it would<br cl=
ass=3D"gmail_msg">
be worth adding an option to configure for enabling access to higher<br cla=
ss=3D"gmail_msg">
addresses, alternatively for retaining compatibility with the broken<br cla=
ss=3D"gmail_msg">
systems.<br class=3D"gmail_msg"></blockquote></div><div>I&#39;m opposed to =
a config option for this. We don&#39;t want to have several variants of gru=
b binaries for the same platform. If we want to support &gt;4GiB memory we =
should detect the buggy firmware on runtime. It&#39;s pretty easy: buggy fi=
rmware didn&#39;t map memory above 4GiB. We can then either avoid memory ab=
ove 4GiB or map it ourselves.</div><div class=3D"gmail_quote"><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">
<br class=3D"gmail_msg">
&gt; The feature should support UEFI BIOS boot mode.<br class=3D"gmail_msg"=
>
<br class=3D"gmail_msg">
I do not understand this statement.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
/<br class=3D"gmail_msg">
=C2=A0 =C2=A0 Leif<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--94eb2c1a0186a554bb054a267034--

