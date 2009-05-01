Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M011J-0005Iu-8T
	for mharc-grub-devel@gnu.org; Fri, 01 May 2009 18:15:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M011I-0005HH-AX
	for grub-devel@gnu.org; Fri, 01 May 2009 18:15:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M011D-00057B-Ge
	for grub-devel@gnu.org; Fri, 01 May 2009 18:15:47 -0400
Received: from [199.232.76.173] (port=46917 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M011D-00056w-C5
	for grub-devel@gnu.org; Fri, 01 May 2009 18:15:43 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:33347)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M011C-0000Pi-Tp
	for grub-devel@gnu.org; Fri, 01 May 2009 18:15:43 -0400
Received: by ewy6 with SMTP id 6so2771824ewy.42
	for <grub-devel@gnu.org>; Fri, 01 May 2009 15:15:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=juj698RQImUeVZ7uxunqnmuUCO9QaDXpwlZt84twHrk=;
	b=Q30RMWTF3tIG8ByVLQOVJx9ojaQPnXZVkORU5Mp2KV924sDn+Ez+ifRsywQj6sYJxV
	JTdiF6e4l2Kq1iUSeBdydgo/Rq+qHC0VzhTUcPKSjb7j1POBoDkIERoQJ6qyObge+IVB
	39Poeff8rYOSuIcHzZkXLcvruoqtl2scy+qdk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=CB7xOGr62ouxFlqwUJeCPUYi4ilZ1pp4Aw2Uxy/Hfe81fUfa4w+xh2W31Dp/3Cp9Yl
	trX9ZVqqQpDPpUNQW8CFlyUkrzGng+jkuGVqKxa/y7Dhe/Fxu2Adlw04PjK2iv4Hy2dr
	VEKLkWZ50I6PBAY8fVL1eU/kiWzig2PjFclGs=
MIME-Version: 1.0
Received: by 10.210.133.2 with SMTP id g2mr93709ebd.2.1241216141224; Fri, 01 
	May 2009 15:15:41 -0700 (PDT)
In-Reply-To: <d7ead6de0904271117v64170cb7va9a1ef71b18cb43e@mail.gmail.com>
References: <ca0f59980904110936p13b63ceeh4594201cfdc73878@mail.gmail.com>
	<d7ead6de0904260850k35090c26j611537be65c6bbf0@mail.gmail.com>
	<ca0f59980904262251h2927f314ydc9f323668146a13@mail.gmail.com>
	<d7ead6de0904271117v64170cb7va9a1ef71b18cb43e@mail.gmail.com>
Date: Sat, 2 May 2009 00:15:41 +0200
Message-ID: <d7ead6de0905011515y2aa5759y673a7bd79f7400b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c1d942fea960468e12794
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split #2: parser/reader separation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 01 May 2009 22:15:48 -0000

--0015174c1d942fea960468e12794
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Patch looks fine for me. I think you can commit it
As for lua put the origin clearly and put the original copyright notice
below grub's one. Tomorrow I'll do the same for freebsd64 patch and will
merge it

> Oh, I think it is quite compact already, have you got any suggestion
>> to reduce its size ?
>>
> The only possibility I've seen is to move grub_parser_execute out of
kernel. However I don't  think it's practicable.

>
>
>> > Also it would be good to write the current parser in "grub>" prompt (not
>> > necessary for rescue prompt)
>>
>> Good point.
>>
>> --
>> Bean
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174c1d942fea960468e12794
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote"><div>Patch looks fine for me. I think you can co=
mmit it <br>As for lua put the origin clearly and put the original copyrigh=
t notice below grub&#39;s one. Tomorrow I&#39;ll do the same for freebsd64 =
patch and will merge it<br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class=
=3D"gmail_quote"><div class=3D"im"><blockquote class=3D"gmail_quote" style=
=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; p=
adding-left: 1ex;">
Oh, I think it is quite compact already, have you got any suggestion<br>
to reduce its size ?<br>
<div></div></blockquote></div></div></blockquote><div>The only possibility =
I&#39;ve seen is to move grub_parser_execute out of kernel. However I don&#=
39;t=A0 think it&#39;s practicable. <br></div><blockquote class=3D"gmail_qu=
ote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0p=
t 0.8ex; padding-left: 1ex;">
<div class=3D"gmail_quote"><br><div class=3D"im"><blockquote class=3D"gmail=
_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt=
 0pt 0.8ex; padding-left: 1ex;"><div><br>
&gt; Also it would be good to write the current parser in &quot;grub&gt;&qu=
ot; prompt (not<br>
&gt; necessary for rescue prompt)<br>
<br>
</div>Good point.<br>
<font color=3D"#888888"><br>
--<br>
</font><div><div></div><div>Bean<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div></div><font color=3D"#888888"><br><br clear=
=3D"all"><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br>
</font></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladi=
mir &#39;phcoder&#39; Serbinenko<br>

--0015174c1d942fea960468e12794--


