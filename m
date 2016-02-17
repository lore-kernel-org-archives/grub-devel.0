Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aW8Z0-0006s9-Bt
	for mharc-grub-devel@gnu.org; Wed, 17 Feb 2016 15:19:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58384)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amdunn@google.com>) id 1aW8Yx-0006r3-Ta
	for grub-devel@gnu.org; Wed, 17 Feb 2016 15:19:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <amdunn@google.com>) id 1aW8Yw-0003ob-C2
	for grub-devel@gnu.org; Wed, 17 Feb 2016 15:19:03 -0500
Received: from mail-vk0-x22f.google.com ([2607:f8b0:400c:c05::22f]:34590)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amdunn@google.com>) id 1aW8Yw-0003oW-4f
	for grub-devel@gnu.org; Wed, 17 Feb 2016 15:19:02 -0500
Received: by mail-vk0-x22f.google.com with SMTP id e185so25344828vkb.1
	for <grub-devel@gnu.org>; Wed, 17 Feb 2016 12:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=KK8KcghC7FxA+532rJhev8DFBCNHI6spfq+jv86U9Ts=;
	b=bkHVACl99Cl3oVDMkgnzT8Gfu089PhAwwpdlST7qvmK1nAFHoSAn3Mz7cnFda8IGys
	LM0UWA50CiiHRQgFpN0p1llYUQnx3jCAOYDtjmtr2JyvgPVU+yZoveFEOamCtsUlLbBo
	UsbU7VTa4RYlZMDn1bTIiEk3FzNokg26wd3jbXl/8KtrJ32PXkyvuhfv4xcglPgbICyh
	L6MD+mQ6WVrW+Mzyq+yy8E0chnO6IPp1zGHQPROxbQo3BA/ptfnNx1nNF6SZdU8+HUMC
	33AusCJgK/Bmvd+WrTxWsZWMkr+9bvD88tSJLg8UGgGaUVx1SgJpa4sMs8Wm4kcUjHG6
	dAug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=KK8KcghC7FxA+532rJhev8DFBCNHI6spfq+jv86U9Ts=;
	b=Lo6522FMsPkjjuYsYavENXLRhlmSpE1JgBWe+XikvZJbHhUeOVGcWUNyqn8Pp9zdTG
	2Vv9ttrE08IP/pDzAy3O761Sut772tfsUVHMiZ276hLDirqyLvPciP+2XU7C4kyweOaB
	n11D8CUghu1k/UhgWKrl3DnblezQcLR0O12qvxyH88IhwPxEfXNk/WrAzlS+TUIlIWYo
	gcGvy+or9wU4o9xaHDIJBJ2IVxS9Y6RHgdLw0P32OPA3yswu3OBs+9ZXSiaWc5lwmzVj
	6ngvGbMUg5+/GrU/UAl/LK43wHTv04ZogAZXEILgu3CYV4hkIlI9IhmvDuIE2hxgjZTy
	6k6w==
X-Gm-Message-State: AG10YOSqV+3/ogTZVwvxgrP19vek2lpJS+3v69k1j5pPeLIneLtoh29BO56cdJZC1tcuIxjpnEdsVQa7NUIIoy3z
MIME-Version: 1.0
X-Received: by 10.31.52.147 with SMTP id b141mr3001704vka.82.1455740341541;
	Wed, 17 Feb 2016 12:19:01 -0800 (PST)
Received: by 10.31.33.151 with HTTP; Wed, 17 Feb 2016 12:19:01 -0800 (PST)
In-Reply-To: <56C4A305.8010206@gmail.com>
References: <CALKzxMRzdJuZj6vkTOJ_kh=M5dqTrQ2ocufx4kGaJsec573gTA@mail.gmail.com>
	<56C4A305.8010206@gmail.com>
Date: Wed, 17 Feb 2016 12:19:01 -0800
Message-ID: <CALKzxMSMG2tA8TTSrWMnV0jEj65Oxhh1cL8S7ZOfp=+6wHfMKg@mail.gmail.com>
Subject: Re: Behavior of file test operations on symlinks
From: Alan Dunn <amdunn@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1143f846f1a500052bfcf5ea
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22f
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
X-List-Received-Date: Wed, 17 Feb 2016 20:19:05 -0000

