Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUJ9Q-0003Qn-5p
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2016 14:13:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41332)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUJ9M-0003Kd-1u
	for grub-devel@gnu.org; Fri, 12 Feb 2016 14:13:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUJ9L-00063Y-2s
	for grub-devel@gnu.org; Fri, 12 Feb 2016 14:13:03 -0500
Received: from mail-wm0-x241.google.com ([2a00:1450:400c:c09::241]:34894)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUJ9K-00061e-Ru
	for grub-devel@gnu.org; Fri, 12 Feb 2016 14:13:03 -0500
Received: by mail-wm0-x241.google.com with SMTP id g62so4327717wme.2
	for <grub-devel@gnu.org>; Fri, 12 Feb 2016 11:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc:content-type;
	bh=WXpbMjf//ryAKMVH8tP83F62k2NSiGbInDq20md0mY8=;
	b=vlcmqsPvjEuD9Q/45znmTiHScLcD0g/VqAfN9nYqr6aXvQfid3PTdbvpV2X/39chhm
	gYS5gdIXJ3q8tON1/gPWozSDqIuAMagkBlKE9SUKolRJZpJruEZ48C/LFXumPrq4dAto
	kyTRJyXfmLFVUCcDjWURwBO89ZTX0dD3vDilamI+L/mxDmTjU+EHXGTp82DtpwSWEZDq
	nKTL/c6Hgrz6sPVSRJWgR4D3gxy2XL1OxvUfiOjszPuujeKphGrAll6VJg+O4XLk4oFH
	bvNvkO1CMlSJnFkYw7YiZusFTbt8PnJl56CzbClVJhvwDPHY+oZpyJbNSR8Y1JN2wHQs
	JObQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc:content-type;
	bh=WXpbMjf//ryAKMVH8tP83F62k2NSiGbInDq20md0mY8=;
	b=byDj89KqL9kYfjaZWS3Zs7jWG/YroEcS/jopVxq84f9oor4P0SVWc38Ze31AdjLr9o
	Y0gg9ViaKtK+G+bLAnCFEfYX8qxxrN6ckbOZxnFUo1X7hKPeAajbOF6EZdFDWXVshfUC
	3i8VYLNTjEwlaK5Ymh8Q39Y09PaNpIzDTu8TgVXScaYnEtTl7Lx+6508MJKQzc2n39IH
	1XRpdhOp+kqCOrnyb7+g4aoI3bIe48L2h79bPtm09xVQ8anb9d5ZJtU80uuG8vFAsJYr
	3eishQ1kWQdcTA/NT5ibBSNeYXJ01L0XllIqF9QCeCyy5LjOTktEuBrHx6elmJo9vSbi
	71uA==
X-Gm-Message-State: AG10YOSkrE4aZoeqWcMgEfcQRMfjjNwRPNZXTGH7gzwyEMUu8GKuu/8Wxlon6X6SNOVVZ2LjwzHKizuPrGJu5w==
X-Received: by 10.194.121.136 with SMTP id lk8mr3781545wjb.92.1455304382128;
	Fri, 12 Feb 2016 11:13:02 -0800 (PST)
MIME-Version: 1.0
References: <1437402954-7375-1-git-send-email-daniel.kiper@oracle.com>
	<1437402954-7375-3-git-send-email-daniel.kiper@oracle.com>
	<56BDF2F7.8040908@gmail.com>
	<20160212190119.GK3482@olila.local.net-space.pl>
In-Reply-To: <20160212190119.GK3482@olila.local.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 12 Feb 2016 19:12:52 +0000
Message-ID: <CAEaD8JMnLa4Y_7hTvPfA-ki+khw6cJ4642YLy7CYqYOrzjri6w@mail.gmail.com>
Subject: Re: [PATCH v2 2/6] relocator: Do not use memory region if its starta
	is smaller than size
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=089e01227f42bcaa43052b97747b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::241
Cc: jgross@suse.com, grub-devel@gnu.org, keir@xen.org, ian.campbell@citrix.com,
	andrew.cooper3@citrix.com, stefano.stabellini@eu.citrix.com,
	roy.franz@linaro.org, ning.sun@intel.com,
	david.vrabel@citrix.com, jbeulich@suse.com,
	xen-devel@lists.xenproject.org, wei.liu2@citrix.com,
	qiaowei.ren@intel.com, richard.l.maliszewski@intel.com,
	gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Fri, 12 Feb 2016 19:13:05 -0000

--089e01227f42bcaa43052b97747b
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le ven. 12 f=C3=A9vr. 2016 20:01, Daniel Kiper <daniel.kiper@oracle.com> a
=C3=A9crit :

> On Fri, Feb 12, 2016 at 03:57:59PM +0100, Vladimir '=CF=86-coder/phcoder'
> Serbinenko wrote:
> > Applied, thanks
>
> Thanks but here
> http://lists.gnu.org/archive/html/grub-devel/2015-07/msg00100.html
> Andrei and later here
> http://lists.gnu.org/archive/html/grub-devel/2015-11/msg00110.html
> you expressed concerns that patch is wrong and it should be fixed. Does
> anything have changed?
>
>
> Daniel
>
Yes, I changed your patch before committing

>

--089e01227f42bcaa43052b97747b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0ven. 12 f=C3=A9=
vr. 2016 20:01,=C2=A0Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle=
.com">daniel.kiper@oracle.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc s=
olid;padding-left:1ex">On Fri, Feb 12, 2016 at 03:57:59PM +0100, Vladimir &=
#39;=CF=86-coder/phcoder&#39; Serbinenko wrote:<br>
&gt; Applied, thanks<br>
<br>
Thanks but here <a href=3D"http://lists.gnu.org/archive/html/grub-devel/201=
5-07/msg00100.html" rel=3D"noreferrer" target=3D"_blank">http://lists.gnu.o=
rg/archive/html/grub-devel/2015-07/msg00100.html</a><br>
Andrei and later here <a href=3D"http://lists.gnu.org/archive/html/grub-dev=
el/2015-11/msg00110.html" rel=3D"noreferrer" target=3D"_blank">http://lists=
.gnu.org/archive/html/grub-devel/2015-11/msg00110.html</a><br>
you expressed concerns that patch is wrong and it should be fixed. Does any=
thing have changed?<br>
<br><br>
Daniel<br></blockquote></div><div>Yes, I changed your patch before committi=
ng</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
</blockquote></div>

--089e01227f42bcaa43052b97747b--

