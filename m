Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LvwjJ-0003qi-7s
	for mharc-grub-devel@gnu.org; Mon, 20 Apr 2009 12:52:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LvwjH-0003p4-A7
	for grub-devel@gnu.org; Mon, 20 Apr 2009 12:52:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LvwjC-0003ll-T9
	for grub-devel@gnu.org; Mon, 20 Apr 2009 12:52:22 -0400
Received: from [199.232.76.173] (port=56297 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LvwjC-0003lT-Jl
	for grub-devel@gnu.org; Mon, 20 Apr 2009 12:52:18 -0400
Received: from mx20.gnu.org ([199.232.41.8]:62367)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1LvwjC-0008Uk-2X
	for grub-devel@gnu.org; Mon, 20 Apr 2009 12:52:18 -0400
Received: from mail-ew0-f160.google.com ([209.85.219.160])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LvwjB-0007M6-0b
	for grub-devel@gnu.org; Mon, 20 Apr 2009 12:52:17 -0400
Received: by ewy4 with SMTP id 4so1874517ewy.42
	for <grub-devel@gnu.org>; Mon, 20 Apr 2009 09:52:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=8kCTqZ8tDtHvaSAWr0agaVbxBrxdfjBpuhsqLcLzHyk=;
	b=VhPndfpGbdSqUTxnKV4vr4qVJHuJH5o0xY5zpNE0VDr7PxQlRHWtku0YEOcRCqNBTD
	QVO7w0ivVrwAEq98JjMkY0Mg4/yoerUWd6yE9rNGjkRJH3fitIPdwdjtw+PqHIgJxvPU
	OSapymJID618I3c3F03l646h3RSsNaAtrObTc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=wvtldqigwCs1Pb+f61Jd+Qn9NCtYF7XuDiot13ylhHiSs57CFqWxZIcNTFA/egAeE3
	b+yklphK4jIb4PeNPn9gYqzfg/UU/+8FGHpYLBOoTiK1rpnrGV/UG4CTl4QP268CzEDY
	0T8S/JNwUq29HBHr792NmAJiLxog+WCktMMOc=
MIME-Version: 1.0
Received: by 10.210.109.10 with SMTP id h10mr3939820ebc.45.1240246334399; Mon, 
	20 Apr 2009 09:52:14 -0700 (PDT)
In-Reply-To: <7abf96460904200533x61c4f8c3le1473ce0b5048584@mail.gmail.com>
References: <7abf96460904200533x61c4f8c3le1473ce0b5048584@mail.gmail.com>
Date: Mon, 20 Apr 2009 18:52:14 +0200
Message-ID: <d7ead6de0904200952h538a6ff9le68eec386578083d@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd1e2c43229150467ff5a6b
X-detected-kernel: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Booting to .iso? - Possible with GRUB4DOS - Please add this 
	support to GRUB2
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
X-List-Received-Date: Mon, 20 Apr 2009 16:52:23 -0000

--000e0cd1e2c43229150467ff5a6b
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Usefulness of this is limited to situation where payload uses bios calls
which are quite few (dos and dos based tools, some booters). You can't boot
a modern OS this way: it will fail the millisecond OS switches to its own
drivers. Additionally to do such thing you need to leave kernel in memory.
Leaving kernel in memory can be useful in some situations but needs memory
restructuring. Follow parallel thread on moving kernel to high memory

On Mon, Apr 20, 2009 at 2:33 PM, Chip Panarchy <forumanarchy@gmail.com>wrote:

> Hello
>
> Please add support for booting to a .iso into GRUB2.
>
> More info: http://www.boot-land.net/forums/index.php?showtopic=5041
>
> Thanks in advance,
>
> Panarchy
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--000e0cd1e2c43229150467ff5a6b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Usefulness of this is limited to situation where payload uses bios calls wh=
ich are quite few (dos and dos based tools, some booters). You can&#39;t bo=
ot a modern OS this way: it will fail the millisecond OS switches to its ow=
n drivers. Additionally to do such thing you need to leave kernel in memory=
. Leaving kernel in memory can be useful in some situations but needs memor=
y restructuring. Follow parallel thread on moving kernel to high memory<br>
<br><div class=3D"gmail_quote">On Mon, Apr 20, 2009 at 2:33 PM, Chip Panarc=
hy <span dir=3D"ltr">&lt;<a href=3D"mailto:forumanarchy@gmail.com">forumana=
rchy@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" s=
tyle=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8e=
x; padding-left: 1ex;">
Hello<br>
<br>
Please add support for booting to a .iso into GRUB2.<br>
<br>
More info: <a href=3D"http://www.boot-land.net/forums/index.php?showtopic=
=3D5041" target=3D"_blank">http://www.boot-land.net/forums/index.php?showto=
pic=3D5041</a><br>
<br>
Thanks in advance,<br>
<br>
Panarchy<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

--000e0cd1e2c43229150467ff5a6b--


