Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M3kOF-0007fu-2j
	for mharc-grub-devel@gnu.org; Tue, 12 May 2009 01:18:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M3kOB-0007fh-DW
	for grub-devel@gnu.org; Tue, 12 May 2009 01:18:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M3kO5-0007fV-OO
	for grub-devel@gnu.org; Tue, 12 May 2009 01:18:50 -0400
Received: from [199.232.76.173] (port=36825 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M3kO5-0007fS-Hb
	for grub-devel@gnu.org; Tue, 12 May 2009 01:18:45 -0400
Received: from mail-qy0-f116.google.com ([209.85.221.116]:61489)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1M3kO5-0006F2-9E
	for grub-devel@gnu.org; Tue, 12 May 2009 01:18:45 -0400
Received: by qyk14 with SMTP id 14so4888496qyk.14
	for <grub-devel@gnu.org>; Mon, 11 May 2009 22:18:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=GlgkLRkLPKMIiZbE31955+4U9GdPq4zXJku7Dg2SMHA=;
	b=KZ1mzYdRGIbnR1gK5VDzO7SBrcNW3Zj/7rPC6mBnu4g992f54GuBbjPzZQ3d34I4aJ
	9Rpo/l10fkK07232FRVzWUYOhvBZpY9ptoRA2ku4qwlJbPWfPMbDViVoM6BmZTKI8Mqq
	oGeUjC7i8gM+2CyUp/J4Os7avBk24qiwBA3lk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=taXWMUmMrpA+ZX+DoWyCm81J2/7E13iJ3vWb4zJa+jolyBQEHNNBohGn8UsemPmxBy
	3J/RDHwHDwTpTice8JGquroJ3iE21CaR39OQP3fUvXEms3gMeOQixbkrIFNI2dZ+sMo5
	R1YTYW/WhkP955H+LRPIki8Wj60I405TP6vwA=
MIME-Version: 1.0
Received: by 10.220.44.200 with SMTP id b8mr11960914vcf.62.1242105524774; Mon, 
	11 May 2009 22:18:44 -0700 (PDT)
In-Reply-To: <48f46e890905112023l7411a75s8d3a411d368d430e@mail.gmail.com>
References: <d7ead6de0905100946q561ce8bcgab880b6efcd22d0a@mail.gmail.com>
	<48f46e890905110348u23ca548bh68b068cb4cc9008@mail.gmail.com>
	<d7ead6de0905110930o26f8aa8cu489e5f4f0923e32c@mail.gmail.com>
	<d7ead6de0905110945rf897e8exa7869954ab28dec6@mail.gmail.com>
	<acc911d90905111104m3d976968h16d8e71d30e2e472@mail.gmail.com>
	<d7ead6de0905111854u1583f0daua7ced6083094261f@mail.gmail.com>
	<48f46e890905112023l7411a75s8d3a411d368d430e@mail.gmail.com>
Date: Tue, 12 May 2009 15:18:44 +1000
Message-ID: <48f46e890905112218yf926cbexa2b4b89ef9d44fc1@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e64654ca93e7710469b03af9
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Make grub2 compile with Apple's gcc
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
X-List-Received-Date: Tue, 12 May 2009 05:18:52 -0000

--0016e64654ca93e7710469b03af9
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Also good for cross compile  --target=i386, running grub32.efi on
MacBook2,1.

On Tue, May 12, 2009 at 1:23 PM, Peter Cros <pxwpxw8@gmail.com> wrote:

>
> All good now, with the addition of grub-mkimage.c prefix workaround and
> apple2.diff. (grub2 rev2202)
>
> (x86_64 grub.efi booting ubuntu904 2.6.28-amd64 on MBP4,1).
>
>
>
> --
Cros (pxw)

--0016e64654ca93e7710469b03af9
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Also good for cross compile=A0 --target=3Di386, running grub32.efi on MacBo=
ok2,1.<br><br><div class=3D"gmail_quote">On Tue, May 12, 2009 at 1:23 PM, P=
eter Cros <span dir=3D"ltr">&lt;<a href=3D"mailto:pxwpxw8@gmail.com">pxwpxw=
8@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div><br></div><d=
iv>All good now, with the addition of grub-mkimage.c prefix workaround and =
apple2.diff. (grub2 rev2202)</div>
<div><br></div><div>(x86_64 grub.efi booting ubuntu904 2.6.28-amd64 on MBP4=
,1).</div><div><div></div><div class=3D"h5"><div><br></div>
<br><br></div></div></blockquote></div>-- <br>Cros (pxw)<br><br><br>

--0016e64654ca93e7710469b03af9--


