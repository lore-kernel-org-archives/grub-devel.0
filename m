Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aPtMC-00027o-4W
	for mharc-grub-devel@gnu.org; Sun, 31 Jan 2016 09:52:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37766)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aPtM8-00026C-Ew
	for grub-devel@gnu.org; Sun, 31 Jan 2016 09:52:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aPtM7-0005dN-BK
	for grub-devel@gnu.org; Sun, 31 Jan 2016 09:52:00 -0500
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:35214)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aPtM7-0005cs-33
	for grub-devel@gnu.org; Sun, 31 Jan 2016 09:51:59 -0500
Received: by mail-wm0-x236.google.com with SMTP id r129so37677491wmr.0
	for <grub-devel@gnu.org>; Sun, 31 Jan 2016 06:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:content-type; bh=DGJxAjXnjkrPR1LFWz0VoceVPtt+jcxZUlBrnFqhkxw=;
	b=aCFG8JEAZeKtk5uH5948/itQo+6RTj8Q1nKe4xcT1N2yLkUgm1odTp5xdQ+W1Lfm7L
	DgYGCI0JJyFU6s0FMaJDdX2xnV+P7z9M58NwPSqE1WEi2rvhDV4o0ICY23QeG46P2kv2
	sExlPzvrdE1cdFSwEz/YLTyWqIMhpnOydtU7T23TVfaCC32wxSd/VhNhYPTCAO0pU/i7
	8lkHWR5nOyj6jvz+06x2s9Xl0THqb91+1MfmPPux2MsXzNjxgS9XNE4f2H+KzDvOa+9s
	ViEGgMp/dbPKUwZBeMhcy9PAF23xmcS5QWraJvdP2eOSNqK2eTd5dWhnv6Bt85U8OLmO
	UKGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:content-type;
	bh=DGJxAjXnjkrPR1LFWz0VoceVPtt+jcxZUlBrnFqhkxw=;
	b=KRiVqKHyvPYlAesEYymzGGSUYD5iKDK210LlAUTbV+V8ug7LyBGNM/N4HBxATwlaNi
	2JjGON06bRZLm0UtriZxU+du+dMjxhW49jiDWVy+vPkuUyLfnxEFYrGNrCQN82E/a8Rv
	ip9C0JuqxBIG8N5zp2iBvynrxP3IyEY6aKnu1IIKBC5iaGlpjJF/tP//71GFkC+ccLyt
	XR3vVjIv09EWrF0SmsEmuWu9nXzF0YiYifT614nqaASeKN3zBbW7n/pMj3StdS6GTr4D
	aimW/U1Z8F7C2K4lEdDflXzkivxcpwwCuXcTLDTZuSQ/qlw3eFzOOb68rLAFdSfNIXuY
	h7jQ==
X-Gm-Message-State: AG10YOQKXpxrGbyrQvNXD6L3yT8KMRkjOsg4jqX9Uxzs73gU03cedwYkKFB9OkKQWftyRI3fxoLFm2Qgb3ih3w==
X-Received: by 10.28.111.91 with SMTP id k88mr6668636wmc.86.1454251918189;
	Sun, 31 Jan 2016 06:51:58 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JPfZ7nKDHNF8p6e5jHXj45=RjsBxQfXXvCdMHDa9tB7Pw@mail.gmail.com>
	<6079DDC3-1FF9-478D-95E3-2787FDCB2FDA@oracle.com>
In-Reply-To: <6079DDC3-1FF9-478D-95E3-2787FDCB2FDA@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 31 Jan 2016 14:51:48 +0000
Message-ID: <CAEaD8JMV1BUKYPk_=OvC_Y3aiYXg6AS-2ftiVH3qD=fMXbsRyQ@mail.gmail.com>
Subject: Re: FOSDEM
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1146978eff6a14052aa26894
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Sun, 31 Jan 2016 14:52:01 -0000

--001a1146978eff6a14052aa26894
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le dim. 31 janv. 2016 14:25, Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
a =C3=A9crit :

> On January 31, 2016 4:12:15 AM EST, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
> >If anybody would like to connect or discuss patches, design and so on,
> >feel
> >free to drop by at coreboot booth at FOSDEM. Non-coreboot GRUB topics
> >are
> >welcome as well
>
> Thank you.
>
> Could you in the future give more than 0 day notice please?
>
>
> My fault.


> In lieu of face to face at FOSDEM would it be possible to setup Google
> Hangout meeting next week?
>
> Sure. Contact me privately to setup time for it
> Thanks!
>
> >
> >
> >------------------------------------------------------------------------
> >
> >_______________________________________________
> >Grub-devel mailing list
> >Grub-devel@gnu.org
> >https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>

--001a1146978eff6a14052aa26894
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0dim. 31 janv. 2=
016 14:25,=C2=A0Konrad Rzeszutek Wilk &lt;<a href=3D"mailto:konrad.wilk@ora=
cle.com">konrad.wilk@oracle.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><block=
quote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc=
 solid;padding-left:1ex">On January 31, 2016 4:12:15 AM EST, Vladimir &#39;=
phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"=
_blank">phcoder@gmail.com</a>&gt; wrote:<br>
&gt;If anybody would like to connect or discuss patches, design and so on,<=
br>
&gt;feel<br>
&gt;free to drop by at coreboot booth at FOSDEM. Non-coreboot GRUB topics<b=
r>
&gt;are<br>
&gt;welcome as well<br>
<br>
Thank you.<br>
<br>
Could you in the future give more than 0 day notice please?<br><br><br>My f=
ault.=C2=A0</blockquote><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><br>
In lieu of face to face at FOSDEM would it be possible to setup Google Hang=
out meeting next week?<br>
<br>Sure. Contact me privately to setup time for it<br>
Thanks!<br>
<br>
&gt;<br>
&gt;<br>
&gt;-----------------------------------------------------------------------=
-<br>
&gt;<br>
&gt;_______________________________________________<br>
&gt;Grub-devel mailing list<br>
&gt;<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.=
org</a><br>
&gt;<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"no=
referrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-dev=
el</a><br>
<br>
<br>
</blockquote></div>

--001a1146978eff6a14052aa26894--

