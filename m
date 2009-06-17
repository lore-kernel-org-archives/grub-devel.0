Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGtS6-0005vv-4v
	for mharc-grub-devel@gnu.org; Wed, 17 Jun 2009 07:37:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGtS2-0005tq-Fd
	for grub-devel@gnu.org; Wed, 17 Jun 2009 07:37:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGtRx-0005qS-Hh
	for grub-devel@gnu.org; Wed, 17 Jun 2009 07:37:09 -0400
Received: from [199.232.76.173] (port=41318 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGtRw-0005qD-HE
	for grub-devel@gnu.org; Wed, 17 Jun 2009 07:37:04 -0400
Received: from mail-bw0-f213.google.com ([209.85.218.213]:49641)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGtRv-0001bM-Ro
	for grub-devel@gnu.org; Wed, 17 Jun 2009 07:37:04 -0400
Received: by bwz9 with SMTP id 9so406967bwz.42
	for <grub-devel@gnu.org>; Wed, 17 Jun 2009 04:37:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=G4O5DYfGYsgeHm/jYwwObTdGJ6IjyukUZ0lumv8YMMo=;
	b=e/miW1G0VvPYAiwPhOeCZkLBU0ujsY85Yki0IeIVMze9VJLs2kg2QveSwilr8M8UnN
	5zcx3ldLVliXzqzqAN2jg6eleoUazzlfX00oyjTDY6dqlZxRyGjJQfjQYsEhQaqMW1/d
	AfuGBdLOQTkkNF9WosBkyMhePtzzj479l8Ebc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=YDQ3Nz4eZ/Le1RtBeA1Za5/jTj8cL2F2XDUnx5pS3Ywf3aCj1TIGygnATso7bxaebg
	M3PqBiDD3b1tsCInwJ2qc7rjnCB7oowPXQ3y/EhFeoDkv+AB+kDMpz4Brgnb5ZgfFPo7
	Y6mxQsCvIYQGKyURm49s9weKX5JzKvpASECys=
MIME-Version: 1.0
Received: by 10.204.61.137 with SMTP id t9mr18287bkh.204.1245238622738; Wed, 
	17 Jun 2009 04:37:02 -0700 (PDT)
In-Reply-To: <20090616214709.GA31314@pina.cat>
References: <20090616214709.GA31314@pina.cat>
Date: Wed, 17 Jun 2009 13:37:02 +0200
Message-ID: <d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e6dee96ec4d8bd046c89b56b
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fw: gettext support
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
X-List-Received-Date: Wed, 17 Jun 2009 11:37:12 -0000

--0016e6dee96ec4d8bd046c89b56b
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello


> Comments for next steps to commit the patch are welcomed.

Quick look revealed that you haven't taken into account my comments exposed
here:  http://lists.gnu.org/archive/html/grub-devel/2009-04/msg00181.html

>
> (maybe I need to setup the "path" to access to /usr/share/locale in the
> Grub installation script in grub.cfg -e.g. search --fs-uuid ...- or we
> can do it afterwards?)
>
> Thanks,
>
> PS: any Grub developer living/working in London?
>
> --
> Carles Pina i Estany
>        http://pinux.info
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--0016e6dee96ec4d8bd046c89b56b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello<br><br><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" s=
tyle=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8e=
x; padding-left: 1ex;"><br>
Comments for next steps to commit the patch are welcomed.</blockquote><div>=
Quick look revealed that you haven&#39;t taken into account my comments exp=
osed here:=A0 <a href=3D"http://lists.gnu.org/archive/html/grub-devel/2009-=
04/msg00181.html">http://lists.gnu.org/archive/html/grub-devel/2009-04/msg0=
0181.html</a><br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
(maybe I need to setup the &quot;path&quot; to access to /usr/share/locale =
in the<br>
Grub installation script in grub.cfg -e.g. search --fs-uuid ...- or we<br>
can do it afterwards?)<br>
<br>
Thanks,<br>
<br>
PS: any Grub developer living/working in London?<br>
<font color=3D"#888888"><br>
--<br>
Carles Pina i Estany<br>
 =A0 =A0 =A0 =A0<a href=3D"http://pinux.info" target=3D"_blank">http://pinu=
x.info</a><br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir=
 &#39;phcoder&#39; Serbinenko<br>

--0016e6dee96ec4d8bd046c89b56b--


