Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LyK7W-0006YC-7Y
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2009 02:15:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LyK7T-0006Xq-VU
	for grub-devel@gnu.org; Mon, 27 Apr 2009 02:15:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LyK7N-0006XX-Ux
	for grub-devel@gnu.org; Mon, 27 Apr 2009 02:15:10 -0400
Received: from [199.232.76.173] (port=52990 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LyK7N-0006XU-RA
	for grub-devel@gnu.org; Mon, 27 Apr 2009 02:15:05 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:20788)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LyK7N-0005mA-CE
	for grub-devel@gnu.org; Mon, 27 Apr 2009 02:15:05 -0400
Received: by ti-out-0910.google.com with SMTP id b6so261093tic.10
	for <grub-devel@gnu.org>; Sun, 26 Apr 2009 23:15:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=CR8bjwZY2QHSf4ZzWikBgryXWL7jhIav31+OVPw5esE=;
	b=X7jlrqDju1dr0wee41NaXzM52GVheHrqJeoKSkCE8da23LzEvGM04SBfok+7TdCZpJ
	hzR6Xjd3x1UXfH2EDsPF+CgaO1cXdiHHnmVaqMSgDy+0cT0My+i3174N2pUdHhcDX4ks
	49hbc6xzDNPtEex+/IB/jdjTbXgJJf+YD35jg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=r2tGDGNzba+NI+vh+dTRHOuwB6g/fY1amln7jc5TXi6ItQqT6dpe35t8D+63W/Owox
	CrInPp5zCl8svv2j8NJycKY4ui6UP2cEQhqfiNXAJPW5tipAkA01BRv93wPP3UvExug8
	UqWGzRrmBWKloN0LvZRCvuNLgjR2Wcgve3j3M=
MIME-Version: 1.0
Received: by 10.110.47.17 with SMTP id u17mr390233tiu.50.1240812902870; Sun, 
	26 Apr 2009 23:15:02 -0700 (PDT)
In-Reply-To: <1240807939.4158.35.camel@ct>
References: <1240807939.4158.35.camel@ct>
Date: Mon, 27 Apr 2009 14:15:02 +0800
Message-ID: <ca0f59980904262315y7d443055tb5780ae8ede0998a@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Commands not executed in the else branch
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
X-List-Received-Date: Mon, 27 Apr 2009 06:15:12 -0000

Hi,

It's caused by the propagation of grub_errno value. This patch should fix i=
t.

diff --git a/normal/execute.c b/normal/execute.c
index 8bf6d17..aec4589 100644
--- a/normal/execute.c
+++ b/normal/execute.c
@@ -177,6 +177,7 @@ grub_script_execute_cmdif (struct grub_script_cmd *cmd)
      read from the env variable `?'.  */
   grub_script_execute_cmd (cmdif->exec_to_evaluate);
   result =3D grub_env_get ("?");
+  grub_errno =3D 0;

   /* Execute the `if' or the `else' part depending on the value of
      `?'.  */

On Mon, Apr 27, 2009 at 12:52 PM, Pavel Roskin <proski@gnu.org> wrote:
> Hello!
>
> While testing the new "test" command, I have found that the "else"
> branch is not executed in some cases. =A0"echo" and "set" are executed,
> but other commands are not. =A0Even "hello" is not working. =A0The proble=
m
> is not specific to the "test" command. =A0I can do it with "search" as
> well:
>
> grub> if search -f /; then echo 0; else hello; fi
> error: no such device
> grub> if search -f /; then echo 0; else echo Hello World; fi
> Hello World
> error: no such device
> grub> if search -f /; then echo 0; else echo 1; hello; echo 2; fi
> 1
> 2
> error: no such device
> grub>
>
> The problem disappears after there is a true condition in the "if" part.
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Bean


