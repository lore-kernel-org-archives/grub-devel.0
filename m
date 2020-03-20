Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jF5ym-0008Ay-77
	for mharc-grub-devel@gnu.org; Thu, 19 Mar 2020 20:57:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56377)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dimitri.ledkov@surgut.co.uk>) id 1jF5yj-0008Ap-GF
 for grub-devel@gnu.org; Thu, 19 Mar 2020 20:57:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dimitri.ledkov@surgut.co.uk>) id 1jF5yh-0002K5-UN
 for grub-devel@gnu.org; Thu, 19 Mar 2020 20:57:37 -0400
Received: from mail-oi1-f172.google.com ([209.85.167.172]:35733)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <dimitri.ledkov@surgut.co.uk>)
 id 1jF5yh-0002Ha-Ob
 for grub-devel@gnu.org; Thu, 19 Mar 2020 20:57:35 -0400
Received: by mail-oi1-f172.google.com with SMTP id k8so4887331oik.2
 for <grub-devel@gnu.org>; Thu, 19 Mar 2020 17:57:35 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=I/GU71Wvl9e75ixsYUzPCDZQUy/QbOmZCZljtwIJvms=;
 b=qNXj7822Vj+FPJAFeZDp41xhJ13w3akS6qd40VOjjiDO73+RJMSu4JlTL3qYHZ3AOL
 k7ToFg9EU3vl3ncXqDGpMbMb1uvo570qs2FygH0sVHtyikHHE8dpuApKetYJDY8EGp8e
 sJFwdWUj68t3KfAbC5SeVBBJNegAnEacCoDMszRWnhpKgCnUi172RYawPDlfVGROn2nS
 TrAn7ewxMcjbTkkxdgASCM7yV9ryrLbBj2+aCin52/wIoaTmZD2RK7BOsLBtQpf6hApH
 aS+J50x3G9/N+zDwDp4YCo77761qxkCbFVpVRu5HJpoao5PC2PEbk73uFlT2NgTFfOUt
 SfFA==
X-Gm-Message-State: ANhLgQ07ZM5riPeSgs1r+rIhIKs6pWg2RRNNKHv07/0WWUpr9iRXYoAw
 DtHU/67D5WL5/rkNFwxwbe5OkN6sWDf45Lj0+BoJCs93AHw=
X-Google-Smtp-Source: ADFU+vuwPXEL5QUjjTgkxRrZxnpsZ6wDBR7haBINOLtfHxi9DA+ms4B6ey9vbFfihqifw/Z3iVoI/edUzxWAQQ9u4D4=
X-Received: by 2002:aca:4d8:: with SMTP id 207mr4447479oie.70.1584665854277;
 Thu, 19 Mar 2020 17:57:34 -0700 (PDT)
MIME-Version: 1.0
References: <e79db980-de26-ddba-0807-f0f9d5b0864a@gmail.com>
In-Reply-To: <e79db980-de26-ddba-0807-f0f9d5b0864a@gmail.com>
From: Dimitri John Ledkov <xnox@ubuntu.com>
Date: Fri, 20 Mar 2020 00:57:21 +0000
Message-ID: <CANBHLUjgZ90OauaNs+uZS8Ck2kC20SSqjiZR1=xU=tLxZOAMZQ@mail.gmail.com>
Subject: Re: are posix-shell-compliant continuation lines valid/supported, or
 not, in /etc/default/grub ?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000550ccd05a13ec5fa"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 209.85.167.172
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 20 Mar 2020 00:57:39 -0000

--000000000000550ccd05a13ec5fa
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Have you opened a launchpad bug report against the grub2 package with both
configs before and after? What is the bug number there?

In general, we do parse and rewrite configs using debconf which is Perl / C
/ Shell processing using tools external to grub. In general, we advise to
customize via grub.d drop-in files instead of modifying etc/default/grub
file itself.

This is a bit out of scope for the upstream mailing list, as debconf
integration is downstream specific on Ubuntu/Debian systems.

On Thu, 19 Mar 2020, 21:20 PGNet Dev, <pgnet.dev@gmail.com> wrote:

