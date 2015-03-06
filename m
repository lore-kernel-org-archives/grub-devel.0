Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YTzmN-0001Nv-BW
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2015 16:27:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56096)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1YTzmL-0001Nc-0r
	for grub-devel@gnu.org; Fri, 06 Mar 2015 16:27:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1YTzmJ-0006sb-4d
	for grub-devel@gnu.org; Fri, 06 Mar 2015 16:27:28 -0500
Received: from mail-ie0-x232.google.com ([2607:f8b0:4001:c03::232]:44505)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1YTzmI-0006ru-Uq
	for grub-devel@gnu.org; Fri, 06 Mar 2015 16:27:27 -0500
Received: by iecar1 with SMTP id ar1so88960969iec.11
	for <grub-devel@gnu.org>; Fri, 06 Mar 2015 13:27:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=f8HjrtY/WBckF9isZpfQsCpxEkew/wZ4JchMl6E5SGk=;
	b=GhePlrYNr6XVyDUc/9W48ZKgepOtsxWQzopAjrxPOUm+s8DQNMtmJoo0TJFjjpnrgq
	LgQ7oo7tNVWAThzYQrpgP2pcrPbYXyCRjbCj6laoxJNQRmoK46hKpxV82oHpc6XhnQj0
	B5xFgHGTlb20qcozy2/727pFHHINmBTRdQaT4twYyDY7LjU5aSB9H2gZlS5DTNjqkiZ/
	ZYTSnQb6a72PbGxgmrdhLuapii2/AkhGQ+EOyV305KknWydSAjtPFSA90j+5KB8WrN13
	jQF+lPHafNv6FOmKznVmnQ/hL9mP+1LrCtjki7k4U9WJjzts6ResJBf+lvmEzpuo86XF
	6GHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=f8HjrtY/WBckF9isZpfQsCpxEkew/wZ4JchMl6E5SGk=;
	b=G7IXP3QWpAVWcKvDkgLHY3xgrHu0tucNvejkwVIa1bxBJxnnH8VgSbo/8i5kRAB2tR
	WGt0Ed76LIOe5WZEJEubjQUUqUHR275VxmSkZQAZWRAn0ok39jQPSPP4VnwoIEGx8qko
	rplmBVG+BKiH3QhUzz9SDCWectpDz3mlVQIaJnvNEaxEFiPy1WTT0VMHwh0ncq3/Uiy7
	EwY2iUZR9iak358gATWcKGhZbw6J+9Od3ewcA7kUsMbZ3Eoio/0h25mbmLAn2L6vZyG/
	jjC+Hyu4N8EnVOnwr7rnTdw7ORQBSMAhg2s0W3PDew/iCjJ8MudWB8IabH2SZPtTliMo
	3eVw==
X-Gm-Message-State: ALoCoQmHSkpVcf+CXPo4cM8JKxv8LDE2Yx4ytinG+2DHmOwbo9LpS1ru14me8vc8+BFcR392uXoY
MIME-Version: 1.0
X-Received: by 10.50.107.7 with SMTP id gy7mr30717204igb.49.1425677246181;
	Fri, 06 Mar 2015 13:27:26 -0800 (PST)
Received: by 10.64.149.7 with HTTP; Fri, 6 Mar 2015 13:27:26 -0800 (PST)
In-Reply-To: <20150306063745.7284e743@opensuse.site>
References: <CADtfRCVbu=EtAVSKR0_Zb1yzz0f=HNFv+jsW=BOQ9hnmewGU7A@mail.gmail.com>
	<20150306063745.7284e743@opensuse.site>
Date: Fri, 6 Mar 2015 13:27:26 -0800
Message-ID: <CADtfRCXm-rVBxqOuEY-zgJ3oYdGWubaGrMR+7tmuOcjMw6sLWQ@mail.gmail.com>
Subject: Re: selecting the right python to use
From: Jonathan McCune <jonmccune@google.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=e89a8ffbae41d2ecfc0510a55973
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
X-List-Received-Date: Fri, 06 Mar 2015 21:27:30 -0000

--e89a8ffbae41d2ecfc0510a55973
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Thu, Mar 5, 2015 at 7:37 PM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> =D0=92 Thu, 5 Mar 2015 14:27:18 -0800
> Jonathan McCune <jonmccune@google.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > Some installations have several python versions installed. This patch
> > allows the user to choose which one to use by setting $PYTHON, otherwis=
e
> it
> > falls back to 'python'.
> >
>
> Why is it wrong? What is the problem in this case?
>

In an installation with python in an unusual location, it's convenient to
be able to specify the intended Python to use explicitly, as in the patch.

> Signed-off-by: Jon McCune <jonmccune@google.com>
> >
> > Thanks,
> > -Jon
>
>

--e89a8ffbae41d2ecfc0510a55973
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On T=
hu, Mar 5, 2015 at 7:37 PM, Andrei Borzenkov <span dir=3D"ltr">&lt;<a href=
=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&g=
t;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex">=D0=92 Thu, 5 Mar 2015 1=
4:27:18 -0800<br>
Jonathan McCune &lt;<a href=3D"mailto:jonmccune@google.com">jonmccune@googl=
e.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<span class=3D""><br>
&gt; Some installations have several python versions installed. This patch<=
br>
&gt; allows the user to choose which one to use by setting $PYTHON, otherwi=
se it<br>
&gt; falls back to &#39;python&#39;.<br>
&gt;<br>
<br>
</span>Why is it wrong? What is the problem in this case?<br></blockquote><=
div><br></div><div>In an installation with python in an unusual location, i=
t&#39;s convenient to be able to specify the intended Python to use explici=
tly, as in the patch.</div><div><br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><d=
iv class=3D"HOEnZb"><div class=3D"h5">
&gt; Signed-off-by: Jon McCune &lt;<a href=3D"mailto:jonmccune@google.com">=
jonmccune@google.com</a>&gt;<br>
&gt;<br>
&gt; Thanks,<br>
&gt; -Jon<br>
<br>
</div></div></blockquote></div><br></div></div>

--e89a8ffbae41d2ecfc0510a55973--

