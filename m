Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bmoRD-0008NB-MG
	for mharc-grub-devel@gnu.org; Wed, 21 Sep 2016 16:48:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48350)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1bmoRA-0008Hs-7I
	for grub-devel@gnu.org; Wed, 21 Sep 2016 16:48:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1bmoR7-0002qo-W6
	for grub-devel@gnu.org; Wed, 21 Sep 2016 16:48:11 -0400
Received: from mail-it0-x230.google.com ([2607:f8b0:4001:c0b::230]:35761)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1bmoR7-0002fP-LR
	for grub-devel@gnu.org; Wed, 21 Sep 2016 16:48:09 -0400
Received: by mail-it0-x230.google.com with SMTP id r192so139268575ita.0
	for <grub-devel@gnu.org>; Wed, 21 Sep 2016 13:47:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=J+BMxblXnLr+ZXbdK96TSjomhdtLGyvUChHlSHC8YXo=;
	b=PoP+G/OWwvOL9Z394IJ/wjarOz1yHhjQoEeq/lPJrWtLhMvIOY7ogYHOh6rixzNGZc
	e/Lzj3+Y9CK6FMSrqZWeMUaAb5N91goteDwat4EaguMLkAF83NJrMJBD0YSnmoAveCCv
	S5vN/R+ibpOzAIrTsP/H9ITCDVTcg+38HdVG22EPXNxrKln7Ut2c/54h7wj0Uq2feaFi
	5DGr+VksfodVO4c3sH5ClJhWqZVjsTFadaUJA/sHVgDPN7lImexECQCp7cEtPtqX1kwj
	JUsaLFzN/fu5AgvwsRtiT+NAFpErkELnS9DdN/NX3Ztx8g+dZuVT1pZQfaAQl52Keyt4
	4r4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=J+BMxblXnLr+ZXbdK96TSjomhdtLGyvUChHlSHC8YXo=;
	b=V5ubG6EBfvcsHljr2VjlRa5OvLYoB6d/VnlnDyviRV9nO8j0k6VkKHnNs3w/lMu3qf
	qHDNQSw4W7ISZRo3QYhYFt7oMVZxuafNpBDg6Eyslazw/HWZwgKAxS4QBtmtoKKvVxzD
	0fl14QhTrF99fhUJMYrWRAQ8RtMJkU4+nxNX1lN/UKgaAcooWXVZpQaVLBx4XvyhjdW3
	EnGuILYiJiQIG4bxphx1xakE/jlalJdk1BCJyxLuQMrfWZ2tOJ322UwzMDb3wHLk6Kce
	4YYXXj1f+bGz56pw0eEp09fpX8lC/9lUxtmjJhqz3CQUZJ8VgijgfW88xUkgcZyn63jU
	XJGA==
X-Gm-Message-State: AE9vXwOv90zhl8UQja9czexD6e+O+r64Clse/TOheGCuOaiCIBaVFMWS8UyotAT25BLwjdV0Fg9UfLCiEBhiKg==
X-Received: by 10.36.92.196 with SMTP id q187mr6398762itb.33.1474490867474;
	Wed, 21 Sep 2016 13:47:47 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.36.31.202 with HTTP; Wed, 21 Sep 2016 13:47:47 -0700 (PDT)
In-Reply-To: <CAA1V=fF+Fhc7FSNFqBvSmjA9bmFD8P0pJvX-1ryQ5DJapD6w0w@mail.gmail.com>
References: <CAA0a8nVrmw3RUe7rMZZ44S9_BbrxJ1SDn9jUZ65QZ0xb+7GWAg@mail.gmail.com>
	<CAA1V=fF+Fhc7FSNFqBvSmjA9bmFD8P0pJvX-1ryQ5DJapD6w0w@mail.gmail.com>
From: Mat Troi <mattroisang@gmail.com>
Date: Wed, 21 Sep 2016 13:47:47 -0700
Message-ID: <CAA0a8nVVf63Q+w8hO7-HxwA88ths==U1i+qk422_NKHRsv-SGQ@mail.gmail.com>
Subject: Re: How to use grub regex?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114457b461643a053d0aa8db
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c0b::230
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
X-List-Received-Date: Wed, 21 Sep 2016 20:48:15 -0000

--001a114457b461643a053d0aa8db
Content-Type: text/plain; charset=UTF-8

Hi,

No, I just want to find a word in a string.  I got it to work now.  Thanks
for your feedback.

grub>  set foo=(hd0,gpt1)
grub> echo $foo
(hd0,gpt1)

