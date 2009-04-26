Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ly6dG-0001eZ-6H
	for mharc-grub-devel@gnu.org; Sun, 26 Apr 2009 11:51:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ly6dE-0001e3-5X
	for grub-devel@gnu.org; Sun, 26 Apr 2009 11:51:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ly6d8-0001dr-OP
	for grub-devel@gnu.org; Sun, 26 Apr 2009 11:51:02 -0400
Received: from [199.232.76.173] (port=54981 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ly6d8-0001do-Hu
	for grub-devel@gnu.org; Sun, 26 Apr 2009 11:50:58 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:46128)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Ly6d8-0001P7-1D
	for grub-devel@gnu.org; Sun, 26 Apr 2009 11:50:58 -0400
Received: by ewy6 with SMTP id 6so1715131ewy.42
	for <grub-devel@gnu.org>; Sun, 26 Apr 2009 08:50:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=rWrVHDn69W8r26hxSJVJpAIutOGFaK8NYpjlVLzrVH8=;
	b=bBKAvn5BbBO/fbwmF+rIUnpq2FBt4Cs6GxIfGG4cTT9ym5asrOpzj8dxriasNnVoEM
	YzuiuUYoR48NVuJXYrr5CiPXJwonAZdo4ocJtWevBedTmOOuWgUd7awhBE34DlcJHMwj
	N9eDZQRJroVXz/g5VhvWTKVQFIQt5FRrbGvDE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=HNmyWCb6m/Q41dp3qHuaLXArFBmr1Rgz/7P9Q4Fw0iPLPx7ZM5b5odpsPk9gXTo/1y
	2AxuQy0t1b9PJHg7on97VyUI9Kq9K0gUFHjvuXjqtshmJ+jXHHDD0L1QbNkuGvuXQw2l
	DTIoCrkwtiiiDLXKY/OeeTrkRs2iMcSMxynJ8=
MIME-Version: 1.0
Received: by 10.211.166.2 with SMTP id t2mr3649738ebo.92.1240761057040; Sun, 
	26 Apr 2009 08:50:57 -0700 (PDT)
In-Reply-To: <ca0f59980904110936p13b63ceeh4594201cfdc73878@mail.gmail.com>
References: <ca0f59980904110936p13b63ceeh4594201cfdc73878@mail.gmail.com>
Date: Sun, 26 Apr 2009 17:50:57 +0200
Message-ID: <d7ead6de0904260850k35090c26j611537be65c6bbf0@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c3f0c0e59120468773270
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
X-List-Received-Date: Sun, 26 Apr 2009 15:51:04 -0000

--0015174c3f0c0e59120468773270
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello this patch breaks  grub-emu. Also some files include grub/rescue.h and
this has to be fixed.
Also there is a bug is that in case of syntax error reader continues to ask
for more lines. E.g
grub> if
>;
syntax error
>
Then it's impossible to exit from this "bug mode". It's not your fault but
since you touch this code could you fix this?
This patch increases the size of kernel by 504 bytes and the size of
core.img by 224 bytes. Is there a way to do the same thing in a more compact
way?
Also it would be good to write the current parser in "grub>" prompt (not
necessary for rescue prompt)

On Sat, Apr 11, 2009 at 6:36 PM, Bean <bean123ch@gmail.com> wrote:

> Hi,
>
> This patch moves the parser from normal.mod to script/sh, it also
> split rescue mode to rescue_reader and rescue_parser.
>
> dynamic command support and auto fs loader is moved to standalone
> source file normal/dyncmd.c and normal/autofs.c.
>
> --
> Bean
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

--0015174c3f0c0e59120468773270
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello this patch breaks=A0 grub-emu. Also some files include grub/rescue.h =
and this has to be fixed. <br>Also there is a bug is that in case of syntax=
 error reader continues to ask for more lines. E.g<br>grub&gt; if<br>&gt;;<=
br>
syntax error<br>&gt;<br>Then it&#39;s impossible to exit from this &quot;bu=
g mode&quot;. It&#39;s not your fault but since you touch this code could y=
ou fix this?<br>This patch increases the size of kernel by 504 bytes and th=
e size of core.img by 224 bytes. Is there a way to do the same thing in a m=
ore compact way?<br>
Also it would be good to write the current parser in &quot;grub&gt;&quot; p=
rompt (not necessary for rescue prompt)<br><br><div class=3D"gmail_quote">O=
n Sat, Apr 11, 2009 at 6:36 PM, Bean <span dir=3D"ltr">&lt;<a href=3D"mailt=
o:bean123ch@gmail.com" target=3D"_blank">bean123ch@gmail.com</a>&gt;</span>=
 wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">Hi,<br>
<br>
This patch moves the parser from normal.mod to script/sh, it also<br>
split rescue mode to rescue_reader and rescue_parser.<br>
<br>
dynamic command support and auto fs loader is moved to standalone<br>
source file normal/dyncmd.c and normal/autofs.c.<br>
<br>
--<br>
<font color=3D"#888888">Bean<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir=
 &#39;phcoder&#39; Serbinenko<br>

--0015174c3f0c0e59120468773270--


