Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGxfa-0003yx-U8
	for mharc-grub-devel@gnu.org; Wed, 17 Jun 2009 12:07:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGxfX-0003xl-56
	for grub-devel@gnu.org; Wed, 17 Jun 2009 12:07:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGxfQ-0003uH-6X
	for grub-devel@gnu.org; Wed, 17 Jun 2009 12:07:22 -0400
Received: from [199.232.76.173] (port=44836 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGxfP-0003uB-Uk
	for grub-devel@gnu.org; Wed, 17 Jun 2009 12:07:16 -0400
Received: from mail-bw0-f213.google.com ([209.85.218.213]:44885)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGxfO-0002st-JB
	for grub-devel@gnu.org; Wed, 17 Jun 2009 12:07:15 -0400
Received: by bwz9 with SMTP id 9so694593bwz.42
	for <grub-devel@gnu.org>; Wed, 17 Jun 2009 09:07:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=O4T4VOKv7qodXq6cWdEvrZRtDwgFO6yJs9PKlTGDe3s=;
	b=JSUoxNkIoi2jDmTLjoZMsEwUldedZdOahmo55AEJyY1dW6qYXtS3yjBrJhim+RA4dt
	y0syPxCCO2uaeZJ16tf0M4nGXDyhhzdHgCH4gCk3p2bwhrSpsDfPnIh5eGTM3ApOv5Tu
	p49Xu8cu8YtDqU4xxhu2JF4vvo9z/jTl0I6Fg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=tZesvTO1k3kr0uFqQZxwhJot0I2qqNF+/Pb7BNUGWkDNNz/hZrNN5enYnkNRHhEKEv
	lKiVRBW8FSz63lPog0hQdmFfyTmg2oqWc7Xne+TUlNF4bFkhhJHjNGESV15XVzT4E8xH
	LHnMHJJSsuJ//QB2tM98FopA90tShhfecUZ20=
MIME-Version: 1.0
Received: by 10.204.116.9 with SMTP id k9mr256242bkq.164.1245254831669; Wed, 
	17 Jun 2009 09:07:11 -0700 (PDT)
In-Reply-To: <4A390AB7.5070609@ed.ac.uk>
References: <4A2CF763.50105@ed.ac.uk>
	<d7ead6de0906080442l4ab463ebr1f38275892bda4d7@mail.gmail.com>
	<4A2D14A7.4040405@ed.ac.uk>
	<48f46e890906082047j51afd316gf2bd1566c45875f8@mail.gmail.com>
	<4A2E751F.5090905@ed.ac.uk>
	<d7ead6de0906090801l60bdce24sc113eb0d9af08c42@mail.gmail.com>
	<4A37A79C.4020106@ed.ac.uk>
	<d7ead6de0906160934r6172026t532b9f1cbcb4643a@mail.gmail.com>
	<4A390AB7.5070609@ed.ac.uk>
Date: Wed, 17 Jun 2009 18:07:11 +0200
Message-ID: <d7ead6de0906170907i3fe1dd4n5a08398d9694528e@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016368e2b1de581fc046c8d7b0b
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: echo and hello bug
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
X-List-Received-Date: Wed, 17 Jun 2009 16:07:23 -0000

--0016368e2b1de581fc046c8d7b0b
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Wed, Jun 17, 2009 at 5:24 PM, James Jarvis <James.Jarvis@ed.ac.uk> wrote:

> Vladimir 'phcoder' Serbinenko wrote:
>
>>
>>
>> On Tue, Jun 16, 2009 at 4:09 PM, James Jarvis <James.Jarvis@ed.ac.uk<mailto:
>> James.Jarvis@ed.ac.uk>> wrote:
>>
>>    Vladimir 'phcoder' Serbinenko wrote:
>>
>>            tried this module list in grub-mkimage on 2282 but it hung!
>>
>>        I think you have a problem with you building system. If you
>>        want ping
>>        me (phcoder) on IRC and I'll compile for you
>>
>>    Shamed me into looking deeper! I discover that by listing hello
>>    and echo first in the grub-mkimage command they both work as
>>    expected. Not sure why this occurs - is there a file detailing
>>    module dependencies one can look at?
>>
>> You have probably hit a memory access bug in a secondary module. Post the
>> list of modules you integrate and try removing some of these modules
>>
> It appears that if the "echo" and "hello" modules are in the efi image
> before the "kernel" module they work but if after they don't.
>
> Moving "kernel" to the end means that "echo" "hello" and "ls" work
> correctly. I need kernel so I just need to remember to put it as the last
> module. Presumably I am not the first to come across this problem but it was
> not one that came up easily in searches. I'll add to the bug report.
>
Never specify kernel.mod explicitely. It's added automatically

>
>
> James
>
>
> --
> The University of Edinburgh is a charitable body, registered in
> Scotland, with registration number SC005336.
>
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

--0016368e2b1de581fc046c8d7b0b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Wed, Jun 17, 2009 at 5:24 PM, James J=
arvis <span dir=3D"ltr">&lt;<a href=3D"mailto:James.Jarvis@ed.ac.uk">James.=
Jarvis@ed.ac.uk</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" =
style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8=
ex; padding-left: 1ex;">
Vladimir &#39;phcoder&#39; Serbinenko wrote:<div class=3D"im"><br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
<br>
On Tue, Jun 16, 2009 at 4:09 PM, James Jarvis &lt;<a href=3D"mailto:James.J=
arvis@ed.ac.uk" target=3D"_blank">James.Jarvis@ed.ac.uk</a> &lt;mailto:<a h=
ref=3D"mailto:James.Jarvis@ed.ac.uk" target=3D"_blank">James.Jarvis@ed.ac.u=
k</a>&gt;&gt; wrote:<br>

<br>
 =A0 =A0Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
<br>
 =A0 =A0 =A0 =A0 =A0 =A0tried this module list in grub-mkimage on 2282 but =
it hung!<br>
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 <br>
 =A0 =A0 =A0 =A0I think you have a problem with you building system. If you=
<br>
 =A0 =A0 =A0 =A0want ping<br>
 =A0 =A0 =A0 =A0me (phcoder) on IRC and I&#39;ll compile for you<br>
 =A0 =A0 =A0 =A0 <br>
 =A0 =A0Shamed me into looking deeper! I discover that by listing hello<br>
 =A0 =A0and echo first in the grub-mkimage command they both work as<br>
 =A0 =A0expected. Not sure why this occurs - is there a file detailing<br>
 =A0 =A0module dependencies one can look at?<br>
<br>
You have probably hit a memory access bug in a secondary module. Post the l=
ist of modules you integrate and try removing some of these modules<br>
</blockquote></div>
It appears that if the &quot;echo&quot; and &quot;hello&quot; modules are i=
n the efi image before the &quot;kernel&quot; module they work but if after=
 they don&#39;t.<br>
<br>
Moving &quot;kernel&quot; to the end means that &quot;echo&quot; &quot;hell=
o&quot; and &quot;ls&quot; work correctly. I need kernel so I just need to =
remember to put it as the last module. Presumably I am not the first to com=
e across this problem but it was not one that came up easily in searches. I=
&#39;ll add to the bug report.<div>
<div></div><div class=3D"h5"></div></div></blockquote><div>Never specify ke=
rnel.mod explicitely. It&#39;s added automatically <br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); mar=
gin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div><div class=3D"h5"><br>
<br>
James<br>
<br>
<br>
-- <br>
The University of Edinburgh is a charitable body, registered in<br>
Scotland, with registration number SC005336.<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br>

--0016368e2b1de581fc046c8d7b0b--


