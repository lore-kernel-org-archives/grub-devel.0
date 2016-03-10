Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ae7D3-0005ht-59
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2016 15:29:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36266)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae7D0-0005hi-Lc
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:29:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae7Cz-00014u-Jy
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:29:22 -0500
Received: from mail-wm0-x22b.google.com ([2a00:1450:400c:c09::22b]:37707)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae7Cz-00014p-CA
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:29:21 -0500
Received: by mail-wm0-x22b.google.com with SMTP id p65so2770886wmp.0
	for <grub-devel@gnu.org>; Thu, 10 Mar 2016 12:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=wBn/91ty+ZoPI6Db0nw8xaA0e5Zrj3wL3UM2t4OIjFc=;
	b=PScvSBSsvCBmiPP7hWD9svjz8sP080ASSuZh69NaGSQvoWt39LbCLkDOEs13f6Y//K
	uyeUaIsCg5sNHLtC582zstdtQxsx6nJX3DRU1ZBpXae4hAuK354rwstfqxGyMZPf0wEF
	2173lrpWPVCxKqUz6/0rAwjLXduYRhofy0Vkij3LepwUPzNPinj/kovDyxMk0+H1rxhn
	hWBSgh3vQb30Ujmrvvlb+32gXgmd1P8lPA4uv+Bt2zdBjIyHHZzsuXSNxWXxYCK26fnT
	P/QTCPFjBlihCaGVCSpwCq8/KC0Raq04o9guYyauMKuuLqz2H/hgk1oqcNP8SD9InHe7
	Z6YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=wBn/91ty+ZoPI6Db0nw8xaA0e5Zrj3wL3UM2t4OIjFc=;
	b=M/aa+K4wvcNzkygMziZBfqTdIQEf0BS7shd40hxgB69AHCweJSQzdelqbsWg3b2daZ
	nA2pTn2rfhI74Ez8JuQLs6HIGtBPpVhXfYQ7cABJfOplxGQQMPaFkA39a83oLt8vf4HH
	p1PXgt4HaP9yr0hAwGJ9pTYRZAcwXEc+P+CmFoJU4RRQRSdDZCTtda9RD+JNGXCFPb6/
	s2R2JNWufbium/19fUI3KpK0OaFO0FaJtrT8cQ0uWdNj9Yx05hTeEW1Rd7C4TJCZqEzI
	N+PrFBEuMCAbBwI+W4x6M6tWztkQeRnelpZheFB2/OetBFdM9Rny6OGpozJWhp5noP2N
	aleg==
X-Gm-Message-State: AD7BkJIorzGEJdIyYyj42N6NN+2z1Y0Z5zrhONA/KVIONl0/M8ZRyggN4JLq38MZRvTF/mfNY1f/DTPxhpPRvQ==
MIME-Version: 1.0
X-Received: by 10.28.113.155 with SMTP id d27mr235761wmi.67.1457641760774;
	Thu, 10 Mar 2016 12:29:20 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Thu, 10 Mar 2016 12:29:20 -0800 (PST)
In-Reply-To: <56D72E50.8050408@gmail.com>
References: <56D72E50.8050408@gmail.com>
Date: Thu, 10 Mar 2016 21:29:20 +0100
Message-ID: <CAEaD8JOME+UFUEyeFrgP8Sp3R_ZSf=J+3QpbCmma+bgVfW7eFw@mail.gmail.com>
Subject: Re: Load arm-efi from within U-Boot
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1147cd9c5c60d8052db7ab27
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22b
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
X-List-Received-Date: Thu, 10 Mar 2016 20:29:23 -0000

--001a1147cd9c5c60d8052db7ab27
Content-Type: text/plain; charset=UTF-8

On Wednesday, March 2, 2016, Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> Interesting idea. It seems to be actually used by openSUSE ARM maintainers.
>
> http://comments.gmane.org/gmane.comp.boot-loaders.u-boot/253414
>
>
> What they say is not even true: arm-uboot is relocatable and AFAIR API is
used by *BSD as well

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org <javascript:;>
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a1147cd9c5c60d8052db7ab27
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Wednesday, March 2, 2016, Andrei Borzenkov &lt;<a href=3D"mailto=
:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">Interesting idea. It seems to be actually used by openSUSE =
ARM maintainers.<br>
<br>
<a href=3D"http://comments.gmane.org/gmane.comp.boot-loaders.u-boot/253414"=
 target=3D"_blank">http://comments.gmane.org/gmane.comp.boot-loaders.u-boot=
/253414</a><br>
<br>
<br></blockquote><div>What they say is not even true: arm-uboot is relocata=
ble and AFAIR API is used by *BSD as well=C2=A0</div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;Grub-dev=
el@gnu.org&#39;)">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a1147cd9c5c60d8052db7ab27--

