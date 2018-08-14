Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fpUpE-0002WP-SO
	for mharc-grub-devel@gnu.org; Tue, 14 Aug 2018 04:37:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46267)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1fpUpC-0002Vu-5G
	for grub-devel@gnu.org; Tue, 14 Aug 2018 04:37:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1fpUpB-0004jl-5Z
	for grub-devel@gnu.org; Tue, 14 Aug 2018 04:37:10 -0400
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533]:37253)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1fpUpA-0004j9-T0
	for grub-devel@gnu.org; Tue, 14 Aug 2018 04:37:09 -0400
Received: by mail-ed1-x533.google.com with SMTP id b10-v6so9689466eds.4
	for <grub-devel@gnu.org>; Tue, 14 Aug 2018 01:37:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=8ScRVB7gHYeljaXlg4SaGRTD68qcxMcOiI6xusaHQkg=;
	b=mFdPtPnJ+GMMrb4Ye5QfAZea6l3++gdVDuxlZPseSucINXMo//xGQycjWaoxb+OG7h
	csFF3rUV9OZ14p+YxnG6H1XhRQhjYtnu8L704mCdHQMlfRVm2stWB5Gv+k2zGyYfl0L+
	QvrEwY2xmrDu3Fs3/iNxeMYB8m0Y1phK+2zReW9na2lxI3Q77VUzDDAPm8pf/o3Uu85/
	+w+2uboMsHOImkH7rs3oc+uuPnPxP3oyRyGT+yoifJusMh8CXoa0BqUeNWOnbIDP1UIp
	IZqfg3z+mlq7lVrpwXz1V4pbWtAh7ZpO6oCMJqJI0xcQNNfqtO/Miz6u9ba9x2Rmc5N5
	x2Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=8ScRVB7gHYeljaXlg4SaGRTD68qcxMcOiI6xusaHQkg=;
	b=IJC9ma7srG71V8Q74FnuRCQAWbA5Xe2rtBsiMF0/DxlM+KzjkhqA26eDOCyVUurLdI
	ikqhIfiakpAaqGSJ5eCBfh0ipmVhDfkyC2zYjT//cBLiiDYajfuifjcLoSJEucxtzyjq
	wVUFId6nlGdxBYW6F/mvVrzyFdtiBuesoJbw2KgwvRZ94j60FGL0XfmLJA40U+hT6RLe
	XLSaMilj90sRmBo3CGeja6gdTagUGEN4q/BmWIFULsphMR5Qve1lMHfxAlQP5zHqtG0y
	le/SZ2cHg4thrrQNzhO5EtQrmzu01iiV2MuvEgPkGKlmkrSqSuk5r6nXcYZtYIA35Ltc
	90cA==
X-Gm-Message-State: AOUpUlEm7knnxPizdvYBqAkBGHBwZC5qFxtomGN69gliVGMYKz5FMdZa
	wx9QJ6MnhqV1831ZTfPuXGp0lLq7B+c1TwzkW4OLY73u
X-Google-Smtp-Source: AA+uWPxk+dz7WMO0XRci7o0L988Nvfsf0otqSH274y/ihongn3VPuMQHhQGCPaBGU1oXR2MkyC3LMsatAQhtywFL/j4=
X-Received: by 2002:a50:9704:: with SMTP id
	c4-v6mr26255565edb.246.1534235827130; 
	Tue, 14 Aug 2018 01:37:07 -0700 (PDT)
MIME-Version: 1.0
References: <72c25ae5-3294-8bb0-4716-9044ff4b46f8@cn.fujitsu.com>
In-Reply-To: <72c25ae5-3294-8bb0-4716-9044ff4b46f8@cn.fujitsu.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 14 Aug 2018 10:36:55 +0200
Message-ID: <CAEaD8JOUy_X3D4TnBrBfuNDniO_6uQ1fiZ98cRpLmi3ChSFH5Q@mail.gmail.com>
Subject: Re: questions about relocator16.S
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000007a584d0573611d9e"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::533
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
X-List-Received-Date: Tue, 14 Aug 2018 08:37:11 -0000

--0000000000007a584d0573611d9e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=B2=D1=82, 14 =D0=B0=D0=B2=D0=B3. 2018 =D0=B3., 9:11 Cao jin <caoj.fnst@=
cn.fujitsu.com>:

> Hi,
>
>   I am learning these code, and now have 2 questions:
>
> 1. at the bottom of relocator_common.S, there is:
>
> LOCAL(jump_vector):
>         /* Jump location. Is filled by the code */
>         .long   0
>         .long   CODE_SEGMENT
>
> Since it is offset & segment selector value, why is not ".word
> CODE_SEGMENT", is there any subtle difference?
>
i386 is little endian, so effectively it just reserves 2 bytes more and
fills them with zeros.

>
> 2. in relocator16.S, after "RELOAD_GDT", the other segment registers are
> updated two times with DATA_SEGMENT & PSEUDO_REAL_DSEG, they are pretty
> close, there is no memory read/write between them, so why we need the
> updates with DATA_SEGMENT?
>
It's derived from older code that may have had accesses there. But it was
tested on many CPUs and changing it risks triggering obscure bug in an
obscure CPU

>
> --
> Sincerely,
> Cao jin
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000007a584d0573611d9e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">=D0=B2=D1=82, 14 =D0=B0=
=D0=B2=D0=B3. 2018 =D0=B3., 9:11 Cao jin &lt;<a href=3D"mailto:caoj.fnst@cn=
.fujitsu.com">caoj.fnst@cn.fujitsu.com</a>&gt;:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">Hi,<br>
<br>
=C2=A0 I am learning these code, and now have 2 questions:<br>
<br>
1. at the bottom of relocator_common.S, there is:<br>
<br>
LOCAL(jump_vector):<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Jump location. Is filled by the code */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .long=C2=A0 =C2=A00<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 .long=C2=A0 =C2=A0CODE_SEGMENT<br>
<br>
Since it is offset &amp; segment selector value, why is not &quot;.word<br>
CODE_SEGMENT&quot;, is there any subtle difference?<br></blockquote></div><=
div>i386 is little endian, so effectively it just reserves 2 bytes more and=
 fills them with zeros.</div><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
<br>
2. in relocator16.S, after &quot;RELOAD_GDT&quot;, the other segment regist=
ers are<br>
updated two times with DATA_SEGMENT &amp; PSEUDO_REAL_DSEG, they are pretty=
<br>
close, there is no memory read/write between them, so why we need the<br>
updates with DATA_SEGMENT?<br></blockquote></div><div>It&#39;s derived from=
 older code that may have had accesses there. But it was tested on many CPU=
s and changing it risks triggering obscure bug in an obscure CPU</div><div =
class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
-- <br>
Sincerely,<br>
Cao jin<br>
<br>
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

--0000000000007a584d0573611d9e--

