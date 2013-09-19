Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VMioS-0006aj-D4
	for mharc-grub-devel@gnu.org; Thu, 19 Sep 2013 14:18:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35645)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VMioM-0006ac-7Y
	for grub-devel@gnu.org; Thu, 19 Sep 2013 14:18:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VMioH-0001VD-9s
	for grub-devel@gnu.org; Thu, 19 Sep 2013 14:18:42 -0400
Received: from mail-ie0-f175.google.com ([209.85.223.175]:56215)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VMioH-0001V4-2i
	for grub-devel@gnu.org; Thu, 19 Sep 2013 14:18:37 -0400
Received: by mail-ie0-f175.google.com with SMTP id e14so15263354iej.6
	for <grub-devel@gnu.org>; Thu, 19 Sep 2013 11:18:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=oIF8tB/Avpeo8sLtk9rI7raAB2IvU4fxiXg9SfOPLlY=;
	b=TPvm6dcQIUlVbW5ilmgbVJSOzDlsKw7/SxGpbPOFG/StG1SYKOANulBk+Ai/qtSL3J
	mJhVNHJZLmF9G1qYu2n7XvvCIhIQoehLRtENxVfipZXzzjQiX8FaUVBCrdZMnmUiDsf5
	6Wf0bHMs7Hmwsw1YyYyGls6Ue6RhqjVG5gAyviu2WjouuHAP2Zfz4KYfjYAyljt5fwhU
	Q5R6rsk03BaCG3HF5ihwcBlpuuRZHHlJG3aa35/ggWxWRytbUNaPqitsQKXguqpkKFHH
	VjbCuaMo/VU6l+bP15ufs9xqn5LPUVqRxWADEzfvUYlATvWfFm2hbL1u5FVHl6dddYHy
	H9ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=oIF8tB/Avpeo8sLtk9rI7raAB2IvU4fxiXg9SfOPLlY=;
	b=C0KoFy6b2jRgqhozw5rVv5N3GqKrd0h8V1yuPoXeQokPkWTjRpSSURldIbokeea5Wn
	L+wBxHlIz8WnLxxqwrakIXNgwAKGw/PrtUqsvX71NHLaYpBFVjqmCCqCGWQuPsn/dX2L
	L1J3IqN6KFL92MWlBYao8Efi8YBHWmevajdyepa4mOZErPAQr0xwEeJ9psgSUxRRO1dz
	7Ihb86x7BWArVaWBDJliTytjL8hN9XJll9gu8apVQY+wc2/MEAkVfULyafu1QbUM1olE
	IOYU199FZ1NTvQlwMmbsZXyGwTwPbEKTOjrN9VhG1URB8C1U7Txvq22/zIuZj7bMBy3i
	JrwA==
X-Gm-Message-State: ALoCoQmyVUr87l/dn03VGrjtRN3FVFr7d+dC+amwUBhTYOQOJQfyF7zVjaXbynx8nk6E7E/tSlUYk6rGal+JwdjEuaq5kIJKZMpSvpbvT+fyzwFyGG+/xPUdv6HBqMnVMEAYnFlRPHmTryBz9g5tX7bfrR5/V1D6dIsRPbFSdq1DB7xQvaBUcX8UGQi5qVQCn9h4q3Soxcxa
MIME-Version: 1.0
X-Received: by 10.50.13.104 with SMTP id g8mr2278347igc.30.1379614701028; Thu,
	19 Sep 2013 11:18:21 -0700 (PDT)
Received: by 10.64.232.9 with HTTP; Thu, 19 Sep 2013 11:18:20 -0700 (PDT)
In-Reply-To: <20130919141222.3c8ad589@opensuse.site>
References: <1378484333-13577-1-git-send-email-jonmccune@google.com>
	<1378484333-13577-3-git-send-email-jonmccune@google.com>
	<20130906234845.4eb45795@opensuse.site>
	<CADtfRCW-6SaxdTnC9KBBikOao1Ngspir8q7iLf3SLyGG-ZhkHw@mail.gmail.com>
	<20130907133350.0a9f7c5d@opensuse.site>
	<CADtfRCW2Ae2Gh3=AP9dtf1YR=C2aHtZzYT0NjQ-Bci2dSve-mQ@mail.gmail.com>
	<20130919141222.3c8ad589@opensuse.site>
