Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1avttO-00036R-MR
	for mharc-grub-devel@gnu.org; Thu, 28 Apr 2016 17:54:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57102)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1avttL-0002yN-5c
	for grub-devel@gnu.org; Thu, 28 Apr 2016 17:54:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1avttK-0002br-0W
	for grub-devel@gnu.org; Thu, 28 Apr 2016 17:54:35 -0400
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:36216)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1avttJ-0002aD-QO
	for grub-devel@gnu.org; Thu, 28 Apr 2016 17:54:33 -0400
Received: by mail-wm0-x22c.google.com with SMTP id n129so5693494wmn.1
	for <grub-devel@gnu.org>; Thu, 28 Apr 2016 14:54:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=Td/KUSGsFAuhr3oPyShF7H4XjvYa0ocbvIPF1xArPJI=;
	b=DFOPgftRB1HA16l6hqQuYEfwfWPmecs7tWaArcMDH2ydnGKsVBIxtZ9vostNQvammH
	Z5UdMvIIeP82OuYT3gfoyURfUlxnmhv6AfeyRfKAz27UJMNZQOfesZEp2irFcaKKerEA
	zZMYt+PtZkUebpA/+uJZTjxy3OHiwz81VHIJ4yI4zvUC6dYz0SokDrYM4iIvtZqwrivF
	OfHjxsjDTJ9hASrP5Us3m49+Z7dkIA/HDsFgKXrHTZSOmmjS63YS35S8iabEtCBASyjU
	8m2jSwu0qwq9c1QEKOxqXwsyt7EdMpAQq64EIvpe3mkgxL5Idgl05mQw/EFl1fUVGKAz
	MXXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=Td/KUSGsFAuhr3oPyShF7H4XjvYa0ocbvIPF1xArPJI=;
	b=ZNHj1BzDUaMBv8Zbjk0zPwvFm7kYv91TAYyXikmgobHye577uUsQ1/zEfrhkij75ys
	OSbCRy+v86I1wOR5kI/xZI3Dl3pBtfFhWPzcnM8Jfg236R1L2rGH4AD1wIKld1r9342H
	5LjeXs5uoPZpTd97nqQKUyrCHu+G9yT7QEGJcrJ07w10hc8udUd3GBFUcQtSSElf1llp
	PfyX+ztNGKZzVdQ/Qgce1iITUv81G0cLxi/6W93PDLPBYj+DsRBriX/D0wOioYYQK2Qr
	uamfHEMdP3PIpbdJBqxPm28uCbO5mDshLLHqRAaAtWvoURSY/qAQdRNYRFd2SjSdpq03
	pEeA==
X-Gm-Message-State: AOPr4FVfzf+ocQ5PJw3ZFxOtUWlwIsSmjZmW2TbWZzDYSXE8Ptw8tMfp/9P8JWWSb9WaZh1sPDDSoDNrwQDkKQ==
X-Received: by 10.28.111.14 with SMTP id k14mr207029wmc.32.1461880471825; Thu,
	28 Apr 2016 14:54:31 -0700 (PDT)
MIME-Version: 1.0
References: <E1avkKa-0008CV-FO@eru.sfritsch.de> <57224D3F.1080704@gmail.com>
	<alpine.DEB.2.11.1604282129550.23497@eru.sfritsch.de>
	<16066843.M6gESN7E00@k>
In-Reply-To: <16066843.M6gESN7E00@k>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 28 Apr 2016 21:54:22 +0000
Message-ID: <CAEaD8JNYjH1whOLxoqcU6hH2FM297KpQtREb3SE7kVZzk93KiA@mail.gmail.com>
Subject: Re: gzio/http problem (was: [PATCH] Rewrite and fix grub_bufio_read())
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1146a17e3a32260531929200
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22c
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
X-List-Received-Date: Thu, 28 Apr 2016 21:54:36 -0000

--001a1146a17e3a32260531929200
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

HTTP code should never return short reads. The whole subsystem relies on
never having short reads from any fs or network driver

Le ven. 29 avr. 2016 09:30, Stefan Fritsch <sf@sfritsch.de> a =C3=A9crit :

> On Thursday 28 April 2016 21:52:27, Stefan Fritsch wrote:
> > You are right, I was misreading the second part of the code with
> > the  direct read. Now I wonder why the patch helped with our
> > problem. I will do some more debugging.
>
> The real problem seems to be that http sometimes (depending on network
> timing?) returns short reads but gzio does not check how many bytes
> have actually been read. The looping in my patch for grub_bufio_read()
> fixed this by never returning a short read.
>
> I guess two things should be fixed: gzio should check the return value
> of grub_file_read(), and (assuming that other code depends on there
> not being short reads, too) http should be fixed. Or maybe
> grub_file_read() should get a loop that ensures that there are no
> short reads?
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1146a17e3a32260531929200
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">HTTP code should never return short reads. The whole subsyst=
em relies on never having short reads from any fs or network driver</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le ven. 29 avr. 2016 09:30,=
 Stefan Fritsch &lt;<a href=3D"mailto:sf@sfritsch.de">sf@sfritsch.de</a>&gt=
; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Thursday 2=
8 April 2016 21:52:27, Stefan Fritsch wrote:<br>
&gt; You are right, I was misreading the second part of the code with<br>
&gt; the=C2=A0 direct read. Now I wonder why the patch helped with our<br>
&gt; problem. I will do some more debugging.<br>
<br>
The real problem seems to be that http sometimes (depending on network<br>
timing?) returns short reads but gzio does not check how many bytes<br>
have actually been read. The looping in my patch for grub_bufio_read()<br>
fixed this by never returning a short read.<br>
<br>
I guess two things should be fixed: gzio should check the return value<br>
of grub_file_read(), and (assuming that other code depends on there<br>
not being short reads, too) http should be fixed. Or maybe<br>
grub_file_read() should get a loop that ensures that there are no<br>
short reads?<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a1146a17e3a32260531929200--

