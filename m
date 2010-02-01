Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nc2TO-000772-Pa
	for mharc-grub-devel@gnu.org; Mon, 01 Feb 2010 15:02:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nc2TN-00076h-CS
	for grub-devel@gnu.org; Mon, 01 Feb 2010 15:02:13 -0500
Received: from [199.232.76.173] (port=35229 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nc2TL-00076X-Ug
	for grub-devel@gnu.org; Mon, 01 Feb 2010 15:02:11 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <gburanov@gmail.com>) id 1Nc2TJ-0001kv-0q
	for grub-devel@gnu.org; Mon, 01 Feb 2010 15:02:11 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:51901)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gburanov@gmail.com>) id 1Nc2TI-0001kp-OC
	for grub-devel@gnu.org; Mon, 01 Feb 2010 15:02:08 -0500
Received: by bwz7 with SMTP id 7so3037713bwz.26
	for <grub-devel@gnu.org>; Mon, 01 Feb 2010 12:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:message-id:subject:to:cc:content-type;
	bh=ttpp5gDfnC5haJEsO86zQKum7BnCU5aQ4JomzQmjyuI=;
	b=MrW3A8vs5IaakbbGM1OwoL+iT8MLmOQGsfYHycX4wbBLqQQ+3TIE/Cm3GUOdlyR+Zb
	iRpcIRcpdOpF3BIbF9ggNTrSo5uHzpztq1zrRL/alQCassnky4xx4duDyuRGP1BxemPU
	nEwNGpQFXH7meJWZ18v0iJKoxBthMDZivTs/s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	b=piFejZh1OiBZApmNXh/2n2m1WXHPANCrpF8VHMPPb245twElYlkA5cLGT0sEVU14Wx
	e/Z2MNydjprJLgUUnDghSpMNcL0m+C89gN/r1tEspZIdfZgIa2xiYuLrHFTYwbDu3fVF
	ZGLZLh0OZe7B6h+iltQiQRCq0RmKfCQYb+tjM=
MIME-Version: 1.0
Received: by 10.204.33.69 with SMTP id g5mr265934bkd.167.1265054527319; Mon, 
	01 Feb 2010 12:02:07 -0800 (PST)
In-Reply-To: <4B66F393.9090205@gmail.com>
References: <28743023.11265007634572.JavaMail.root@wombat> 
	<4B66DCF8.7030500@rfc2549.org> <4B66DF9C.4060802@gmail.com> 
	<d516a67d1002010608i3878891pd909bb6230dd699f@mail.gmail.com> 
	<4B66F393.9090205@gmail.com>
From: George Buranov <gburanov@gmail.com>
Date: Mon, 1 Feb 2010 23:01:47 +0300
Message-ID: <d516a67d1002011201k33a628b6o2d939eb1d3843adb@mail.gmail.com>
To: =?ISO-8859-7?Q?Vladimir_=27=F6=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: multipart/alternative; boundary=00032555930ab8f02f047e8f750d
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Build GRUB for UEFI (not EFI), 64 bit
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 01 Feb 2010 20:02:13 -0000

--00032555930ab8f02f047e8f750d
Content-Type: text/plain; charset=ISO-8859-1

Hm hm that sounds very interesing. Can you please send me your compiled EFI
file? I will test it on my UEFI. If it work than it's the problem of my
compilation, if not then it's the problem of my UEFI implementation

Regards,
Georgy

>

> I tested with 64-bit qemu-tianocore actually, and in this case it's not
> an emulation.
> > Regards,
> > Georgy
> >
>

--00032555930ab8f02f047e8f750d
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hm hm that sounds very interesing. Can you please send me your compiled EFI=
 file? I will test it on my UEFI. If it work than it&#39;s the problem of m=
y compilation, if not then it&#39;s the problem of my UEFI implementation<d=
iv>

=A0=A0<br clear=3D"all">Regards,<br>Georgy<br>
<br>&gt;<br><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;"><div=
 class=3D"im">I tested with 64-bit qemu-tianocore actually, and in this cas=
e it&#39;s not<br>


an emulation.<br>
</div><div class=3D"im">&gt; Regards,<br>
&gt; Georgy<br>
&gt;<br></div></blockquote></div></div>

--00032555930ab8f02f047e8f750d--