Date: Thu, 19 Sep 2013 11:18:20 -0700
Message-ID: <CADtfRCXm3YPoOhVua=HYrR=6jv1TJoAgTQ8rJC+PmcZSOA7-JQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] load_env support for whitelisting which variables
	are read from an env file, even if check_signatures=enforce
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e013c69c62e9a9504e6c094ef
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.175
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
X-List-Received-Date: Thu, 19 Sep 2013 18:18:47 -0000

--089e013c69c62e9a9504e6c094ef
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I was thinking that an empty whitelist should implicitly *allow* all.  The
presence of one or more variables in the whitelist is a signal that the
user cares and explicitly disallows anything not in the whitelist.  I think
this is totally compatible with any existing grub.cfg, unless somebody has
some junk similar to load_env [-f FILE] junk1 junk2...  The existing code
in loadenv.c:grub_cmd_load_env() doesn't even look at argc, so I think it
would ignore such junk.

I have some other feedback from irc that I will incorporate, and do a v4 of
these patches.  The v3 changes to loadenv.c don't completely make sense, as
I was trying to react to Andrey's feedback before he realized the whitelist
wasn't already implemented.

Thanks,
-Jon






On Thu, Sep 19, 2013 at 3:12 AM, Andrey Borzenkov <arvidjaar@gmail.com>wrot=
e:

> =D0=92 Mon, 9 Sep 2013 08:34:10 -0700
> Jonathan McCune <jonmccune@google.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> >
> > > Now if you could come up with solution that maintains compatibility
> > > with existing grub.cfg, that would be valid reason. But right now
> > > grub.cfg must be changed anyway at which point just save untrusted
> > > variables separately from trusted.
> > >
> > >
> > I don't think my changes break compatibility with anybody's existing
> > grub.cfg.  Can you be more specific?
> >
>
> Currently grub.cfg loads all variables from environment block. Your
> change would require changing it to load only whitelisted variables.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e013c69c62e9a9504e6c094ef
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I was thinking that an empty whitelist should implicitly *=
allow* all. =C2=A0The presence of one or more variables in the whitelist is=
 a signal that the user cares and explicitly disallows anything not in the =
whitelist. =C2=A0I think this is totally compatible with any existing grub.=
cfg, unless somebody has some junk similar to load_env [-f FILE] junk1 junk=
2... =C2=A0The existing code in loadenv.c:grub_cmd_load_env() doesn&#39;t e=
ven look at argc, so I think it would ignore such junk.<div>
<br></div><div>I have some other feedback from irc that I will incorporate,=
 and do a v4 of these patches. =C2=A0The v3 changes to loadenv.c don&#39;t =
completely make sense, as I was trying to react to Andrey&#39;s feedback be=
fore he realized the whitelist wasn&#39;t already implemented.</div>
<div><br></div><div>Thanks,</div><div>-Jon</div><div><br></div><div><br></d=
iv><div><br></div><div><br></div></div><div class=3D"gmail_extra"><br><br><=
div class=3D"gmail_quote">On Thu, Sep 19, 2013 at 3:12 AM, Andrey Borzenkov=
 <span dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_bl=
ank">arvidjaar@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">=D0=92 Mon, 9 Sep 2013 08:34:10 -0700<br>
Jonathan McCune &lt;<a href=3D"mailto:jonmccune@google.com">jonmccune@googl=
e.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
&gt;<br>
<div class=3D"im">&gt; &gt; Now if you could come up with solution that mai=
ntains compatibility<br>
&gt; &gt; with existing grub.cfg, that would be valid reason. But right now=
<br>
&gt; &gt; grub.cfg must be changed anyway at which point just save untruste=
d<br>
&gt; &gt; variables separately from trusted.<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; I don&#39;t think my changes break compatibility with anybody&#39;s ex=
isting<br>
&gt; grub.cfg. =C2=A0Can you be more specific?<br>
&gt;<br>
<br>
</div>Currently grub.cfg loads all variables from environment block. Your<b=
r>
change would require changing it to load only whitelisted variables.<br>
<div class=3D"HOEnZb"><div class=3D"h5"><br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br></div>

--089e013c69c62e9a9504e6c094ef--

