Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ab3VR-0007tn-VG
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2016 04:55:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44527)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ab3VO-0007ta-Cy
	for grub-devel@gnu.org; Wed, 02 Mar 2016 04:55:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ab3VN-0000GK-2w
	for grub-devel@gnu.org; Wed, 02 Mar 2016 04:55:42 -0500
Received: from mail-wm0-x22b.google.com ([2a00:1450:400c:c09::22b]:33737)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ab3VM-0000GG-OM
	for grub-devel@gnu.org; Wed, 02 Mar 2016 04:55:41 -0500
Received: by mail-wm0-x22b.google.com with SMTP id l68so72179363wml.0
	for <grub-devel@gnu.org>; Wed, 02 Mar 2016 01:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=3EcMWEIATzYfzGbEG8bCkrxAxBIew6Q+YJBDb6UbD04=;
	b=vvJFekNLGuyBfpdxKM7wAbxisEU7GPJynUyrQetOPrKnK2FNgqo+a2jAGLoG6QiPeg
	v4PdgcYVLOKDlBK1fCL8450NycdlwZsYZKC5eEmEwyqpcL38a7HIylqgbt1CquZm9Xf3
	1Ls3oP8r/2odT2oCydsr9m8vHJ2nSFtDa/XBPK7XUoEL9fHKMsEKng7Tbf1ZdQEKEF50
	9iAyvn0VOLhnmMArxrNPCTk5bcYkE8pNDMBde+ZlJvJdVRHVmTE0kMGjRwObkGpz0wyT
	rbvZ74D0zZR36z2kpkrSDEFXCi2Xo/Pofc4PfG9V0yvLJBgggSeYZO9WWns9Z7b3O/IP
	1KaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=3EcMWEIATzYfzGbEG8bCkrxAxBIew6Q+YJBDb6UbD04=;
	b=PX0MeE9Qfrw3szzivqSE6wBOgt6nY7ZpJzW93r400jXFYmjrMPDRjJNWu4qnoPJ3zr
	tvYPFfobX1TJkNdvuXI4LjWHzjB8cQE7LGv1UQd/JEAEb+GdV0tqxKCky6Urmlg3ja20
	5lstSlfbKIQVSkSMyiFFmORpXgZ9OT19wbPbZmL1MotbqKxD8Te/cV0kqEQUwEV6eL7B
	4mTCV0OQiytq2p4ifwvKe78ZGsHnIhluEm5TKwiCMnQO8Wj/8rsM5BypeOpv53r7cATU
	XG2kF8FQVx+Tfcci1Z9ZuVv5L28uRPQoKdU/SGWkPU6X24Krt2jXNavet5jDbTvQ/nxk
	WeMQ==
X-Gm-Message-State: AD7BkJJ3uXo/q/2n8TSxgQJwX1Op6bFQHyYxNW6ZK1bM4/OgF6ED2N1nYHIHZwhAe8QD2MqU0ENWxagE/C0FGA==
X-Received: by 10.194.249.42 with SMTP id yr10mr25109729wjc.12.1456912539995; 
	Wed, 02 Mar 2016 01:55:39 -0800 (PST)
MIME-Version: 1.0
References: <1456877652-19389-1-git-send-email-leif.lindholm@linaro.org>
	<1456877652-19389-4-git-send-email-leif.lindholm@linaro.org>
	<CAEaD8JN3CU8cmQhVMOpPiGhr9caeoGAJ6PRzAf20yt-r5f_N=Q@mail.gmail.com>
	<56D66206.8040201@gmail.com>
In-Reply-To: <56D66206.8040201@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 02 Mar 2016 09:55:30 +0000
Message-ID: <CAEaD8JNBjvoi2T47CgAYpNbJmpj9m86e9O5yX4AdRtPY0Kn5dQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] disk: read into cache directly
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c287066a567a052d0de2a4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22b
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
X-List-Received-Date: Wed, 02 Mar 2016 09:55:43 -0000

--001a11c287066a567a052d0de2a4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le Wed, Mar 2, 2016 =C3=A0 4:46 AM, Andrei Borzenkov <arvidjaar@gmail.com> =
a
=C3=A9crit :

> 02.03.2016 03:22, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
> > Is there any way this patch reclaims unused memory in case of partial
> cache
> > eviction?
>
> Not yet, I wanted to make sure base looks sane first. Are there any
> cases of partial eviction besides blocklist write?
>
> I mean that if you read directly 1M, then you invalidate 255 x 4K, then
you really have only 4K of cache left but you still use 1M of RAM. This
creates additional memory pressure. Good thing is that grub_malloc will
invalidate whole cache and reclaim memory when it's unabkle to find any
other spot but it still increases memory fragmentation as grub_malloc
prefers squeezing before reclaiming memory.

> > If not it could potentially water lots of memory. One thing you
> > need to consider is that initrd for Solaris can easily be 60% of total
> RAM
> > (300 MiB on 512MiB machine) What if requested read is bigger than risk
> > cache size?
> >
>
> Not sure I parse it; but yes, it puts more stress on cache by requiring
> unfragmented memory. If we follow this route we need to gracefully fall
> back to cache element size.
>
> Problem that in this case caller already has 300M of RAM in buffer it
passed and you can't allocate another 300M as machine simply doesn't have
so much RAM.
What's the cost of core size of your approach? What's speed benefit between
your approach and just fixing read_small like Leif proposes?

> Do we have any reasonable chance to separate aligned and non-aligned
> memory pools?
>
> How would you allocate 60% of RAM in single chunk in this arrangement?

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c287066a567a052d0de2a4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=
=A0Wed, Mar 2, 2016 =C3=A0=C2=A04:46 AM, Andrei Borzenkov &lt;<a href=3D"ma=
ilto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">02.03.2016 03:22, Vladimir &#39;phco=
der&#39; Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; Is there any way this patch reclaims unused memory in case of partial =
cache<br>
&gt; eviction?<br>
<br>
Not yet, I wanted to make sure base looks sane first. Are there any<br>
cases of partial eviction besides blocklist write?<br>
<br></blockquote><div>I mean that if you read directly 1M, then you invalid=
ate 255 x 4K, then you really have only 4K of cache left but you still use =
1M of RAM. This creates additional memory pressure. Good thing is that grub=
_malloc will invalidate whole cache and reclaim memory when it&#39;s unabkl=
e to find any other spot but it still increases memory fragmentation as gru=
b_malloc prefers squeezing before reclaiming memory. =C2=A0</div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">
&gt; If not it could potentially water lots of memory. One thing you<br>
&gt; need to consider is that initrd for Solaris can easily be 60% of total=
 RAM<br>
&gt; (300 MiB on 512MiB machine) What if requested read is bigger than risk=
<br>
&gt; cache size?<br>
&gt;<br>
<br>
Not sure I parse it; but yes, it puts more stress on cache by requiring<br>
unfragmented memory. If we follow this route we need to gracefully fall<br>
back to cache element size.<br>
<br></blockquote><div>Problem that in this case caller already has 300M of =
RAM in buffer it passed and you can&#39;t allocate another 300M as machine =
simply doesn&#39;t have so much RAM.</div><div>What&#39;s the cost of core =
size of your approach? What&#39;s speed benefit between your approach and j=
ust fixing read_small like Leif proposes?=C2=A0</div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">
Do we have any reasonable chance to separate aligned and non-aligned<br>
memory pools?<br>
<br></blockquote><div>How would you allocate 60% of RAM in single chunk in =
this arrangement?=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--001a11c287066a567a052d0de2a4--

