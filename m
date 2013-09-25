Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VOqcN-0003zO-3c
	for mharc-grub-devel@gnu.org; Wed, 25 Sep 2013 11:03:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58119)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VOqcG-0003z6-UL
	for grub-devel@gnu.org; Wed, 25 Sep 2013 11:03:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VOqcC-0007ZH-8t
	for grub-devel@gnu.org; Wed, 25 Sep 2013 11:03:00 -0400
Received: from mail-ie0-x232.google.com ([2607:f8b0:4001:c03::232]:37637)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VOqcC-0007Z7-4E
	for grub-devel@gnu.org; Wed, 25 Sep 2013 11:02:56 -0400
Received: by mail-ie0-f178.google.com with SMTP id to1so10826827ieb.37
	for <grub-devel@gnu.org>; Wed, 25 Sep 2013 08:02:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=zTg6DUXmwU04JrX9ce4x/5E5DOFMZ/jEK63iL66c+sE=;
	b=gl25jlNHZQrY5CIzP3erMYDl4FWoTFwzDdV7nankgT34RrfnmtGwbYL+XcEYg+iU5t
	vK0d6OsTBW3jtwGFAfF6GG6BD8gv7r8CDglhYMwuuzpe2oSXKkIn8QI3o01fU0AelLXj
	9QKJijmR//kZDJpjXbKPamf65dWXIATJBZEE5M7AuVnZyl2vfroT95TIFZJ0RzA8qYcy
	GKWp/vIljQSxCCGEUE9l9o4Kh+J2f6rjW2dGqPPwcd2+tqwvSMjprAIsikqRgPlDDHni
	z1m+b8f0YvHwnKUS9BWr+TstvKJQ/KkVLablmNKaK7ayQ/hqGytYjfpyMCq5Uy2nnvAC
	3LTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=zTg6DUXmwU04JrX9ce4x/5E5DOFMZ/jEK63iL66c+sE=;
	b=SIYzDIOQ0AhmqPsIkSrd/F2h5fhbCepDDscGR7a5iJgwqKV8OtS6NPk6e3KGOImQjE
	A+Aw5u8g5/OC7CmasOP/MzZJaabw2eL4fa6HQmmDorXdnA9goeGxsLuXoC+rk1Ojp987
	ACTW+ARuPA6hFHa44PIi/fLQJphd03rCAUGUrLTyRYL209lpKMJL9Sc4cdgTOaPIuqvf
	y8Rixuu/fSSvokzJwIU6rXx20K4UA5iXGbKdxWLQOly/GczNbKFN9oC6aWHp3Zst0id3
	DsppXP4TvdBH+kVbH+Eo18ip0Xebeg5dG9aRJw5qJ7w0kkgTwB2Eo2i4cd1udmXi+lHB
	SSBA==
X-Gm-Message-State: ALoCoQnSkMxijSsMZCdz7eMRqwQX19z0QZvgG9V14KEbextMLhYgLldYQ2Bzd/MC98jKg22dTUQccp/ceL3ZISzQzSCQV8WHMdDw3W9r4uZcXrCYUNKR1ZhfC4y3E7Ghgdy2jKxaG4/DgybNVmh1BjCMEClTNiK6YgvPgzoTRVzQUhuvdTA5KeGyKhYTZblhLqcdy/TwmSxA
MIME-Version: 1.0
X-Received: by 10.43.57.7 with SMTP id we7mr563763icb.105.1380121375121; Wed,
	25 Sep 2013 08:02:55 -0700 (PDT)
Received: by 10.64.232.9 with HTTP; Wed, 25 Sep 2013 08:02:54 -0700 (PDT)
In-Reply-To: <20130925101100.216ec77c@opensuse.site>
References: <1380074432-27299-1-git-send-email-jonmccune@google.com>
	<1380074432-27299-2-git-send-email-jonmccune@google.com>
	<20130925101100.216ec77c@opensuse.site>
Date: Wed, 25 Sep 2013 08:02:54 -0700
Message-ID: <CADtfRCW_QAi2vTf9OFsGJc-OM7O=ky1uOin0Okrnq53foXcY7w@mail.gmail.com>
Subject: Re: [PATCH v4 1/4] style: indent --no-tabs --gnu-style
	grub-core/commands/loadenv.c
From: Jonathan McCune <jonmccune@google.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=bcaec51a834e4fc22304e7368c38
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::232
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 25 Sep 2013 15:03:05 -0000

--bcaec51a834e4fc22304e7368c38
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Okay, I'll drop the whitespace fixes for now.

-Jon



On Tue, Sep 24, 2013 at 11:11 PM, Andrey Borzenkov <arvidjaar@gmail.com>wro=
te:

> =D0=92 Tue, 24 Sep 2013 19:00:29 -0700
> Jon McCune <jonmccune@google.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > Added the option --no-tabs after observing that 'indent' did not
> > result in consistent tab usage.
> >
>
> How does it belong to this patch series? If you want to send whitespace
> fixes, send them as separate patch. It sure does not affect
> whitelisting implementation, right? :)
>

--bcaec51a834e4fc22304e7368c38
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Okay, I&#39;ll drop the whitespace fixes for now.<div><br>=
</div><div>-Jon</div><div><br></div></div><div class=3D"gmail_extra"><br><b=
r><div class=3D"gmail_quote">On Tue, Sep 24, 2013 at 11:11 PM, Andrey Borze=
nkov <span dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D=
"_blank">arvidjaar@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">=D0=92 Tue, 24 Sep 2013 19:00:29 -0700<br>
Jon McCune &lt;<a href=3D"mailto:jonmccune@google.com">jonmccune@google.com=
</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<div class=3D"im"><br>
&gt; Added the option --no-tabs after observing that &#39;indent&#39; did n=
ot<br>
&gt; result in consistent tab usage.<br>
&gt;<br>
<br>
</div>How does it belong to this patch series? If you want to send whitespa=
ce<br>
fixes, send them as separate patch. It sure does not affect<br>
whitelisting implementation, right? :)<br>
</blockquote></div><br></div>

--bcaec51a834e4fc22304e7368c38--

