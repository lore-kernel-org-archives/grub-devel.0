Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VPGUR-0002QP-Ce
	for mharc-grub-devel@gnu.org; Thu, 26 Sep 2013 14:40:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53802)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VPGUK-0002Q8-9Z
	for grub-devel@gnu.org; Thu, 26 Sep 2013 14:40:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VPGUG-0007ZJ-5m
	for grub-devel@gnu.org; Thu, 26 Sep 2013 14:40:32 -0400
Received: from mail-ie0-x235.google.com ([2607:f8b0:4001:c03::235]:49678)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VPGUG-0007ZC-0A
	for grub-devel@gnu.org; Thu, 26 Sep 2013 14:40:28 -0400
Received: by mail-ie0-f181.google.com with SMTP id tp5so1946008ieb.26
	for <grub-devel@gnu.org>; Thu, 26 Sep 2013 11:40:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=kS1n1uibeHIo/0Kqs2q5kBoj71GnABOiTwYPYW4GgAw=;
	b=J3gpLYuf9q9KlQasXBw66tuH2mY85/LD73/zQ9NlGjlH8vPqH38Gs7i/CeIKinQ3x0
	bKLNVsssYWzvydPvaNfa05HwQFbjn6tSiPZKyHdpmVEqOkhSRvPtTp/OIW/lZ5t0ouZo
	Cqxp0KyUBa+89D8oH9bE3hKu5EHF3PfmkFJgEdywHJtuhhumolt8ObarYcRPIhu4KFiC
	VMIgr1ib7K86diqgGIcUGZ+gnri0Dmahv5hoS4CfCHwxgWv1jXz8dHaQxg+vbMIgnUhI
	O/n3UrgzQtKJkeH7GKJjJTjBVe/rSVtaFfUyAk4OsC4G+qX2v0jlGM7c8NlVmi72xuPF
	lK/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=kS1n1uibeHIo/0Kqs2q5kBoj71GnABOiTwYPYW4GgAw=;
	b=LwYhKLCgg1r+vr0tYtPR9cJjxpa1gBhNM2KHs2J5ofnjuZPdF8PqIy9ZC5mCokVljA
	DCHykkVKf1LGVBJw4o3eLYypzjsELDf1NTjMoloCX18B03floPNc7So6wYj9/tmnvbfe
	5VWBYdHgRzz5WSm9PBinzTO7QEmlIaCIraC1D3OIVKgr9lF8Z41z/h5HIk8WgI5j0lwJ
	MJV2ncCqvaP07zrnnuOzzVcVytj0l2CxCerE5wC1eKm0cXQZxRDuwrzSpO9eoNKTpI5c
	90NF4DWAB7nUPRGT1Z3sz3HlGL6i8Y+6H5+corBzp938C8y435S4KW9FS1UzulfkUTrC
	qTXg==
X-Gm-Message-State: ALoCoQlgBZr7Nqiuw0eWrpC6vKCEE661hl4aDP+MryB+2OnsAXxPmxHmLqB4Wplp1G25Fpm4Vi+I9QmOAxLO8uy7GCcSLc7FooYsvvF2skaFtJFCV1EUcFHsF9pn4ljHluwz0g/cWZr/NUHqrKcmBTmtxHaQERAMet7sjiUZIwo/V6Bin+fw72qwsXWrwmAD71ShAD/c6TnU
MIME-Version: 1.0
X-Received: by 10.43.63.15 with SMTP id xc15mr2713708icb.67.1380220826539;
	Thu, 26 Sep 2013 11:40:26 -0700 (PDT)
Received: by 10.64.232.9 with HTTP; Thu, 26 Sep 2013 11:40:26 -0700 (PDT)
In-Reply-To: <CAPSTsks13z4HTQ5yH8M+39H-qWc4UrZA+Uc7WJn4R3dF4p4Whw@mail.gmail.com>
References: <CAPSTsks13z4HTQ5yH8M+39H-qWc4UrZA+Uc7WJn4R3dF4p4Whw@mail.gmail.com>
Date: Thu, 26 Sep 2013 11:40:26 -0700
Message-ID: <CADtfRCVT997bbwJ+KvnQ3wK6aY9pe-JPkQZm7+tiq1cUJ42Tbw@mail.gmail.com>
Subject: Re: trunk download choices
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec51d2a3413fca804e74db44c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::235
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
X-List-Received-Date: Thu, 26 Sep 2013 18:40:37 -0000

--bcaec51d2a3413fca804e74db44c
Content-Type: text/plain; charset=ISO-8859-1

sudo apt-get install git-bzr
git clone bzr::http://bzr.savannah.gnu.org/r/grub/trunk/grub

... works as one would expect a git repo to work.


On Thu, Sep 26, 2013 at 11:12 AM, Beeblebrox <zaphod@berentweb.com> wrote:

> How can I checkout/download grub trunk?
> Is bzr the only option (http://bzr.savannah.gnu.org/r/grub/trunk/grub/)?
> Or is there any other alternative including svn, git, tarball?
>
> An alternative, even if not the latest version of what is in trunk,
> would be acceptable.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--bcaec51d2a3413fca804e74db44c
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div style=3D"font-family:arial,sans-serif;font-size:13px"=
>sudo apt-get install git-<span class=3D"">bzr</span></div><span style=3D"f=
ont-family:arial,sans-serif;font-size:13px">git clone=A0</span><span class=
=3D"" style=3D"font-family:arial,sans-serif;font-size:13px">bzr</span><span=
 style=3D"font-family:arial,sans-serif;font-size:13px">::</span><a href=3D"=
http://bzr.savannah.gnu.org/r/grub/trunk/grub" target=3D"_blank" style=3D"f=
ont-family:arial,sans-serif;font-size:13px">http://<span class=3D"">bzr</sp=
an>.savannah.gnu.org/r/grub/trunk/grub</a><br style=3D"font-family:arial,sa=
ns-serif;font-size:13px">
<div style=3D"font-family:arial,sans-serif;font-size:13px"><br></div><div s=
tyle=3D"font-family:arial,sans-serif;font-size:13px">... works as one would=
 expect a git repo to work.</div></div><div class=3D"gmail_extra"><br><br><=
div class=3D"gmail_quote">
On Thu, Sep 26, 2013 at 11:12 AM, Beeblebrox <span dir=3D"ltr">&lt;<a href=
=3D"mailto:zaphod@berentweb.com" target=3D"_blank">zaphod@berentweb.com</a>=
&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
How can I checkout/download grub trunk?<br>
Is bzr the only option (<a href=3D"http://bzr.savannah.gnu.org/r/grub/trunk=
/grub/" target=3D"_blank">http://bzr.savannah.gnu.org/r/grub/trunk/grub/</a=
>)?<br>
Or is there any other alternative including svn, git, tarball?<br>
<br>
An alternative, even if not the latest version of what is in trunk,<br>
would be acceptable.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br></div>

--bcaec51d2a3413fca804e74db44c--

