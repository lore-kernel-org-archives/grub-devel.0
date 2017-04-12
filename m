Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cyFiQ-0002KU-Dy
	for mharc-grub-devel@gnu.org; Wed, 12 Apr 2017 06:41:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36316)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cyFiO-0002KM-0m
	for grub-devel@gnu.org; Wed, 12 Apr 2017 06:41:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cyFiN-00055V-2f
	for grub-devel@gnu.org; Wed, 12 Apr 2017 06:41:32 -0400
Received: from mail-yb0-x22f.google.com ([2607:f8b0:4002:c09::22f]:33765)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cyFiM-000559-TZ
	for grub-devel@gnu.org; Wed, 12 Apr 2017 06:41:31 -0400
Received: by mail-yb0-x22f.google.com with SMTP id l201so5652872ybf.0
	for <grub-devel@gnu.org>; Wed, 12 Apr 2017 03:41:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=g01v5Hfzbxrg55inkx8/4sjoH/ioZ7tHQZHiMh+T/u8=;
	b=L8fM5MddbEUM+bcQPRfLJSdeHnzMZDx/9bM6tRDmp9e6ZYjlJJ2ejj9oQNo4pAYYKY
	rzhcfAfWXkrMz6EDHZoxYcLVaINQELIubYnHOITlqlGxVU4PlCTdhDVBXwQSAYToFXUd
	D4NLu0G68jNYhqIgP0peDIgAqHj08eRlPECFuLZZjZ+b5aI762kOY9VCtaPdDGLKVkxI
	jHkNB8RocAEPzW6rLx5bZ+LATBmhPnB2vujdIG652+aGn9P80CDPyo5xX99zLCHg5F3m
	oD/UObp0bNpzBwGoYIQTJctOVtu1OaCtc7uGwD76YbF/HIT0LinaYsjtd5AQAvWKkkef
	N/ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=g01v5Hfzbxrg55inkx8/4sjoH/ioZ7tHQZHiMh+T/u8=;
	b=thhFXAUiUVEYOPbGy3ECxt53XouWhRSLzDfPChXLRNW5chjZk/OytBIptmNki2X2hd
	uxguhx+5nOOBqU+7fti+kIJUA9apL7M6UhX1/CjHa2J+1TLBG3dN4DKogjl8cPWgLFaN
	9HJXmmfcR17IRrlJ8dhEbKZArcqbbqyyIU70l7FQCqz2V8kPqhb6hqvRYGyub5z6eVO3
	UWiVWXWO61lOCV+23uo876vLJTAlanFW4t3AhNx2fgJJ3wz+k/gKbkb5QqYUL5scaMaa
	rIbQ1aqFGe296wsbrgAvnLd7253SLQtoqUX1UHFrJn7ijYa/jyGEi55yenhX4WS1oTvg
	wDrQ==
X-Gm-Message-State: AN3rC/7dHggc63fguOHF2kEEssGx0X379z/Hb0PPdO9pNWsSvu0epdY/+IXaxnSlUI8A0IF3FxcLdoMtmYtHpw==
X-Received: by 10.37.176.133 with SMTP id f5mr9136002ybj.182.1491993689872;
	Wed, 12 Apr 2017 03:41:29 -0700 (PDT)
MIME-Version: 1.0
References: <mailman.65311.1491983735.22739.grub-devel@gnu.org>
	<b1d0adae-1db7-6792-88fe-bed3978b4df3@gmail.com>
In-Reply-To: <b1d0adae-1db7-6792-88fe-bed3978b4df3@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 12 Apr 2017 10:41:19 +0000
Message-ID: <CAEaD8JNP896sLDK90ERqZT6i38WD1g8Wy1DwrnoneKQ2zka5Vw@mail.gmail.com>
Subject: Re: Contribution
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f403045e5470e45d2b054cf5d919
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::22f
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
X-List-Received-Date: Wed, 12 Apr 2017 10:41:33 -0000

--f403045e5470e45d2b054cf5d919
Content-Type: text/plain; charset=UTF-8

On Wed, Apr 12, 2017, 20:37 Nicole <nicole.king464@gmail.com> wrote:

> I have written two small, simple modules to address limitations I found
> in in Grub.
>
> 1. does simple arithmetic - nothing fancy. It's invoked by using
> something like this:
>
> insmod arithmetic
> arithmetic --set fred --min 2 -- max 10 "1" "+" "2"
>
> the operators supported are unary -,!; binary +,-,/,*,%,<,<=,<.<=,!=,==
> --set works in the usual way. If the result is greater than --max, the
> --min value is returned and vice versa; this useful for cycling round a
> group of partitions in a round-robin fashion
>
Can you have a look if we can have bash syntax $((...)) and $[...] instead?
It's more compact and nicer.

>
> 2. diskinfo.mod introduces two commands: disklabel, diskuuid which
> return the label and uuid of the specified disk partition. This is
> useful where, having decided which partition, amongst several, to boot,
> you can fill in the appropriate value in the "root=UUID=" or
> "root=label=" Linux kernel parameter.
>
Have a look at probe command. Does it cover your usecase?

>
> I looked for details on how to submit new modules, but failed to find
> anything. How do I go about this?
>
Just send patches here.

>
> Nicole
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f403045e5470e45d2b054cf5d919
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Wed, Apr 12, 2017, 2=
0:37 Nicole &lt;<a href=3D"mailto:nicole.king464@gmail.com">nicole.king464@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">I have w=
ritten two small, simple modules to address limitations I found<br class=3D=
"gmail_msg">
in in Grub.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
1. does simple arithmetic - nothing fancy. It&#39;s invoked by using<br cla=
ss=3D"gmail_msg">
something like this:<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
insmod arithmetic<br class=3D"gmail_msg">
arithmetic --set fred --min 2 -- max 10 &quot;1&quot; &quot;+&quot; &quot;2=
&quot;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
the operators supported are unary -,!; binary +,-,/,*,%,&lt;,&lt;=3D,&lt;.&=
lt;=3D,!=3D,=3D=3D<br class=3D"gmail_msg">
--set works in the usual way. If the result is greater than --max, the<br c=
lass=3D"gmail_msg">
--min value is returned and vice versa; this useful for cycling round a<br =
class=3D"gmail_msg">
group of partitions in a round-robin fashion<br class=3D"gmail_msg"></block=
quote></div><div>Can you have a look if we can have bash syntax $((...)) an=
d $[...] instead? It&#39;s more compact and nicer.</div><div class=3D"gmail=
_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
2. diskinfo.mod introduces two commands: disklabel, diskuuid which<br class=
=3D"gmail_msg">
return the label and uuid of the specified disk partition. This is<br class=
=3D"gmail_msg">
useful where, having decided which partition, amongst several, to boot,<br =
class=3D"gmail_msg">
you can fill in the appropriate value in the &quot;root=3DUUID=3D&quot; or<=
br class=3D"gmail_msg">
&quot;root=3Dlabel=3D&quot; Linux kernel parameter.<br class=3D"gmail_msg">=
</blockquote></div><div>Have a look at probe command. Does it cover your us=
ecase?</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
I looked for details on how to submit new modules, but failed to find<br cl=
ass=3D"gmail_msg">
anything. How do I go about this?<br class=3D"gmail_msg"></blockquote></div=
><div>Just send patches here.</div><div class=3D"gmail_quote"><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">
<br class=3D"gmail_msg">
Nicole<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--f403045e5470e45d2b054cf5d919--