grub> *regexp -s word '^(.*),.*' $foo*
grub> *echo $word*
*(hd0*



grub> *regexp -s word '^.*(pt).*' $foo*
grub> *echo $word*
*pt*


Thanks,
MT





On Friday, September 16, 2016, Bruno Doutriaux - ABCD Informatique <
bruno.doutriaux@gmail.com> wrote:

> Hello,
>
> what kind of behaviour do you search for in grub ? changing of directory
> or what ?
>
> Cordialement,
> -----------------------------
> Bruno DOUTRIAUX
> 03 27 40 22 66
> 06 58 60 39 53
>
> <http://depannages-informatique.herobo.com>
>
> 2016-09-17 0:53 GMT+02:00 Mat Troi <mattroisang@gmail.com
> <javascript:_e(%7B%7D,'cvml','mattroisang@gmail.com');>>:
>
>> Hi,
>>
>> I want to find out if a string contain certain word in grub.  I am
>> thinking about using grub regex.
>>
>> Problem:
>> set string = (hd0,gpt1)/blah/blah
>> I want to find if cd is in string, how do I do that?
>>
>>
>> I tried "regex --set=foo 'cd' $string
>> echo $foo
>>
>> There isn't anything in foo, so I guess my regex is not correct.
>>
>> Thanks,
>> MT
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org <javascript:_e(%7B%7D,'cvml','Grub-devel@gnu.org');>
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>

--001a114457b461643a053d0aa8db
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,<div><br></div><div>No, I just want to find a word in a=C2=A0string.=C2=
=A0 I got it to work now.=C2=A0 Thanks for your feedback.<div><font size=3D=
"2"><span style=3D"background-color:rgba(255,255,255,0)"><br>grub&gt;=C2=A0=
 set foo=3D(hd0,gpt1<span></span>)<br>grub&gt; echo $foo<br>(hd0,gpt1)<br><=
br>grub&gt;=C2=A0<i>regexp -s word=C2=A0&#39;^(.*),.*&#39; $foo</i>=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0<br>grub&gt;=C2=A0<i>echo $word</i><br><b>(hd0</b><=
br><br><br><br>grub&gt;=C2=A0<i>regexp -s word=C2=A0&#39;^.*(pt).*&#39; $fo=
o</i>=C2=A0=C2=A0=C2=A0=C2=A0<br>grub&gt;=C2=A0<i>echo $word</i><br><b>pt</=
b><br><br><br>Thanks,</span></font></div><div><font size=3D"2"><span style=
=3D"background-color:rgba(255,255,255,0)">MT<br><br><br><br><br></span></fo=
nt><br>On Friday, September 16, 2016, Bruno Doutriaux - ABCD Informatique &=
lt;<a href=3D"mailto:bruno.doutriaux@gmail.com">bruno.doutriaux@gmail.com</=
a>&gt; wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div>Hello=
,<br><br></div>what kind of behaviour do you search for in grub ? changing =
of directory or what ?<br></div><div class=3D"gmail_extra"><br clear=3D"all=
"><div><div data-smartmail=3D"gmail_signature"><div dir=3D"ltr"><div><div d=
ir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr=
"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><d=
iv><div><div dir=3D"ltr"><div><div dir=3D"ltr">Cordialement,<br>-----------=
------------------<br>Bruno DOUTRIAUX<br>03 27 40 22 66<br>06 58 60 39 53<b=
r><br></div></div></div></div></div>
<a href=3D"http://depannages-informatique.herobo.com" target=3D"_blank"></a=
></div></div></div></div></div></div></div></div></div></div></div></div></=
div></div></div></div></div></div>
<br><div class=3D"gmail_quote">2016-09-17 0:53 GMT+02:00 Mat Troi <span dir=
=3D"ltr">&lt;<a href=3D"javascript:_e(%7B%7D,&#39;cvml&#39;,&#39;mattroisan=
g@gmail.com&#39;);" target=3D"_blank">mattroisang@gmail.com</a>&gt;</span>:=
<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div><div>Hi,<br><br></=
div>I want to find out if a string contain certain word in grub.=C2=A0 I am=
 thinking about using grub regex.<br><br></div><div>Problem:<br></div><div>=
set string =3D (hd0,gpt1)/blah/blah<br></div><div>I want to find if cd is i=
n string, how do I do that?<br></div><div><br><br></div><div>I tried &quot;=
regex --set=3Dfoo &#39;cd&#39; $string<br></div><div>echo $foo<br><br></div=
><div>There isn&#39;t anything in foo, so I guess my regex is not correct.<=
br><br></div><div>Thanks,<br></div><div>MT<br></div></div>
<br>______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"javascript:_e(%7B%7D,&#39;cvml&#39;,&#39;Grub-devel@gnu.org&#39;=
);" target=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
<br></blockquote></div><br></div>
</blockquote></div></div>

--001a114457b461643a053d0aa8db--

