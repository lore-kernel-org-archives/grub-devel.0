Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Le2wf-00008h-2C
	for mharc-grub-devel@gnu.org; Mon, 02 Mar 2009 02:52:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Le2wd-000081-QV
	for grub-devel@gnu.org; Mon, 02 Mar 2009 02:52:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Le2wc-00007Z-36
	for grub-devel@gnu.org; Mon, 02 Mar 2009 02:52:11 -0500
Received: from [199.232.76.173] (port=35846 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Le2wb-00007U-H8
	for grub-devel@gnu.org; Mon, 02 Mar 2009 02:52:09 -0500
Received: from mx20.gnu.org ([199.232.41.8]:13633)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <aleaxander@gmail.com>)
	id 1Le2wa-0001x8-QZ
	for grub-devel@gnu.org; Mon, 02 Mar 2009 02:52:08 -0500
Received: from mail-gx0-f160.google.com ([209.85.217.160])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <aleaxander@gmail.com>) id 1Le2wZ-0005Mh-4O
	for grub-devel@gnu.org; Mon, 02 Mar 2009 02:52:07 -0500
Received: by gxk4 with SMTP id 4so4343790gxk.18
	for <grub-devel@gnu.org>; Sun, 01 Mar 2009 23:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=zmyuoDSGGJmQsWMECKAAie7jMy8B6oIVOSUxC+vvRV0=;
	b=lXbZI1zIQAfcOXhZ/VbBR0RXt0jseqdlaSm8omSmH3Lee4ASqNgKi/X2l6ia3FR/Sd
	E5YSjDU67AekkHLFVkC+hhiUlkvXJXBfN3cNe4kMZm/j6gRZY3SNmpMkLFtzaNECP0rM
	aTvbRFtwsZO+9eXNqR8rocFj+tyWfRTuh/Y6Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=a6/80Guq17wV9oBUdpVK4hXT5K6+FYmkGByyHit+KJTJfEFEfwzpV0prXpUZ8X5IdE
	LkSY79PDkfBw6bh1HuNqmB9d1iB/GmdLU7nsy6ZlnJpH4FhfjnJg8vRZgzpLRe2dSa+Z
	/wsyWrPnf8BWj08vl2f22OMY/4naKMCDkWzok=
MIME-Version: 1.0
Received: by 10.150.98.18 with SMTP id v18mr9881675ybb.231.1235980325735; Sun, 
	01 Mar 2009 23:52:05 -0800 (PST)
In-Reply-To: <49A9260E.1020909@gmail.com>
References: <49A50DA2.20604@netsyncro.com> <49A532A3.1090007@gmail.com>
	<20090227210809.GK31629@thorin> <49A9260E.1020909@gmail.com>
Date: Mon, 2 Mar 2009 15:52:05 +0800
Message-ID: <b741c2440903012352w5460a3f4ifa065f8f9381a0e9@mail.gmail.com>
From: liu Aleaxander <aleaxander@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd519bc43cc5704641e18e9
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Interesting GSoC project ideas for 09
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
X-List-Received-Date: Mon, 02 Mar 2009 07:52:12 -0000

--000e0cd519bc43cc5704641e18e9
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sat, Feb 28, 2009 at 7:54 PM, phcoder <phcoder@gmail.com> wrote:

> ...
>
...
> Scripts:
> -Finish scripting engine, loops, functions, pipes,...
> Scripting engine is still incomplete
> -Runtime autoconfig.
> It scans all the drives and creates a list of detected OSes in grub2. Very
> useful for demonstrations and recovery.


HI,
are the "-Finish scripting engine, loops, functions, pipes,..." and
"-Runtime autoconfig" two different idea? or just AN idea but two tasks?

Thanks.

--000e0cd519bc43cc5704641e18e9
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Sat, Feb 28, 2009 at 7:54 PM, phcoder=
 <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.c=
om</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"bord=
er-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-l=
eft: 1ex;">
<div>... <br></div></blockquote><blockquote class=3D"gmail_quote" style=3D"=
border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; paddi=
ng-left: 1ex;"><div class=3D"Ih2E3d">...<br>
Scripts:<br>
-Finish scripting engine, loops, functions, pipes,...<br></div>
Scripting engine is still incomplete<br>
-Runtime autoconfig.<br>
It scans all the drives and creates a list of detected OSes in grub2. Very =
useful for demonstrations and recovery.</blockquote></div><br>HI,<br>are th=
e &quot;-Finish scripting engine, loops, functions, pipes,...&quot; and &qu=
ot;-Runtime autoconfig&quot; two different idea? or just AN idea but two ta=
sks?<br>
<br>Thanks.<br>

--000e0cd519bc43cc5704641e18e9--


