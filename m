Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WA7b2-0006p8-EE
	for mharc-grub-devel@gnu.org; Sun, 02 Feb 2014 19:41:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52370)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WA7az-0006o1-DD
	for grub-devel@gnu.org; Sun, 02 Feb 2014 19:41:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WA7ax-0008UR-Te
	for grub-devel@gnu.org; Sun, 02 Feb 2014 19:41:05 -0500
Received: from mail-ob0-x231.google.com ([2607:f8b0:4003:c01::231]:37833)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WA7ax-0008UM-IS
	for grub-devel@gnu.org; Sun, 02 Feb 2014 19:41:03 -0500
Received: by mail-ob0-f177.google.com with SMTP id wp18so7218136obc.36
	for <grub-devel@gnu.org>; Sun, 02 Feb 2014 16:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=3n9YqbMW8UOPvqaX3v0UNRt9zaxySOQmZd1LFfpi/ck=;
	b=YSFL+EeYsEZWeSUQG35ws+g2vjrbF33It1hG252HtsNF3XFwMtMPuicEasJyEdaRkc
	htYzqPYqvUMKgaBGG8quHMxr8I/+mPTK8m6Z3w9V0w3cUyxct2PrrG9Am3Z5rT+HF1on
	dp0gkSpGz+wgbXQar9+hFdFNKK6EC1oQICXewuboOe0eS/7ohEX6ZktLdRkyhizOQT9q
	PULvfH0N0C3Zy7gvcuevtVZJv8JO76QEDtyNbySvKKQWZM0Pkg0xwTmIk3hfQ1em7Xuh
	q9gNLKp/vNpeNmv4gBtoeepOVVVepOYYYjpuItbHut8Sl63mwcqMV6wk5BaGt1OFcXd7
	BXyQ==
MIME-Version: 1.0
X-Received: by 10.60.50.202 with SMTP id e10mr3640540oeo.39.1391388061597;
	Sun, 02 Feb 2014 16:41:01 -0800 (PST)
Received: by 10.182.113.68 with HTTP; Sun, 2 Feb 2014 16:41:01 -0800 (PST)
In-Reply-To: <52EE9BBF.3090906@gmail.com>
References: <52EE9BBF.3090906@gmail.com>
Date: Sun, 2 Feb 2014 19:41:01 -0500
Message-ID: <CAKCeAn-o1Eqz53rtB1m=qnLJp2UJo9FDp2_zi6m+f1r4SsQTPA@mail.gmail.com>
Subject: Re: grub2 code
From: SevenBits <sevenbitstech@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c309462805f804f175c793
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::231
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
X-List-Received-Date: Mon, 03 Feb 2014 00:41:06 -0000

--001a11c309462805f804f175c793
Content-Type: text/plain; charset=ISO-8859-1

On Sunday, February 2, 2014, Robert Parnell <wwolfe9.rp@gmail.com> wrote:

> Hi
>
> I was just looking at the grub2 source code and saw that
>
> https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/trusty/grub2/trusty/view/head:/TODO
> <
> https://bazaar.launchpad.net/%7Eubuntu-branches/ubuntu/trusty/grub2/trusty/view/head:/TODO
> >
> says to contact with questions.
> I was looking at the source because I encountered a bug on my machine
> that has been previously reported
> (https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1027694) and
> thought I'd have a look to see if I could find the problem.
> So I have 2 questions:
> 1. Is the code on launchpad the up to date code?


That is probably maintained by the Ubuntu people, so I'd consult them. This
list is generally for general and not distribution specific code since
every distro can potentially use their own modified copies of GRUB.


> 2. Line 177 of
>
> https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/trusty/grub2/trusty/view/head:/grub-core/boot/i386/pc/startup_raw.S
> <
> https://bazaar.launchpad.net/%7Eubuntu-branches/ubuntu/trusty/grub2/trusty/view/head:/grub-core/boot/i386/pc/startup_raw.S
> >
> is a function that flushes the keyboard buffer, could this be what is
> causing the bug?
>
> Sorry if 2 seems like a stupid question- I've never looked at the grub
> source code before.
>
> Thanks
>
> Rob
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org <javascript:;>
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c309462805f804f175c793
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Sunday, February 2, 2014, Robert Parnell &lt;<a href=3D"mailto:wwolfe9.r=
p@gmail.com">wwolfe9.rp@gmail.com</a>&gt; wrote:<br><blockquote class=3D"gm=
ail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-le=
ft:1ex">
Hi<br>
<br>
I was just looking at the grub2 source code and saw that<br>
<a href=3D"https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/trusty/grub=
2/trusty/view/head:/TODO" target=3D"_blank">https://bazaar.launchpad.net/~u=
buntu-branches/ubuntu/trusty/grub2/trusty/view/head:/TODO</a><br>
&lt;<a href=3D"https://bazaar.launchpad.net/%7Eubuntu-branches/ubuntu/trust=
y/grub2/trusty/view/head:/TODO" target=3D"_blank">https://bazaar.launchpad.=
net/%7Eubuntu-branches/ubuntu/trusty/grub2/trusty/view/head:/TODO</a>&gt;<b=
r>

says to contact with questions.<br>
I was looking at the source because I encountered a bug on my machine<br>
that has been previously reported<br>
(<a href=3D"https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1027694" t=
arget=3D"_blank">https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/10276=
94</a>) and<br>
thought I&#39;d have a look to see if I could find the problem.<br>
So I have 2 questions:<br>
1. Is the code on launchpad the up to date code?</blockquote><div><br></div=
><div>That is probably maintained by the Ubuntu people, so I&#39;d consult =
them. This list is generally for general and not distribution specific code=
 since every distro can potentially use their own modified copies of GRUB.<=
/div>
<div>=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">
2. Line 177 of<br>
<a href=3D"https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/trusty/grub=
2/trusty/view/head:/grub-core/boot/i386/pc/startup_raw.S" target=3D"_blank"=
>https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/trusty/grub2/trusty/v=
iew/head:/grub-core/boot/i386/pc/startup_raw.S</a><br>

&lt;<a href=3D"https://bazaar.launchpad.net/%7Eubuntu-branches/ubuntu/trust=
y/grub2/trusty/view/head:/grub-core/boot/i386/pc/startup_raw.S" target=3D"_=
blank">https://bazaar.launchpad.net/%7Eubuntu-branches/ubuntu/trusty/grub2/=
trusty/view/head:/grub-core/boot/i386/pc/startup_raw.S</a>&gt;<br>

is a function that flushes the keyboard buffer, could this be what is<br>
causing the bug?<br>
<br>
Sorry if 2 seems like a stupid question- I&#39;ve never looked at the grub<=
br>
source code before.<br>
<br>
Thanks<br>
<br>
Rob<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;Grub-dev=
el@gnu.org&#39;)">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote>

--001a11c309462805f804f175c793--

