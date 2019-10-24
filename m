Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNfko-0005GI-0V
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2019 12:14:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55279)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iNfkk-00055r-E4
 for grub-devel@gnu.org; Thu, 24 Oct 2019 12:14:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iNfkh-0005ie-LY
 for grub-devel@gnu.org; Thu, 24 Oct 2019 12:14:21 -0400
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:35090)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iNfkh-0005iK-CW
 for grub-devel@gnu.org; Thu, 24 Oct 2019 12:14:19 -0400
Received: by mail-ed1-x541.google.com with SMTP id k2so8399683edx.2
 for <grub-devel@gnu.org>; Thu, 24 Oct 2019 09:14:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=rbYZRDymu7KEljqFgkch269tF2pTk1aD9dm+H3UVTPs=;
 b=F9zgBTTgPoqpf7x+u5myG+FUCF0t+pzT19g+Ra3GIbINhrrybsDEQpAj6/+LOitkH2
 G+UqYhbHaxR35MoLNlRRblowrh1sG3BB8wwyW5+lrB2HUZqzEY/eg5tfkMLk5+m9H98d
 QM5xlOQSW+nYW7ae4/5QbGqrnhvx/e5P53puvbsX0YYTUHWxecrax/SYGMrL8KOkidCs
 oJPZqq/GPpjO0YVRRZGFunkS3vr4jo4FTtqfndr0Bo+QyzTUiHhm+NCQRsypIPsEuLUn
 IJ5x8EmwKnSyemOMWZGsLVUdn1o0q5lQQxxioHcTy5H0pRHp0kNgEhErvQ3pj2yUihof
 7IyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=rbYZRDymu7KEljqFgkch269tF2pTk1aD9dm+H3UVTPs=;
 b=M68YuBf0U+eOVWDXDHL2NVhdVPFRtJu07J1/zXRiPWzZzo3kRiuUwZmnvRqasjUkJ3
 epe+OPFW836B4mweAC4pA0jNZzAN0xZrnhugYcYsSwpeCT6KHgLhR8SfEKkUbN3I8d1G
 vrbesw4bsgTaL2dJYHTbjiW8TXnPLsW5eJrThCUJ11+WCpY45Pp/yv7eUJRVhQsXPt5X
 vtUjkPnPdGoE/88dGG6halPsU4Nu+4p93nJzbDjFhewvdwSYaytjWfcPGHXBOrG75bYG
 FNLtCYeSoKZ8r8EgT46aE/wwUPzlonJBtD0SHOF0W64BLKp6tnkwihx63on4fTrPWS5D
 th5Q==
X-Gm-Message-State: APjAAAX5LmyaYk3+GGRGdaDtRA/QnksKlbgpsoDsgD2rxJn4xc5JTon4
 FdfJk4E2L4bjJxxkfgur/OZYoCoGKetFAr6XbvfH1oC1xLI=
X-Google-Smtp-Source: APXvYqzd2HStAMbHjzT3j7MvR9tL5F9U4jACCGFgGBcXtmcqWI5rq5y0QSgQWcf+21qHV2EdB0/JmItQh1m/zFx+TQ8=
X-Received: by 2002:a17:906:edd7:: with SMTP id
 sb23mr22633721ejb.168.1571933657671; 
 Thu, 24 Oct 2019 09:14:17 -0700 (PDT)
MIME-Version: 1.0
References: <20191018123901.13945-1-javierm@redhat.com>
 <20191023101406.yrrlihinqlblkmyx@tomti.i.net-space.pl>
 <183c3cc5-cf99-ceae-49d7-a80834495221@upv.es>
 <d593ac91-b38f-b4b1-e8fe-50efbc7b2a3f@upv.es>
 <20191024150427.4tig22aqw6clbci5@tomti.i.net-space.pl>
In-Reply-To: <20191024150427.4tig22aqw6clbci5@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 24 Oct 2019 18:14:04 +0200
Message-ID: <CAEaD8JOa1K2HojQFNTe6APyKHOJ6ctFm6UrbQwz7OOWm6Xo9TQ@mail.gmail.com>
Subject: Re: [PATCH] Fix security issue when reading username and password
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000046afa80595aa5343"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::541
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
X-List-Received-Date: Thu, 24 Oct 2019 16:14:25 -0000

--00000000000046afa80595aa5343
Content-Type: text/plain; charset="UTF-8"

On Thu, 24 Oct 2019, 18:11 Daniel Kiper, <dkiper@net-space.pl> wrote:

