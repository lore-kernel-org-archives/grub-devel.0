Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZN5fb-0000wS-7S
	for mharc-grub-devel@gnu.org; Wed, 05 Aug 2015 16:52:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46208)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZN5fZ-0000wL-4d
	for grub-devel@gnu.org; Wed, 05 Aug 2015 16:52:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZN5fX-0003Jd-NA
	for grub-devel@gnu.org; Wed, 05 Aug 2015 16:52:12 -0400
Received: from mail-wi0-x229.google.com ([2a00:1450:400c:c05::229]:33630)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZN5fX-0003JW-Bm
	for grub-devel@gnu.org; Wed, 05 Aug 2015 16:52:11 -0400
Received: by wijp15 with SMTP id p15so63617079wij.0
	for <grub-devel@gnu.org>; Wed, 05 Aug 2015 13:52:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=/d+gc5leBwWaAla2nnPD2sqXt6SATWy9sKBvGGv0zzM=;
	b=X5j1uruNybuwuqjQDUcusc8+ze3yg9Gq84HE3sKj6mNBgk2arLjnci4Ua7C+r3Epw8
	0dsR8BvYvLg1Jox54sQ1eGDzo8XVxSVUPwILw7+Loj8hoPweMV/kt8gTYfOKsgyf9tiw
	LYcWsG6UfkT8errATPHNjrfs2xcG0eNjNbTE1LrGC6XIMScdd/eqeEtNVDxNYpGDUUNm
	i+7v8+c1HGerRb44O4jD76a199PRb9r56A/CJNThY4BeWbExfgi60QWibZ2NaTDYsKQZ
	9j/6KMBQdNK3QYnrpyO/Q3k8fn9M/VFXft2yY5XDDKTEHM+y8HpJCL/ZTPOAFNtTSV6z
	Du8A==
MIME-Version: 1.0
X-Received: by 10.194.238.39 with SMTP id vh7mr22826404wjc.109.1438807930643; 
	Wed, 05 Aug 2015 13:52:10 -0700 (PDT)
Received: by 10.27.33.88 with HTTP; Wed, 5 Aug 2015 13:52:10 -0700 (PDT)
Received: by 10.27.33.88 with HTTP; Wed, 5 Aug 2015 13:52:10 -0700 (PDT)
In-Reply-To: <55C276FE.2010605@fb.com>
References: <1438799799-32097-1-git-send-email-jbacik@fb.com>
	<20150805230442.1bf65b2d@opensuse.site> <55C27179.6020104@fb.com>
	<CAEaD8JNnLe-FQbbpbEyYgEyHrkrWLmFkfXZDcyfSZat2SytM9Q@mail.gmail.com>
	<55C27474.9010504@fb.com> <55C276FE.2010605@fb.com>
Date: Wed, 5 Aug 2015 22:52:10 +0200
Message-ID: <CAEaD8JNJOX0M80Q-VvsJ7VKWrTtNENd-9RhUaDwiVK9DBM4gVw@mail.gmail.com>
Subject: Re: [PATCH 1/3] efinet: handle get_status() properly
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0141aa1a9b2bae051c969311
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
X-List-Received-Date: Wed, 05 Aug 2015 20:52:14 -0000

--089e0141aa1a9b2bae051c969311
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Making user aware of such deeply technical stuff is almost always bad
thing. Moreover it's not always easy to set this variable early enough
Le 5 ao=C3=BBt 2015 10:50 PM, "Josef Bacik" <jbacik@fb.com> a =C3=A9crit :

> On 08/05/2015 04:39 PM, Josef Bacik wrote:
>
>> On 08/05/2015 04:32 PM, Vladimir 'phcoder' Serbinenko wrote:
>>
>>> This patch improperly assumes that GRUB is the only thing in EFI that
>>> transmits. Your patch surely fixed your machine but likely breaks some
>>> other machines. Could you instead make an explicit check for (void *)1
>>> and add a comment on which machine it's necessary?
>>>
>>>
>> Yeah this is kind of a crap trade-off I know.  The problem is this is
>> just on one box I'm testing with, we've got _a metric shit ton_ of
>> boxes, if one of them returns 0x2 suddenly it can't be provisioned.  I
>> realize this is racey with other things on UEFI doing stuff, but I don't
>> have a better answer.  Maybe a range check for obviously bogus
>> addresses?  Or maybe once we get a non-NULL from GetStatus() we call it
>> again until we get a NULL from GetStatus()?  Thanks,
>>
>>
> Could also just add a variable along the lines of
> "net_known_shitty_efi_firmware" and only do this if that variable is set,
> that way it's the users choice to work around this or not.  Thanks,
>
> Josef
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e0141aa1a9b2bae051c969311
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Making user aware of such deeply technical stuff is almost a=
lways bad thing. Moreover it&#39;s not always easy to set this variable ear=
ly enough</p>
<div class=3D"gmail_quote">Le=C2=A05 ao=C3=BBt 2015 10:50 PM, &quot;Josef B=
acik&quot; &lt;<a href=3D"mailto:jbacik@fb.com">jbacik@fb.com</a>&gt; a =C3=
=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On 08=
/05/2015 04:39 PM, Josef Bacik wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
On 08/05/2015 04:32 PM, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
This patch improperly assumes that GRUB is the only thing in EFI that<br>
transmits. Your patch surely fixed your machine but likely breaks some<br>
other machines. Could you instead make an explicit check for (void *)1<br>
and add a comment on which machine it&#39;s necessary?<br>
<br>
</blockquote>
<br>
Yeah this is kind of a crap trade-off I know.=C2=A0 The problem is this is<=
br>
just on one box I&#39;m testing with, we&#39;ve got _a metric shit ton_ of<=
br>
boxes, if one of them returns 0x2 suddenly it can&#39;t be provisioned.=C2=
=A0 I<br>
realize this is racey with other things on UEFI doing stuff, but I don&#39;=
t<br>
have a better answer.=C2=A0 Maybe a range check for obviously bogus<br>
addresses?=C2=A0 Or maybe once we get a non-NULL from GetStatus() we call i=
t<br>
again until we get a NULL from GetStatus()?=C2=A0 Thanks,<br>
<br>
</blockquote>
<br>
Could also just add a variable along the lines of &quot;net_known_shitty_ef=
i_firmware&quot; and only do this if that variable is set, that way it&#39;=
s the users choice to work around this or not.=C2=A0 Thanks,<br>
<br>
Josef<br>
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

--089e0141aa1a9b2bae051c969311--

