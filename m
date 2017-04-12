Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cyOZf-000227-4j
	for mharc-grub-devel@gnu.org; Wed, 12 Apr 2017 16:09:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55592)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cyOZb-0001zz-KQ
	for grub-devel@gnu.org; Wed, 12 Apr 2017 16:09:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cyOZa-00044h-KI
	for grub-devel@gnu.org; Wed, 12 Apr 2017 16:09:03 -0400
Received: from mail-yb0-x22c.google.com ([2607:f8b0:4002:c09::22c]:36000)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cyOZa-00043y-FH
	for grub-devel@gnu.org; Wed, 12 Apr 2017 16:09:02 -0400
Received: by mail-yb0-x22c.google.com with SMTP id i124so9205300ybc.3
	for <grub-devel@gnu.org>; Wed, 12 Apr 2017 13:09:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=mAT5oPMk/J/x5KLX1pekyTDSUiMiIxUA6XLmLWOmucM=;
	b=DfOySOcZ8gesEMq03wC5clAiNHbsUAT5d2cQGvwWv7gBV6U18V1GQ2Qr6BG5MizMmN
	9O0DE5VMtEG4XGhlwmTRMJyPvQQXfSQw75Z7XGSphaleZB5nsx9Uigp2yNXXdvQHC6XB
	WBcUzPJutOr49TFozKqp5kjdhDwjC3lJ1otH9IyiPnqr/FQCUU9So9igKHz5JjpUwy5a
	fAYXJF+kx9xP+MiKm+WZM/rOcYrCdUnX6ocsUmjuvmOqkP+dWswSUUQ6RqV/vk7Xio8b
	GyUFso4vAgKABDy86zoTKx5xlFJWBqyT6xS926cCjj+dfuvRcSU4hQmQBLgRYrXkS6rh
	O/7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=mAT5oPMk/J/x5KLX1pekyTDSUiMiIxUA6XLmLWOmucM=;
	b=OYwuHmepWQ+qD53tkajPPcKZn9eDCOJ/njZ26lYGYeV2R1wrEFhZnTqVuFbdaTpV28
	1JpHHGEzK0u7AwcL/l7IyetH9F/ib6BHkD71sX/ruByP3jWhuXAeuJ96n21rFVpoolZN
	/XNLllhvAHJHfOx6EOnRfOGAPEADo78+tfoe7gk/sJxszqVyAx4Nq/GpgVmn3WHa8G7k
	zpN6EUme52czJ86B6dqyhLEvVVUFs383VdurQHsN/6d/XjPckoR9Ou029Zb8+uXdkc3i
	rxG1DH911fYoFhCs0JY13ChfPLqu9HHg7E+xjbd8tuyF8O6WkCvFMkwBLIwXRj06o1SC
	oiTg==
X-Gm-Message-State: AFeK/H1Ygn7qFqO7YTL0ZEreq1O5KqKO7+mcsvR9mNs3PC7mn0EKkWaFo3dFWY37xsq9qe1I3deePM8LI9WSFw==
X-Received: by 10.37.194.5 with SMTP id s5mr41207613ybf.136.1492027741792;
	Wed, 12 Apr 2017 13:09:01 -0700 (PDT)
MIME-Version: 1.0
References: <mailman.37.1492012806.25481.grub-devel@gnu.org>
	<b8a0d3f7-6e88-5058-5b90-6036d721770c@gmail.com>
In-Reply-To: <b8a0d3f7-6e88-5058-5b90-6036d721770c@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 12 Apr 2017 20:08:51 +0000
Message-ID: <CAEaD8JMjPFNfw88ZZwN4p4=uhx7gZr38cYsmzh4kvm9dxh4-Eg@mail.gmail.com>
Subject: Re: Contributions
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114d88048b806c054cfdc77f
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::22c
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
X-List-Received-Date: Wed, 12 Apr 2017 20:09:04 -0000

--001a114d88048b806c054cfdc77f
Content-Type: text/plain; charset=UTF-8

On Thu, Apr 13, 2017, 04:25 Nicole <nicole.king464@gmail.com> wrote:

> I've looked carefully at both the parser and the lexer. It's a long
> while since I've used either of these tools, but I can find no reference
> to anything that does arithmetic. The only instance of plus signs that I
> can find are in the regular expressions and in the C code. There appears
> to be no provision to recognise a "$((" - the parser seems to expect
> only a variable name (with or without enclosing braces). "$[" is used
> for arrays in bash - in any case the lexer doesn't recognise it.
>
I think you misunderstood me. The is no arithmetic currently. What I meant
is that they may be better integrated if they are done using bash syntax
rather than by having a separate command.

>
> Nicole
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114d88048b806c054cfdc77f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Apr 13, 2017, 0=
4:25 Nicole &lt;<a href=3D"mailto:nicole.king464@gmail.com">nicole.king464@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">I&#39;ve=
 looked carefully at both the parser and the lexer. It&#39;s a long<br clas=
s=3D"gmail_msg">
while since I&#39;ve used either of these tools, but I can find no referenc=
e<br class=3D"gmail_msg">
to anything that does arithmetic. The only instance of plus signs that I<br=
 class=3D"gmail_msg">
can find are in the regular expressions and in the C code. There appears<br=
 class=3D"gmail_msg">
to be no provision to recognise a &quot;$((&quot; - the parser seems to exp=
ect<br class=3D"gmail_msg">
only a variable name (with or without enclosing braces). &quot;$[&quot; is =
used<br class=3D"gmail_msg">
for arrays in bash - in any case the lexer doesn&#39;t recognise it.<br cla=
ss=3D"gmail_msg"></blockquote></div><div>I think you misunderstood me. The =
is no arithmetic currently. What I meant is that they may be better integra=
ted if they are done using bash syntax rather than by having a separate com=
mand.</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
Nicole<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a114d88048b806c054cfdc77f--