> Hi Hector,
>
> On Thu, Oct 24, 2019 at 03:22:43PM +0100, Hector Marco wrote:
> > Hello Daniel,
> >
> > Something went wrong in my last email, what I wanted to say is:
> >
> > The patch prevents that "cur_len" underflows. No negative values for
> > "cur_len" so no way to underflow the "cur_len" variable and therefore no
> > vulnerability.
>
> First of all cur_len is unsigned. So, it does not get negative values at
> all. Though even it was signed I cannot see where in the code it can get
> negative value. Am I missing something?
>
It's an old bug that is already fixed. "Signedness" in C is irrelevant. It
got negative/very large previously and overwrote some stack. But it's long
since fixed

>
> Daniel
>
> > Hector.
> >
> >
> > On 24/10/2019 15:13, Hector Marco wrote:
> > > Hello Daniel,
> > >
> > > The patch prevents that "cur_len" underflows. No negative values for
> > > "cur_len" so way to underflow the "cur_len" variable and therefore
> > >
> > > I hope this helps,
> > >
> > > Hector.
> > >
> > >
> > >
> > > On 23/10/2019 11:14, Daniel Kiper wrote:
> > >> On Fri, Oct 18, 2019 at 02:39:01PM +0200, Javier Martinez Canillas
> wrote:
> > >>> From: Hector Marco-Gisbert <hecmargi@upv.es>
> > >>>
> > >>>   This patch fixes two integer underflows at:
> > >>>     * grub-core/lib/crypto.c
> > >>>     * grub-core/normal/auth.c
> > >>>
> > >>> Resolves: CVE-2015-8370
> > >>>
> > >>> Signed-off-by: Hector Marco-Gisbert <hecmargi@upv.es>
> > >>> Signed-off-by: Ismael Ripoll-Ripoll <iripoll@disca.upv.es>
> > >>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> > >>> ---
> > >>>
> > >>>  grub-core/lib/crypto.c  | 2 +-
> > >>>  grub-core/normal/auth.c | 2 +-
> > >>>  2 files changed, 2 insertions(+), 2 deletions(-)
> > >>>
> > >>> diff --git a/grub-core/lib/crypto.c b/grub-core/lib/crypto.c
> > >>> index ca334d5a40e..e6c78d16d39 100644
> > >>> --- a/grub-core/lib/crypto.c
> > >>> +++ b/grub-core/lib/crypto.c
> > >>> @@ -468,7 +468,7 @@ grub_password_get (char buf[], unsigned buf_size)
> > >>>     break;
> > >>>   }
> > >>>
> > >>> -      if (key == '\b')
> > >>> +      if (key == '\b' && cur_len)
> > >>>   {
> > >>>     if (cur_len)
> > >>>       cur_len--;
> > >>> diff --git a/grub-core/normal/auth.c b/grub-core/normal/auth.c
> > >>> index 6be678c0de1..c35ce972473 100644
> > >>> --- a/grub-core/normal/auth.c
> > >>> +++ b/grub-core/normal/auth.c
> > >>> @@ -172,7 +172,7 @@ grub_username_get (char buf[], unsigned buf_size)
> > >>>     break;
> > >>>   }
> > >>>
> > >>> -      if (key == GRUB_TERM_BACKSPACE)
> > >>> +      if (key == GRUB_TERM_BACKSPACE && cur_len)
> > >>>   {
> > >>>     if (cur_len)
> > >>>       {
> > >>
> > >> TBH, I do not understand how this patch helps. It only delays continue
> > >> execution to the next "if (!grub_isprint (key))" if cur_len == 0.
> > >>
> > >> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000046afa80595aa5343
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Thu, 24 Oct 2019, 18:11 Daniel Kiper, &lt;<a href=
=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; wrote:<br></div=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex">Hi Hector,<br>
<br>
On Thu, Oct 24, 2019 at 03:22:43PM +0100, Hector Marco wrote:<br>
&gt; Hello Daniel,<br>
&gt;<br>
&gt; Something went wrong in my last email, what I wanted to say is:<br>
&gt;<br>
&gt; The patch prevents that &quot;cur_len&quot; underflows. No negative va=
lues for<br>
&gt; &quot;cur_len&quot; so no way to underflow the &quot;cur_len&quot; var=
iable and therefore no<br>
&gt; vulnerability.<br>
<br>
First of all cur_len is unsigned. So, it does not get negative values at<br=
>
all. Though even it was signed I cannot see where in the code it can get<br=
>
negative value. Am I missing something?<br></blockquote></div></div><div di=
r=3D"auto">It&#39;s an old bug that is already fixed. &quot;Signedness&quot=
; in C is irrelevant. It got negative/very large previously and overwrote s=
ome stack. But it&#39;s long since fixed</div><div dir=3D"auto"><div class=
=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Daniel<br>
<br>
&gt; Hector.<br>
&gt;<br>
&gt;<br>
&gt; On 24/10/2019 15:13, Hector Marco wrote:<br>
&gt; &gt; Hello Daniel,<br>
&gt; &gt;<br>
&gt; &gt; The patch prevents that &quot;cur_len&quot; underflows. No negati=
ve values for<br>
&gt; &gt; &quot;cur_len&quot; so way to underflow the &quot;cur_len&quot; v=
ariable and therefore<br>
&gt; &gt;<br>
&gt; &gt; I hope this helps,<br>
&gt; &gt;<br>
&gt; &gt; Hector.<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; On 23/10/2019 11:14, Daniel Kiper wrote:<br>
&gt; &gt;&gt; On Fri, Oct 18, 2019 at 02:39:01PM +0200, Javier Martinez Can=
illas wrote:<br>
&gt; &gt;&gt;&gt; From: Hector Marco-Gisbert &lt;<a href=3D"mailto:hecmargi=
@upv.es" target=3D"_blank" rel=3D"noreferrer">hecmargi@upv.es</a>&gt;<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0This patch fixes two integer underflows at:<b=
r>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0* grub-core/lib/crypto.c<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0* grub-core/normal/auth.c<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; Resolves: CVE-2015-8370<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; Signed-off-by: Hector Marco-Gisbert &lt;<a href=3D"mailto=
:hecmargi@upv.es" target=3D"_blank" rel=3D"noreferrer">hecmargi@upv.es</a>&=
gt;<br>
&gt; &gt;&gt;&gt; Signed-off-by: Ismael Ripoll-Ripoll &lt;<a href=3D"mailto=
:iripoll@disca.upv.es" target=3D"_blank" rel=3D"noreferrer">iripoll@disca.u=
pv.es</a>&gt;<br>
&gt; &gt;&gt;&gt; Signed-off-by: Javier Martinez Canillas &lt;<a href=3D"ma=
ilto:javierm@redhat.com" target=3D"_blank" rel=3D"noreferrer">javierm@redha=
t.com</a>&gt;<br>
&gt; &gt;&gt;&gt; ---<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;=C2=A0 grub-core/lib/crypto.c=C2=A0 | 2 +-<br>
&gt; &gt;&gt;&gt;=C2=A0 grub-core/normal/auth.c | 2 +-<br>
&gt; &gt;&gt;&gt;=C2=A0 2 files changed, 2 insertions(+), 2 deletions(-)<br=
>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; diff --git a/grub-core/lib/crypto.c b/grub-core/lib/crypt=
o.c<br>
&gt; &gt;&gt;&gt; index ca334d5a40e..e6c78d16d39 100644<br>
&gt; &gt;&gt;&gt; --- a/grub-core/lib/crypto.c<br>
&gt; &gt;&gt;&gt; +++ b/grub-core/lib/crypto.c<br>
&gt; &gt;&gt;&gt; @@ -468,7 +468,7 @@ grub_password_get (char buf[], unsign=
ed buf_size)<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0break;<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0}<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 if (key =3D=3D &#39;\b&#39;)<br>
&gt; &gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (key =3D=3D &#39;\b&#39; &amp;&a=
mp; cur_len)<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0{<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0if (cur_len)<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0cur_len--;<br>
&gt; &gt;&gt;&gt; diff --git a/grub-core/normal/auth.c b/grub-core/normal/a=
uth.c<br>
&gt; &gt;&gt;&gt; index 6be678c0de1..c35ce972473 100644<br>
&gt; &gt;&gt;&gt; --- a/grub-core/normal/auth.c<br>
&gt; &gt;&gt;&gt; +++ b/grub-core/normal/auth.c<br>
&gt; &gt;&gt;&gt; @@ -172,7 +172,7 @@ grub_username_get (char buf[], unsign=
ed buf_size)<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0break;<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0}<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 if (key =3D=3D GRUB_TERM_BACKSPACE)=
<br>
&gt; &gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (key =3D=3D GRUB_TERM_BACKSPACE =
&amp;&amp; cur_len)<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0{<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0if (cur_len)<br>
&gt; &gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; TBH, I do not understand how this patch helps. It only delays=
 continue<br>
&gt; &gt;&gt; execution to the next &quot;if (!grub_isprint (key))&quot; if=
 cur_len =3D=3D 0.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Daniel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000046afa80595aa5343--

