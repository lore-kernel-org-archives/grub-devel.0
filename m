Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHjXb-0003vR-CI
	for mharc-grub-devel@gnu.org; Fri, 19 Jun 2009 15:14:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHjXZ-0003v3-GH
	for grub-devel@gnu.org; Fri, 19 Jun 2009 15:14:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHjXU-0003ug-Hd
	for grub-devel@gnu.org; Fri, 19 Jun 2009 15:14:20 -0400
Received: from [199.232.76.173] (port=47835 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHjXU-0003ud-C5
	for grub-devel@gnu.org; Fri, 19 Jun 2009 15:14:16 -0400
Received: from mail-bw0-f216.google.com ([209.85.218.216]:58488)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MHjXT-0003qE-Pa
	for grub-devel@gnu.org; Fri, 19 Jun 2009 15:14:16 -0400
Received: by bwz12 with SMTP id 12so529923bwz.42
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 12:14:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=h+AC2lPHFNsFoijMWhBzKZwg8U/niuKiQy0/jWjQyis=;
	b=H2OqVH86B6NvzUHs5LSowuO2GC4gPASYKmJXQ4sTAiz543WuKA3fJEZWB9U5YDneZq
	ihVt6VgdAckLrXCMI7qfO1IBmjn+Ke/cVpPwAraPQrxJDJb6FL7VH/45ngEmQ9Hc/xas
	tSLTfLdDRwKWmTAF0Up9RPk9CuLnKNnQUgXek=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Zwmf0jiGw5W7V7rGzV4UfuSTxMICDc5jHtjtfiQUqdn6+INMZQZ38UcdpcQNBtVI2k
	l9IjEmkUb6yRxaSbOe51eX5VVjvgdT8HInR0xG0Bxpm89y7S21S4K0UApv8CHSvzt3jg
	in1xgIF/gbBvYDO6zitUJ9Q9fFX4AqvZWhgUU=
MIME-Version: 1.0
Received: by 10.204.59.14 with SMTP id j14mr2898881bkh.39.1245438854744; Fri, 
	19 Jun 2009 12:14:14 -0700 (PDT)
In-Reply-To: <d7ead6de0906191144p4fe95cc3r8b6d8087e71d1740@mail.gmail.com>
References: <d7ead6de0906190758l35021d68v6843251a42f1e0d2@mail.gmail.com>
	<1245424852.3431.30.camel@mj>
	<d7ead6de0906190854p318610s969e23f4f63d1400@mail.gmail.com>
	<1245430369.28417.46.camel@mj>
	<d7ead6de0906191144p4fe95cc3r8b6d8087e71d1740@mail.gmail.com>
Date: Fri, 19 Jun 2009 21:14:14 +0200
Message-ID: <d7ead6de0906191214h3cdd56c2g3ce7b4570810af89@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636c5bf1c86cc9e046cb85426
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix SigSegV and hang with grub-emu-usb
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
X-List-Received-Date: Fri, 19 Jun 2009 19:14:22 -0000

--001636c5bf1c86cc9e046cb85426
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

>
>> I would check why it was needed.
>>
> It seems it's unnecessary. I removed them and it didn't generate any
> warnings. Now I followed your recommendation and they build system with my
> previous fixes picked it right
>
These definitions were used before grub-probe used grub_init_all and
grub_fini_all. It should be safe to remove
And just ignore Changelog changes in make last patch

>
>
>> --
>> Regards,
>> Pavel Roskin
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
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5bf1c86cc9e046cb85426
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"b=
order-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; paddin=
g-left: 1ex;"><div class=3D"gmail_quote"><div class=3D"im"><blockquote clas=
s=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margi=
n: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div><br>
</div>I would check why it was needed.<br>
<font color=3D"#888888"></font></blockquote></div><div>It seems it&#39;s un=
necessary. I removed them and it didn&#39;t generate any warnings. Now I fo=
llowed your recommendation and they build system with my previous fixes pic=
ked it right </div>
</div></blockquote><div>These definitions were used before grub-probe used =
grub_init_all and grub_fini_all. It should be safe to remove<br>And just ig=
nore Changelog changes in make last patch <br></div><blockquote class=3D"gm=
ail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt =
0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"gmail_quote"><div><br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><font color=
=3D"#888888"><br>
--<br>
</font><div class=3D"im"><div><div></div><div>Regards,<br>
Pavel Roskin<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></div></blockquote></div><font color=3D"#888888"><br><br clear=
=3D"all"><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br><br=
>Personal git repository: <a href=3D"http://repo.or.cz/w/grub2/phcoder.git"=
 target=3D"_blank">http://repo.or.cz/w/grub2/phcoder.git</a><br>


</font></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladi=
mir &#39;phcoder&#39; Serbinenko<br><br>Personal git repository: <a href=3D=
"http://repo.or.cz/w/grub2/phcoder.git">http://repo.or.cz/w/grub2/phcoder.g=
it</a><br>


--001636c5bf1c86cc9e046cb85426--


