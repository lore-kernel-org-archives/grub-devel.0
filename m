Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1KaX-0008PY-NF
	for mharc-grub-devel@gnu.org; Fri, 23 Oct 2009 09:53:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1KaW-0008OP-IU
	for grub-devel@gnu.org; Fri, 23 Oct 2009 09:53:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1KaR-0008Kb-Qg
	for grub-devel@gnu.org; Fri, 23 Oct 2009 09:53:52 -0400
Received: from [199.232.76.173] (port=56053 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1KaR-0008KW-Lt
	for grub-devel@gnu.org; Fri, 23 Oct 2009 09:53:47 -0400
Received: from mail-pz0-f192.google.com ([209.85.222.192]:50689)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <nando4eva@gmail.com>) id 1N1KaR-0004ew-4u
	for grub-devel@gnu.org; Fri, 23 Oct 2009 09:53:47 -0400
Received: by pzk30 with SMTP id 30so6704819pzk.24
	for <grub-devel@gnu.org>; Fri, 23 Oct 2009 06:53:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=4SK+K1y0RgV9zUy0r6HDJto4hovXJvNChIFOAaR2aHQ=;
	b=IkWBxUhekFv8DKFWqzO0MxV8nVHEcS6hFr4aZHcRDQCno3Fwf177DeWgxPqR3DQBAz
	yhwZ1/WTxG1rEM+33Wn6w66dDkdkh0M87LVZHJoY+x5CjTE2RmlOigxP8QZrBCLqPiYe
	5zWTH1ZqFRe5Xcoxu0jWBG6pgxj/3ckywgWgc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Dkc/eL5k3Zm0kN6LDKabrHlrVREe/jMDbqUrFMDE+x9DstGFjpzez+TDLo9lZCJ4yf
	FIZ+U2OaA6IhjEuJXQzsNyxgrbV+jUWOv04iNUqQt0qL7Q1zNUOi75g4zjS0ZnoqAE6H
	fUTlgIe/7irX7DiQbDheg9TcgKpp+vAPsoXw4=
MIME-Version: 1.0
Received: by 10.142.2.10 with SMTP id 10mr866130wfb.99.1256306025855; Fri, 23 
	Oct 2009 06:53:45 -0700 (PDT)
In-Reply-To: <4AE0475F.2050107@gmail.com>
References: <4116f8730910220433ga7d2237q8a72589713c13d94@mail.gmail.com>
	<4AE0475F.2050107@gmail.com>
Date: Sat, 24 Oct 2009 00:53:45 +1100
Message-ID: <4116f8730910230653s5f7e2bfatb17668ce91716ec@mail.gmail.com>
From: Nando <nando4eva@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00504502ad78667ac304769a8afe
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Feature Request: 32-bit mem write and 'setpci -s' type command
	in menu.lst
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
X-List-Received-Date: Fri, 23 Oct 2009 13:53:52 -0000

--00504502ad78667ac304769a8afe
Content-Type: text/plain; charset=ISO-8859-1

Hi Vlad,

Thank you for this! Just what I was looking for. With pciexbar I'll be able
to do the equivalent of setpci by calculating the addresses needing memory
writes.

Another question -  is there any "write_dump" sort of command where  I can
give an address, a file and it writes the binary data of the file at the
starting address up to the EOF marker? Would help overcome my mPCIe
whitelisting where i have a DOS workaround in place to do exactly that. I
see there is hexdump and dump but neither appear to provide such function.
If it doesn't exist, can a request be made to add it? eg:

write_dump ADDRESS FILE
eg: write_dump 0xF8000000  dump_file

Nando


On Thu, Oct 22, 2009 at 10:51 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> > write 0xFED93418 0xC330005
> look at write_dword
> >
>

--00504502ad78667ac304769a8afe
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi Vlad,<br><br>Thank you for this! Just what I was looking for. With pciex=
bar I&#39;ll be able to do the equivalent of setpci by calculating the addr=
esses needing memory writes. <br><br>Another question -=A0 is there any &qu=
ot;write_dump&quot; sort of command where=A0 I can give an
address, a file and it writes the binary data of the file at the
starting address up to the EOF marker? Would help overcome my mPCIe
whitelisting where i have a DOS workaround in place to do exactly that. I s=
ee there is hexdump and dump but neither appear to provide such function. I=
f it doesn&#39;t exist, can a request be made to add it? eg:<br><br>write_d=
ump ADDRESS FILE<br>
eg: write_dump 0xF8000000=A0 dump_file<br><br>Nando<br><br><br><div class=
=3D"gmail_quote">On Thu, Oct 22, 2009 at 10:51 PM, Vladimir &#39;phcoder&#3=
9; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com" ta=
rget=3D"_blank">phcoder@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">&gt; write 0xFED9=
3418 0xC330005<br>
look at write_dword<br>
<div>&gt;<br></div></blockquote><div><br></div></div>

--00504502ad78667ac304769a8afe--


