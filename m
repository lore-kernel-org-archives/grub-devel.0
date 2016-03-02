Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ab8JZ-0004hy-OP
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2016 10:03:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47072)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ab8JU-0004hn-5O
	for grub-devel@gnu.org; Wed, 02 Mar 2016 10:03:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ab8JP-0005US-FW
	for grub-devel@gnu.org; Wed, 02 Mar 2016 10:03:44 -0500
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:35242)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ab8JP-0005UJ-8g
	for grub-devel@gnu.org; Wed, 02 Mar 2016 10:03:39 -0500
Received: by mail-wm0-x232.google.com with SMTP id l68so89703707wml.0
	for <grub-devel@gnu.org>; Wed, 02 Mar 2016 07:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=LOHcKCqMGVRO41m6ODJwanvEF++mOM14ZiiZxYfjrHI=;
	b=ozJKdC5jMEp0r6rkydgktPUk2r86S446bQxPX90LoHhPGvuFHOzJvNyHIyTf8Uk2MD
	YFCxKLf1HXrcoogThl862PAfkCjlvADa1MUX1Sv1gv6LFOeteaROvJXZ02wa6Trkmu7z
	umGnrOXG8WbzR0ccl0Q7eFpwGSnBpniby8bvKP3Xp4dfM9DroH1JgBOm9wL5tefX2/Sb
	Qlb+pdQz7jLuQ8WEHa0gCSfw4GNG8ZX2Bl6MuEnPLqe2M8Pmmc278yuM69hhkGobZErr
	6FSsa1Fzi5tjE6YDgRkAjgqCo5ilF2liSU4I9b0dNnDDE1fJ4nXZw7qQLlAZUywmfFgB
	KSjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=LOHcKCqMGVRO41m6ODJwanvEF++mOM14ZiiZxYfjrHI=;
	b=dzz6O/Mf9Ys9mVro+PYy/NWs9PwiyXoi7kxzVfap/jYdvIz6U58ShHCu2v2lH+1XHw
	0Qu3vjo7wKcQV8yCmoL3jKGpExIZT7djw2kQbjIDdrOeeVT8AZG5IzsdNATzYxMnqT15
	8BYniEk3rE5BCM+wGliaW75jT1unbSKiXJydfFfJjhR1KHPBwTt098W9aGHlAHLwmwpo
	o+asTlZkYY15HtxbUSaOcLdLvBDlDyafT/UuAhOHiJ4aj8ybRl3N0sj0yk/uidzfgZz/
	woiuaKOmxOb1IPOFLzhUBkAT57TK3smzdIqSlwLE98Nb6G7/4XbdNF/oo+UnxgpwMgiH
	UXUg==
X-Gm-Message-State: AD7BkJItv4LFQZlXSwvmHTlp+n/BwvRexrXZRLVdnOWPJPUKm3XQqj8dbiH7GlbB93JJEb3SIqyIbZq+iEHtiQ==
X-Received: by 10.28.170.137 with SMTP id t131mr424313wme.32.1456931018539;
	Wed, 02 Mar 2016 07:03:38 -0800 (PST)
MIME-Version: 1.0
References: <56D30278.1090204@gmail.com> <20160229144116.GA8123@redhat.com>
In-Reply-To: <20160229144116.GA8123@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 02 Mar 2016 15:03:29 +0000
Message-ID: <CAEaD8JP4KaBa8FPEet8gm4oS25O2WZf_Dpwo-A8kx30_4hzwnQ@mail.gmail.com>
Subject: Re: 2.02~beta3 release
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1144250ed28888052d122fbc
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::232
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
X-List-Received-Date: Wed, 02 Mar 2016 15:03:48 -0000

--001a1144250ed28888052d122fbc
Content-Type: text/plain; charset=UTF-8

>
> onsider files
> > http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
> > and signature at
> > http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig
>
> Thanks, this is a great step.  What is the timeline we're planning to
> follow?
>
> I started a separate thread to collect pending tasks. I'd like to have
list of tasks in 1 week. If it's not too large I hope to have rc1 one month
from now and release in 2 months

> --
>         Peter
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1144250ed28888052d122fbc
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=
onsider files<br>
&gt; <a href=3D"http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz" rel=
=3D"noreferrer" target=3D"_blank">http://alpha.gnu.org/gnu/grub/grub-2.02~b=
eta3.tar.xz</a><br>
&gt; and signature at<br>
&gt; <a href=3D"http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig" r=
el=3D"noreferrer" target=3D"_blank">http://alpha.gnu.org/gnu/grub/grub-2.02=
~beta3.tar.xz.sig</a><br>
<br>
Thanks, this is a great step.=C2=A0 What is the timeline we&#39;re planning=
 to<br>
follow?<br>
<br></blockquote><div>I started a separate thread to collect pending tasks.=
 I&#39;d like to have list of tasks in 1 week. If it&#39;s not too large I =
hope to have rc1 one month from now and release in 2 months</div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">
--<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Peter<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--001a1144250ed28888052d122fbc--