> a recent grub package update, in ubuntu 18LTS, is breaking
> /etc/default/grub by mangling/overwriting users' entries, in the specific
> case of using continuation lines in the file/config. and, subsequently, t=
he
> upgrade process on these servers.
>
> as stated clearly at
>
>
> https://www.gnu.org/software/grub/manual/grub/html_node/Simple-configurat=
ion.html#Simple-configuration-handling
>
>         "...
>         The file /etc/default/grub controls the operation of
> grub-mkconfig. It is sourced by a shell script, and so must be valid POSI=
X
> shell input; normally, it will just be a sequence of =E2=80=98KEY=3Dvalue=
=E2=80=99 lines, but
> if the value contains spaces or other special characters then it must be
> quoted
>         ..."
>
> per POSIX
>
>
> https://pubs.opengroup.org/onlinepubs/9699919799/utilities/V3_chap02.html=
#tag_18_02_01
>
>         "...
>         Escape Character (Backslash)
>
>         A <backslash> that is not quoted shall preserve the literal value
> of the following character, with the exception of a <newline>. If a
> <newline> follows the <backslash>, the shell shall interpret this as line
> continuation. The <backslash> and <newline> shall be removed before
> splitting the input into tokens. Since the escaped <newline> is removed
> entirely from the input and is not replaced by any white space, it cannot
> serve as a token separator.
>
>         ..."
>
> all that's to say that continuation lines appear to be supported in
> posix-shell-compliant /etc/default/grub
>
> they've been in use here, on 100s of servers, in grub configs for ages.
>
> with grub 2.04 on other, non Ubu OS, it continues to work fine.
>
> re: the use of continuation lines, ubu dev states that
>
>         "Regardless of what the POSIX spec says, this is highly unusual
> abuse of POSIX shell semantics, and I do not see a need to support it"
>
> it'd be useful/helpful to get clear on what the 'official' grub project
> support for use of posix-shell-compliant continuation lines is ...
>
> are they 'supported' as valid use in /etc/default/grub, or not?
>
> also useful to know/understand whether any grub update can/should mangle =
a
> user's /etc/default/grub.  allowed? expected?
>
> thx!
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000550ccd05a13ec5fa
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Have you opened a launchpad bug report against the grub2 =
package with both configs before and after? What is the bug number there?<d=
iv dir=3D"auto"><br></div><div dir=3D"auto">In general, we do parse and rew=
rite configs using debconf which is Perl / C / Shell processing using tools=
 external to grub. In general, we advise to customize via grub.d drop-in fi=
les instead of modifying etc/default/grub file itself.</div><div dir=3D"aut=
o"><br></div><div dir=3D"auto">This is a bit out of scope for the upstream =
mailing list, as debconf integration is downstream specific on Ubuntu/Debia=
n systems.</div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">On Thu, 19 Mar 2020, 21:20 PGNet Dev, &lt;<a href=3D"mailto=
:pgnet.dev@gmail.com">pgnet.dev@gmail.com</a>&gt; wrote:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex">a recent grub package update, in ubuntu 18LTS, is bre=
aking /etc/default/grub by mangling/overwriting users&#39; entries, in the =
specific case of using continuation lines in the file/config. and, subseque=
ntly, the upgrade process on these servers.<br>
<br>
as stated clearly at<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"https://www.gnu.org/software/grub/ma=
nual/grub/html_node/Simple-configuration.html#Simple-configuration-handling=
" rel=3D"noreferrer noreferrer" target=3D"_blank">https://www.gnu.org/softw=
are/grub/manual/grub/html_node/Simple-configuration.html#Simple-configurati=
on-handling</a><br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;...<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 The file /etc/default/grub controls the operati=
on of grub-mkconfig. It is sourced by a shell script, and so must be valid =
POSIX shell input; normally, it will just be a sequence of =E2=80=98KEY=3Dv=
alue=E2=80=99 lines, but if the value contains spaces or other special char=
acters then it must be quoted<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ...&quot;<br>
<br>
per POSIX<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"https://pubs.opengroup.org/onlinepub=
s/9699919799/utilities/V3_chap02.html#tag_18_02_01" rel=3D"noreferrer noref=
errer" target=3D"_blank">https://pubs.opengroup.org/onlinepubs/9699919799/u=
tilities/V3_chap02.html#tag_18_02_01</a><br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;...<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Escape Character (Backslash)<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 A &lt;backslash&gt; that is not quoted shall pr=
eserve the literal value of the following character, with the exception of =
a &lt;newline&gt;. If a &lt;newline&gt; follows the &lt;backslash&gt;, the =
shell shall interpret this as line continuation. The &lt;backslash&gt; and =
&lt;newline&gt; shall be removed before splitting the input into tokens. Si=
nce the escaped &lt;newline&gt; is removed entirely from the input and is n=
ot replaced by any white space, it cannot serve as a token separator.<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ...&quot;<br>
<br>
all that&#39;s to say that continuation lines appear to be supported in pos=
ix-shell-compliant /etc/default/grub<br>
<br>
they&#39;ve been in use here, on 100s of servers, in grub configs for ages.=
<br>
<br>
with grub 2.04 on other, non Ubu OS, it continues to work fine.<br>
<br>
re: the use of continuation lines, ubu dev states that <br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Regardless of what the POSIX spec says, t=
his is highly unusual abuse of POSIX shell semantics, and I do not see a ne=
ed to support it&quot;<br>
<br>
it&#39;d be useful/helpful to get clear on what the &#39;official&#39; grub=
 project support for use of posix-shell-compliant continuation lines is ...=
<br>
<br>
are they &#39;supported&#39; as valid use in /etc/default/grub, or not? <br=
>
<br>
also useful to know/understand whether any grub update can/should mangle a =
user&#39;s /etc/default/grub.=C2=A0 allowed? expected?<br>
<br>
thx!<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000550ccd05a13ec5fa--

