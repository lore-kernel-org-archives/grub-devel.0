Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Luxto-0004wh-Nx
	for mharc-grub-devel@gnu.org; Fri, 17 Apr 2009 19:55:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Luxtm-0004wL-FQ
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:55:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Luxtl-0004w8-KE
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:55:09 -0400
Received: from [199.232.76.173] (port=60404 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Luxtl-0004w5-Fm
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:55:09 -0400
Received: from ey-out-1920.google.com ([74.125.78.145]:5135)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Luxtk-0000Mu-On
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:55:09 -0400
Received: by ey-out-1920.google.com with SMTP id 13so207412eye.24
	for <grub-devel@gnu.org>; Fri, 17 Apr 2009 16:55:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=IaAClpEQ3e0RzNF4Aj3+6H6fLlV3TtfeqrX4dqwbBv8=;
	b=V3+aJQzWnN40p++9L5aFH7dRqhtoPwY/n3Cgg+v841o4rXh1zBRFKATI7gk7GsuDH8
	pll47G6ptZaK+FVbTg/BCxcbSM544c8ynQ9fMIQHgDBAplFbFI58OJf8iijSfa5FFyTv
	5k3SYeq3p+T1CH+Dn2WfnTu1YuilUoz/QXisM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=kmsZ5SJMR2FXNrNmyZ0alRIdfKR76ZKZKT9a5ifIz9puNf3I00nBtE59CbmLjSV0qF
	x5XQFgOTJX7rpWAiyGndu6em/choXErE7a3vl8AoxqINrywfNZeioEurBkFfLiPAfmLF
	PDrE4L70HQSWgQIbCQgmd7jb5HIn//Y0pIRuU=
MIME-Version: 1.0
Received: by 10.210.17.2 with SMTP id 2mr1216787ebq.22.1240012507488; Fri, 17 
	Apr 2009 16:55:07 -0700 (PDT)
In-Reply-To: <d7ead6de0904171640g1175c0aka4146647a0f056b1@mail.gmail.com>
References: <49E51246.8070606@gmail.com>
	<cone.1240010570.620934.3361.1000@toolshiner.phx1.kidfixit.com>
	<d7ead6de0904171640g1175c0aka4146647a0f056b1@mail.gmail.com>
Date: Sat, 18 Apr 2009 01:55:07 +0200
Message-ID: <d7ead6de0904171655t7ce8715bn48b62fafd1a1396a@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174bf26606a1190467c8e90a
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] xnu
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
X-List-Received-Date: Fri, 17 Apr 2009 23:55:11 -0000

--0015174bf26606a1190467c8e90a
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

>
>       xnu_kernel /osstore/STAGE2/DARWIN/live/mach_kernel -v -s rd=md0
>>
> -v option controls the booter and not the kernel. It's totally ignored by
grub which always boots the kernel in verbose mode. In future I'll add a
command to load the splash which will switch to splash mode

--0015174bf26606a1190467c8e90a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"borde=
r-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-le=
ft: 1ex;"><div class=3D"gmail_quote"><div class=3D"im"><blockquote class=3D=
"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0=
pt 0pt 0pt 0.8ex; padding-left: 1ex;">
=A0 =A0 =A0 xnu_kernel /osstore/STAGE2/DARWIN/live/mach_kernel -v -s rd=3Dm=
d0<br>
 </blockquote></div></div></blockquote></div>-v option controls the booter =
and not the kernel. It&#39;s totally ignored by grub which always boots the=
 kernel in verbose mode. In future I&#39;ll add a command to load the splas=
h which will switch to splash mode<br>

--0015174bf26606a1190467c8e90a--


