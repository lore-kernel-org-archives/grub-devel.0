Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zt9To-0003n7-TA
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2015 02:24:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58919)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zt9Tm-0003mX-Pu
	for grub-devel@gnu.org; Mon, 02 Nov 2015 02:24:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zt9Tl-0006Vt-RZ
	for grub-devel@gnu.org; Mon, 02 Nov 2015 02:24:34 -0500
Received: from mail-wi0-x229.google.com ([2a00:1450:400c:c05::229]:37318)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zt9Tl-0006Vh-Im
	for grub-devel@gnu.org; Mon, 02 Nov 2015 02:24:33 -0500
Received: by wicfv8 with SMTP id fv8so44222882wic.0
	for <grub-devel@gnu.org>; Sun, 01 Nov 2015 23:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=/Ii/1tJHqRuwkUKdqWEW7+V77jrTg7qTEfebYkzPQo4=;
	b=yUWN49Y71oZZRWEw5YD2A1AsOtglfGpWW2b+aqpfhieqaYN9vp2TLaJ4rvTwhb8iVy
	1xHfLvQ+x0b+5tSpK/8+ZEDH9XdG15I9brAcpWOOwN0M7QlQWUtag+WNRFd88u+XkMwh
	T0hTHjWwMzNdrZkALxupboGWw7kIIXHIMaQ/3tr3LB+QkGAxT2VIyIW4H9n0INNRVIpT
	uTLt+5n2HoroxbN3hJKmtZvhlDMoTOCEgwmYmYdQ5hGCOAiPyriNT9J5aXF0PWhl724Z
	4NT69qKEj7peE13ovdRg6+Vavp2FbJqQCbKjSrF71hSQ0aEFtWb4rp7gAPoJfyK2rkTv
	obnQ==
MIME-Version: 1.0
X-Received: by 10.194.216.34 with SMTP id on2mr20785841wjc.109.1446449072716; 
	Sun, 01 Nov 2015 23:24:32 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Sun, 1 Nov 2015 23:24:32 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Sun, 1 Nov 2015 23:24:32 -0800 (PST)
In-Reply-To: <5634C809.2070608@gmail.com>
References: <56337DF8.5050802@gmail.com> <5633CDCD.10004@gmail.com>
	<5633CE60.8060907@gmail.com> <5633D0C7.2020709@gmail.com>
	<5634C809.2070608@gmail.com>
Date: Mon, 2 Nov 2015 08:24:32 +0100
Message-ID: <CAEaD8JP4S5JZRF_oXpR82zMUxcnmtt1fGsWVx_U6hsc2V8csxg@mail.gmail.com>
Subject: Re: Anonymous commit (empty Author and Committer)
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e013d14c22a4161052389ab3f
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::229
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
X-List-Received-Date: Mon, 02 Nov 2015 07:24:35 -0000

--089e013d14c22a4161052389ab3f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Opened Savannah support ticket
Le 31 oct. 2015 2:54 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9c=
rit :

> 30.10.2015 23:19, Vladimir '=CF=86-coder/phcoder' Serbinenko =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:
>
>> On 30.10.2015 21:09, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>>
>>> On 30.10.2015 21:06, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>>>
>>>> On 30.10.2015 15:26, Andrei Borzenkov wrote:
>>>>
>>>>> See
>>>>>
>>>>> http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D206676601eb853=
fc319df14cd3398fbdfde665ac
>>>>>
>>>>>
>>>>> I was not even aware that this is possible. Is there anything on serv=
er
>>>>> side that can prevent it?
>>>>>
>>>>> Would be good if commit were amended and force pushed to fix it.
>>>>>
>>>>> It is a bug in SGit. I'll investigate how it happened
>>>>
>>>
>> I don't have non-fast-forward rights. Does someone from savannah-users
>> have them? Could he just delete this commit?
>>
>
> Looking at mail archives, non-fast-forward is global repository property
> and disabled by default. We probably need to open Savannah ticket to get =
it
> temporary enabled.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e013d14c22a4161052389ab3f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Opened Savannah support ticket</p>
<div class=3D"gmail_quote">Le=C2=A031 oct. 2015 2:54 PM, &quot;Andrei Borze=
nkov&quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</=
a>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">30.10.2015 23:19, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko=
 =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
On 30.10.2015 21:09, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko wro=
te:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
On 30.10.2015 21:06, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko wro=
te:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
On 30.10.2015 15:26, Andrei Borzenkov wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
See<br>
<a href=3D"http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D206676601=
eb853fc319df14cd3398fbdfde665ac" rel=3D"noreferrer" target=3D"_blank">http:=
//git.savannah.gnu.org/cgit/grub.git/commit/?id=3D206676601eb853fc319df14cd=
3398fbdfde665ac</a><br>
<br>
<br>
I was not even aware that this is possible. Is there anything on server<br>
side that can prevent it?<br>
<br>
Would be good if commit were amended and force pushed to fix it.<br>
<br>
</blockquote>
It is a bug in SGit. I&#39;ll investigate how it happened<br>
</blockquote></blockquote>
<br>
I don&#39;t have non-fast-forward rights. Does someone from savannah-users<=
br>
have them? Could he just delete this commit?<br>
</blockquote>
<br>
Looking at mail archives, non-fast-forward is global repository property an=
d disabled by default. We probably need to open Savannah ticket to get it t=
emporary enabled.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--089e013d14c22a4161052389ab3f--

