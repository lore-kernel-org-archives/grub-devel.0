Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LQvbb-0002tn-M1
	for mharc-grub-devel@gnu.org; Sat, 24 Jan 2009 22:24:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LQvbZ-0002rY-KJ
	for grub-devel@gnu.org; Sat, 24 Jan 2009 22:24:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LQvbX-0002pR-2C
	for grub-devel@gnu.org; Sat, 24 Jan 2009 22:24:13 -0500
Received: from [199.232.76.173] (port=60081 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LQvbW-0002pD-Hr
	for grub-devel@gnu.org; Sat, 24 Jan 2009 22:24:10 -0500
Received: from fk-out-0910.google.com ([209.85.128.191]:16639)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1LQvbW-0000XP-2B
	for grub-devel@gnu.org; Sat, 24 Jan 2009 22:24:10 -0500
Received: by fk-out-0910.google.com with SMTP id 19so2017896fkr.10
	for <grub-devel@gnu.org>; Sat, 24 Jan 2009 19:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=BhPu3ZL+EL+WNFgrcJih/AUTJredySZ0cBF28ful/8w=;
	b=svy5uZlbLH5lRoVmegKtatOgXdFsedmCLCew1Onj1vqfhmYH0GDRMv0BEt7NqYBYXD
	GB2U3kLnGR9Z7eotZIMKC0k2iBr6c2OkM1s2KDNnLw3Pc1tMQz0WWaZVK4VYIndmbT8e
	/Rdprly6X+/5m6H5lTgqBbMZIQgl48TAKQX8s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=MICoeWPypzTOgl88I+/n9nkurGKAMxR1QbKIgU3lgUIEt5rX5p++BDscVo7pNRZJN4
	jztdI/oKa6u3I0khS9GJZulk/W6/ONbn5Mpsf4Dsgolp7YrmwTYNmE1iwnCH2Dml4dZy
	gMUGdEv1EtKvtJ3vtKPT4qGukEEcFsUnZDR+c=
MIME-Version: 1.0
Received: by 10.103.214.8 with SMTP id r8mr1112271muq.6.1232853847409; Sat, 24 
	Jan 2009 19:24:07 -0800 (PST)
In-Reply-To: <877i4lwzyb.fsf_-_@jidanni.org>
References: <8763ktpaxn.fsf@jidanni.org> <877i4lwzyb.fsf_-_@jidanni.org>
Date: Sat, 24 Jan 2009 21:24:07 -0600
Message-ID: <9f50a7a00901241924o3576e48dr45e8f5a5ae4c2dfb@mail.gmail.com>
From: Jerone Young <jerone@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636a7da93a282d10461462786
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: patches not acted upon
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
X-List-Received-Date: Sun, 25 Jan 2009 03:24:14 -0000

--001636a7da93a282d10461462786
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Next week I was going to hunt all the patches I personally missed or had not
been commited yet by someone else. Been so busy lately havn't had time. But
I did commit one of your patches.

1)[PATCH] grub-install message should mention --recheck
This one really isn't necessary.  Kind of agreed with the first commenter. I
don't have any strong feeling toward not including it. But it does seem like
something that users can easily find when using --help.

2) [semi-PATCH] grub.texi: emergency booting without root passwd
This patch isn't completed. Whould need to work on this more

3) cmdline.c: ESC at any time exits: only mentioned once
Not sure off head. Will check it though.

On Fri, Jan 23, 2009 at 2:05 PM, <jidanni@jidanni.org> wrote:

> I sent patches etc. last month, Subjects:
>  [PATCH] grub-install message should mention --recheck
>  [semi-PATCH] grub.texi: emergency booting without root passwd
>  cmdline.c: ESC at any time exits: only mentioned once
> but nobody acted on them one way or the other
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--001636a7da93a282d10461462786
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Next week I was going to hunt all the patches I personally missed or had no=
t been commited yet by someone else. Been so busy lately havn&#39;t had tim=
e. But I did commit one of your patches.<br><br>1)[PATCH] grub-install mess=
age should mention --recheck<br>
This one really isn&#39;t necessary.&nbsp; Kind of agreed with the first co=
mmenter. I don&#39;t have any strong feeling toward not including it. But i=
t does seem like something that users can easily find when using --help.<br=
>
<br>2) [semi-PATCH] grub.texi: emergency booting without root passwd<br>Thi=
s patch isn&#39;t completed. Whould need to work on this more<br><br>3) cmd=
line.c: ESC at any time exits: only mentioned once<br>Not sure off head. Wi=
ll check it though.<br>
<br><div class=3D"gmail_quote">On Fri, Jan 23, 2009 at 2:05 PM,  <span dir=
=3D"ltr">&lt;<a href=3D"mailto:jidanni@jidanni.org">jidanni@jidanni.org</a>=
&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"border-lef=
t: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1=
ex;">
I sent patches etc. last month, Subjects:<br>
&nbsp;[PATCH] grub-install message should mention --recheck<br>
&nbsp;[semi-PATCH] grub.texi: emergency booting without root passwd<br>
&nbsp;cmdline.c: ESC at any time exits: only mentioned once<br>
but nobody acted on them one way or the other<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

--001636a7da93a282d10461462786--


