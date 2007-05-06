Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hkash-0002bm-NY
	for mharc-grub-devel@gnu.org; Sun, 06 May 2007 03:10:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hkasg-0002Xa-DW
	for grub-devel@gnu.org; Sun, 06 May 2007 03:10:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hkase-0002Rx-QA
	for grub-devel@gnu.org; Sun, 06 May 2007 03:10:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hkase-0002Rk-No
	for grub-devel@gnu.org; Sun, 06 May 2007 03:10:04 -0400
Received: from wx-out-0506.google.com ([66.249.82.225])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jyckcrl@gmail.com>) id 1Hkalo-0005Ps-GF
	for grub-devel@gnu.org; Sun, 06 May 2007 03:03:00 -0400
Received: by wx-out-0506.google.com with SMTP id s17so1171078wxc
	for <grub-devel@gnu.org>; Sun, 06 May 2007 00:02:59 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=RnN56FVGvfq+RSY6emrJSbIg0lMT2y+odR8H4+oSob6qcTYof1f8+1JnLcmT6ZvDaIQqrjFVNB080XSm4h3f/0rpR3VdFRRlTSXovmjJcoamkDK4jJpLg+rdoFMJenvxtXWnGyx/2Dzi+kWK8cV52HAc4IsOrvZKxOqblWKKDWA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=lz5hcm8EL9VL9OePxPDM6ctYgR9Z3mlQgEWA5yRYKUJIOUUUe/ekn/pwRKkRD8jwGy+vmH924uCBKnmi+FzdlpEDJKbdDuocm3TI8gyl+R3lthp4kTftADBn3pFFw63oN2w09lDZ3chC4gDlSldDwHZpSHDD80fJKbBKxD7a1UU=
Received: by 10.90.63.16 with SMTP id l16mr4300485aga.1178434979517;
	Sun, 06 May 2007 00:02:59 -0700 (PDT)
Received: by 10.90.100.11 with HTTP; Sun, 6 May 2007 00:02:59 -0700 (PDT)
Message-ID: <5f4e66f70705060002w6251381dp498af798bc2b4f9@mail.gmail.com>
Date: Sun, 6 May 2007 09:02:59 +0200
From: "=?ISO-8859-1?Q?Javier_Rodr=EDguez_S=E1nchez?=" <jyckcrl@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87k5vno1lt.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_36218_4287980.1178434979453"
References: <20070501191808.GA19766@aragorn>
	<5f4e66f70705030633w2dc3492dtdd34bb69da58fcbd@mail.gmail.com>
	<20070503141708.GA1668@aragorn>
	<5f4e66f70705030727u12b40f5al56260660d5afce95@mail.gmail.com>
	<5f4e66f70705041332s2d42eb9ava289910ed5ae339a@mail.gmail.com>
	<87k5vno1lt.fsf@xs4all.nl>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: GPT on PC/BIOS computers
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
X-List-Received-Date: Sun, 06 May 2007 07:10:06 -0000

------=_Part_36218_4287980.1178434979453
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hello, curently to make grub2 works, I need a MBR emulation with the same
partition as GPT scheme.
If grub2 doesn't found any partition in MBR table it doesn't. Then, It's
necessary to be in MBR the
partitions that match with GPT scheme?

Thx

PD:Sorry for my english

2007/5/5, Marco Gerards <mgerards@xs4all.nl>:
>
> "Javier Rodr=EDguez S=E1nchez" <jyckcrl@gmail.com> writes:
>
> > Hello, I have tried the patch and it works well, but I have one
> question.
> > It's necessary  to be a MBR partition scheme? because I  need a MBR
> > emulation from the GPT scheme to Grub2 loader works. If I only let the
> GPT
> > scheme with the EFI protective partition on MBR, grub doesn't find any
> > bootable device.
>
> What do you mean?  You do not need MBR emulation or so.  I assume you
> mean that there are a few partitions in the MBR that match the GPT
> partitions?  Or can you be more precise?
>
> --
> Marco
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_36218_4287980.1178434979453
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hello, curently to make grub2 works, I need a MBR emulation with the same p=
artition as GPT scheme.<br>If grub2 doesn&#39;t found any partition in MBR =
table it doesn&#39;t. Then, It&#39;s necessary to be in MBR the <br>partiti=
ons that match with GPT scheme?
<br><br>Thx<br> <br>PD:Sorry for my english<br><br><div><span class=3D"gmai=
l_quote">2007/5/5, Marco Gerards &lt;<a href=3D"mailto:mgerards@xs4all.nl">=
mgerards@xs4all.nl</a>&gt;:</span><blockquote class=3D"gmail_quote" style=
=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; p=
adding-left: 1ex;">
&quot;Javier Rodr=EDguez S=E1nchez&quot; &lt;<a href=3D"mailto:jyckcrl@gmai=
l.com">jyckcrl@gmail.com</a>&gt; writes:<br><br>&gt; Hello, I have tried th=
e patch and it works well, but I have one question.<br>&gt; It&#39;s necess=
ary&nbsp;&nbsp;to be a MBR partition scheme? because I&nbsp;&nbsp;need a MB=
R
<br>&gt; emulation from the GPT scheme to Grub2 loader works. If I only let=
 the GPT<br>&gt; scheme with the EFI protective partition on MBR, grub does=
n&#39;t find any<br>&gt; bootable device.<br><br>What do you mean?&nbsp;&nb=
sp;You do not need MBR emulation or so.&nbsp;&nbsp;I assume you
<br>mean that there are a few partitions in the MBR that match the GPT<br>p=
artitions?&nbsp;&nbsp;Or can you be more precise?<br><br>--<br>Marco<br><br=
><br><br><br>_______________________________________________<br>Grub-devel =
mailing list
<br><a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a href=
=3D"http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu.org/=
mailman/listinfo/grub-devel</a><br></blockquote></div><br>

------=_Part_36218_4287980.1178434979453--