--001a1143f846f1a500052bfcf5ea
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, Feb 17, 2016 at 8:42 AM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> 17.02.2016 03:34, Alan Dunn =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > Hi folks,
> >
> > Apologies if the following has already come up on this list; I looked f=
or
> > it and could not find any mention of it.
> >
> > I noticed that in a GRUB script "[ -f <dangling symlink path> ]"
> evaluates
> > to true.  This is unlike the behavior of the "test" binary, in which it
> > returns false: most file test operations dereference their symlinks
> > recursively (i.e., strace on Linux reveals they use stat, which does
> > this).  By contrast, "[ -s <dangling symlink path> ]" evaluates to fals=
e,
> > which seems inconsistent since if the file exists by -f, then it seems
> like
> > -f is referring to the symlink itself, which has non-zero file size.
> >
>
> It looks rather side effect of implementation which looks for directory
> entry.
>
> It is straightforward to fix it by just trying to grub_file_open() which
> fails in this case. But the interesting question is semantic of both
> tests with mandatory signature checking in place. I.e. if signature for
> a file is invalid, should "test -s" and "test -f" still report true? I
> suppose yes, because file still exists.
>
> > I was curious whether there is some motivation with respect to any
> > deviations that GRUB has in interpreting file test operations in
> comparison
> > to the "test" binary, or whether this is considered a bug/thing that
> should
> > be improved in the documentation.  The GRUB manual (
> > http://git.savannah.gnu.org/cgit/grub.git/tree/docs/grub.texi) only
> > indicates that -f tests whether the "file exists and is not a directory=
"
>
> Well, current behavior is compliant with this description (symlink does
> exist and it is not directory), it is just not very useful in practice.
> Actually implementing "test -h" is pretty trivial.
>
> > without specifying the symlink behavior (unlike "man test").
> >
>
> I vote for changing it to follow symlink. Anyone has argument to keep
> current behavior?
>

If I were going to design GRUB's behavior, I would make all file-related
tests that GRUB implements (-d, -e, -f, -s, -nt, -ot) follow symlinks, like
test in coreutils does, for consistency.  If that sounds reasonable to the
list, I'm happy to try to produce such a patch.  Offhand, it seems like the
basic strategy would be to modify get_fileinfo (in
grub-core/commands/test.c) to follow symlinks.


> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1143f846f1a500052bfcf5ea
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On W=
ed, Feb 17, 2016 at 8:42 AM, Andrei Borzenkov <span dir=3D"ltr">&lt;<a href=
=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&g=
t;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex">17.02.2016 03:34, Alan D=
unn =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<span>&gt; Hi folks,<br>
&gt;<br>
&gt; Apologies if the following has already come up on this list; I looked =
for<br>
&gt; it and could not find any mention of it.<br>
&gt;<br>
&gt; I noticed that in a GRUB script &quot;[ -f &lt;dangling symlink path&g=
t; ]&quot; evaluates<br>
&gt; to true.=C2=A0 This is unlike the behavior of the &quot;test&quot; bin=
ary, in which it<br>
&gt; returns false: most file test operations dereference their symlinks<br=
>
&gt; recursively (i.e., strace on Linux reveals they use stat, which does<b=
r>
&gt; this).=C2=A0 By contrast, &quot;[ -s &lt;dangling symlink path&gt; ]&q=
uot; evaluates to false,<br>
&gt; which seems inconsistent since if the file exists by -f, then it seems=
 like<br>
&gt; -f is referring to the symlink itself, which has non-zero file size.<b=
r>
&gt;<br>
<br>
</span>It looks rather side effect of implementation which looks for direct=
ory<br>
entry.<br>
<br>
It is straightforward to fix it by just trying to grub_file_open() which<br=
>
fails in this case. But the interesting question is semantic of both<br>
tests with mandatory signature checking in place. I.e. if signature for<br>
a file is invalid, should &quot;test -s&quot; and &quot;test -f&quot; still=
 report true? I<br>
suppose yes, because file still exists.<br>
<span><br>
&gt; I was curious whether there is some motivation with respect to any<br>
&gt; deviations that GRUB has in interpreting file test operations in compa=
rison<br>
&gt; to the &quot;test&quot; binary, or whether this is considered a bug/th=
ing that should<br>
&gt; be improved in the documentation.=C2=A0 The GRUB manual (<br>
&gt; <a href=3D"http://git.savannah.gnu.org/cgit/grub.git/tree/docs/grub.te=
xi" rel=3D"noreferrer" target=3D"_blank">http://git.savannah.gnu.org/cgit/g=
rub.git/tree/docs/grub.texi</a>) only<br>
&gt; indicates that -f tests whether the &quot;file exists and is not a dir=
ectory&quot;<br>
<br>
</span>Well, current behavior is compliant with this description (symlink d=
oes<br>
exist and it is not directory), it is just not very useful in practice.<br>
Actually implementing &quot;test -h&quot; is pretty trivial.<br>
<span><br>
&gt; without specifying the symlink behavior (unlike &quot;man test&quot;).=
<br>
&gt;<br>
<br>
</span>I vote for changing it to follow symlink. Anyone has argument to kee=
p<br>
current behavior?<br></blockquote><div><br></div><div>If I were going to de=
sign GRUB&#39;s behavior, I would make all file-related tests that GRUB imp=
lements (-d, -e, -f, -s, -nt, -ot) follow symlinks, like test in coreutils =
does, for consistency.=C2=A0 If that sounds reasonable to the list, I&#39;m=
 happy to try to produce such a patch.=C2=A0 Offhand, it seems like the bas=
ic strategy would be to modify get_fileinfo (in grub-core/commands/test.c) =
to follow symlinks.</div><div><br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div><br></div></div>

--001a1143f846f1a500052bfcf5ea--

