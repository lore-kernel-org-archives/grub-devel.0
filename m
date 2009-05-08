Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M2O4k-0006X4-Op
	for mharc-grub-devel@gnu.org; Fri, 08 May 2009 07:17:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M2O4h-0006VP-Oz
	for grub-devel@gnu.org; Fri, 08 May 2009 07:17:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M2O4d-0006Ta-PI
	for grub-devel@gnu.org; Fri, 08 May 2009 07:17:07 -0400
Received: from [199.232.76.173] (port=48368 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M2O4d-0006TU-Ky
	for grub-devel@gnu.org; Fri, 08 May 2009 07:17:03 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:52190)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M2O4d-0003pC-4S
	for grub-devel@gnu.org; Fri, 08 May 2009 07:17:03 -0400
Received: by ewy6 with SMTP id 6so1848324ewy.42
	for <grub-devel@gnu.org>; Fri, 08 May 2009 04:16:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=uihyf3Alrow5FmXvOw3UoKufOtp1P+V249ZXtH9p3SI=;
	b=MM4IQVkDGnl/jLdoy0T3Tk47DVWxt4usg5cjYmtaPzIK7LEmzZs2qap7n2M/Mbnv+4
	R5ZgcdRHikPB6Rx+ff9JVti3n9p2WnO+6sfEUtNsuy7drZiEDE/wL2U6qlXkvfE2+PQO
	8d19C/XrnvLlh3KpnRxpV8pIBsPxemrzuF2/Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=SbIXULceSyvTLWDHidd6/T8NLqV4eDwMYAGH9CDkaeow/rlWMdBG+/UJ3Qz5Q/GGKt
	nUtLRjWcV7vt7WA4Sdx0nVyvCZKcvBGpHlQ9Isy0k2rNMD8Sd6gYBbnVmV2qLU5KEej1
	CW8GmpzE3dHCgu+J3di/VMY4GA/rkCcR5TABo=
MIME-Version: 1.0
Received: by 10.210.13.9 with SMTP id 9mr565808ebm.63.1241781417762; Fri, 08 
	May 2009 04:16:57 -0700 (PDT)
In-Reply-To: <1f29b8940905080048i24f0b441w151f915ce81ed8aa@mail.gmail.com>
References: <1f29b8940905080048i24f0b441w151f915ce81ed8aa@mail.gmail.com>
Date: Fri, 8 May 2009 13:16:57 +0200
Message-ID: <d7ead6de0905080416l59eb6f32y67d2a90f72064b5a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c172a4b6118046964c4bf
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub Scripting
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
X-List-Received-Date: Fri, 08 May 2009 11:17:08 -0000

--0015174c172a4b6118046964c4bf
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Fri, May 8, 2009 at 9:48 AM, Chris Umphress <umphress@gmail.com> wrote:

> Hey,
>
> We have some computers that need a boot loader to self-destruct at the
> end of a school year. In order to accomplish this we would like to use
> Grub scripting. From what I have been able to find, the support is
> incomplete and we would have to write the code to self-destruct
> somehow.
>
Why do you need this? Remember that destroying bootloader leaves all the
data intact. Furthermore it looks like that your goal is to restrict a
legitimate freedom. I can't be sure of it since I don't know more details
but don't expect us to help you to restrict freedom.

>
> What is required to get the scripting engine functional enough? I
> should be able to dedicate a couple days to this. Granted, that isn't
> much but I'm hoping it will be enough.
>
> Thanks!
>
> --
> Chris Umphress <http://www.epicvoyage.org>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174c172a4b6118046964c4bf
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Fri, May 8, 2009 at 9:48 AM, Chris Um=
phress <span dir=3D"ltr">&lt;<a href=3D"mailto:umphress@gmail.com">umphress=
@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; p=
adding-left: 1ex;">
Hey,<br>
<br>
We have some computers that need a boot loader to self-destruct at the<br>
end of a school year. In order to accomplish this we would like to use<br>
Grub scripting. From what I have been able to find, the support is<br>
incomplete and we would have to write the code to self-destruct<br>
somehow.<br>
</blockquote><div>Why do you need this? Remember that destroying bootloader=
 leaves all the data intact. Furthermore it looks like that your goal is to=
 restrict a legitimate freedom. I can&#39;t be sure of it since I don&#39;t=
 know more details but don&#39;t expect us to help you to restrict freedom.=
 <br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
What is required to get the scripting engine functional enough? I<br>
should be able to dedicate a couple days to this. Granted, that isn&#39;t<b=
r>
much but I&#39;m hoping it will be enough.<br>
<br>
Thanks!<br>
<font color=3D"#888888"><br>
--<br>
Chris Umphress &lt;<a href=3D"http://www.epicvoyage.org" target=3D"_blank">=
http://www.epicvoyage.org</a>&gt;<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladi=
mir &#39;phcoder&#39; Serbinenko<br>

--0015174c172a4b6118046964c4bf--


