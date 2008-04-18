Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JmpN6-0006NU-I8
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2008 08:07:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JmpN4-0006NF-W3
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:07:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JmpN4-0006N3-CG
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:07:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JmpN4-0006N0-93
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:07:14 -0400
Received: from an-out-0708.google.com ([209.85.132.246])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <laurent.dufrechou@gmail.com>) id 1JmpN3-0004zf-TF
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:07:14 -0400
Received: by an-out-0708.google.com with SMTP id c25so119678ana.84
	for <grub-devel@gnu.org>; Fri, 18 Apr 2008 05:07:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:sender:to:subject:in-reply-to:mime-version:content-type:references:x-google-sender-auth;
	bh=/rSxPnYKwFDCEGzeBLldquT+uMfJ+opveZqhbHnfVW0=;
	b=RuF5BXKeOatGXI0T3nnhGZBBwzr+OYegTBO5OjifHQKs8r+N/IFrXjzONT8NmA4d48FdIi4BpAApHXgntj3kmiOIf7ds6wXuaEeaeAiNcbrJbTEY1q/x48EWFzIWejMU8BcNTkLZGw9sOiGfCsTavxn0HdR5j5a5NDfMSg8j7Mk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:sender:to:subject:in-reply-to:mime-version:content-type:references:x-google-sender-auth;
	b=p4aKUwm4CvqnL3ImIpmaVjydTDCRUh01kHUsWtwLZHPDH7aNHgRBZLzoTDdAFPWqtL4jIKBe2F8Qy+pL0Qz2ghflJX+/G6YptmmcJsnBabmemPlEqg9WEWb6J/kxylsvHGuq435WrKN4zJnAlaA99cqvG4iOyVlevp8n+gRQLsU=
Received: by 10.100.5.16 with SMTP id 16mr4982962ane.139.1208520432861;
	Fri, 18 Apr 2008 05:07:12 -0700 (PDT)
Received: by 10.100.172.5 with HTTP; Fri, 18 Apr 2008 05:07:12 -0700 (PDT)
Message-ID: <7ced318f0804180507u45c305dyf4b6bdedf28aab2e@mail.gmail.com>
Date: Fri, 18 Apr 2008 14:07:12 +0200
From: "=?ISO-8859-1?Q?Laurent_Dufr=E9chou?=" <ldufrechou@marport.com>
Sender: laurent.dufrechou@gmail.com
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080418112720.GC26239@thorin>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_6796_4194599.1208520432832"
References: <48086495.1c365e0a.2f2f.107f@mx.google.com>
	<20080418112720.GC26239@thorin>
X-Google-Sender-Auth: eeb8cce013bb58cd
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: TPM support with SATA drives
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
X-List-Received-Date: Fri, 18 Apr 2008 12:07:15 -0000

------=_Part_6796_4194599.1208520432832
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Yeah I see what you mean., and I agree a lot. I got a TPM chip in my
computer that I could use to encrypt my hard dsk but I will never use it as
I don't have access to all the thing.
In fact what i'm askig is for a special use case.
My use case is that I provide an embedded computer running linux operating
system, and I want to be sure that the all system that I can't remotly
manage isn't corrupted to its task.
In this case I'm in the case of the "Hostile party Bad Guy wanting to
measure you" ;).
I think TPM chip can only be used for that. Not for like they claim to give
to classical user a trusted computer.
I want to use it to trust MY computer used by another guy (that can be an
attacker). (industry market, not consumer one)
I think in this use case it is ehicaly correct as I try to measure and
ensure my system is not corrupted. (Must be the only case where TPM chip ar=
e
good at :) )

Laurent

2008/4/18, Robert Millan <rmh@aybabtu.com>:
>
> On Fri, Apr 18, 2008 at 11:06:19AM +0200, Laurent Dufr=E9chou wrote:
> >
>
> > Now, I've just discovered Grub2.
> >
> > I'm wondering if there is some patch to add support for TPM chip and
> > measurement of files on system, thus on sata drive.
>
>
> Just in case my last message was a bit too confusing, measurement is
> something
> that I think would be nice to have.  It just happens that we don't need a
> TPM
> at all to implement it (TPM is not about measuring but _being_ measured,
> and
> by an hostile party).
>
>
> --
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call=85 if you are unable to speak?
> (as seen on /.)
>
>

------=_Part_6796_4194599.1208520432832
Content-Type: text/html; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Yeah I see what you mean., and I agree a lot. I got a TPM chip in my comput=
er that I could use to encrypt my hard dsk but I will never use it as I don=
&#39;t have access to all the thing.<br>In fact what i&#39;m askig is for a=
 special use case.<br>
My use case is that I provide an embedded computer running linux operating =
system, and I want to be sure that the all system that I can&#39;t remotly =
manage isn&#39;t corrupted to its task.<br>In this case I&#39;m in the case=
 of the &quot;Hostile party Bad Guy wanting to measure you&quot; ;).<br>
I think TPM chip can only be used for that. Not for like they claim to give=
 to classical user a trusted computer.<br>I want to use it to trust MY comp=
uter used by another guy (that can be an attacker). (industry market, not c=
onsumer one)<br>
I think in this use case it is ehicaly correct as I try to measure and ensu=
re my system is not corrupted. (Must be the only case where TPM chip are go=
od at :) )<br><br>Laurent<br><br><div><span class=3D"gmail_quote">2008/4/18=
, Robert Millan &lt;<a href=3D"mailto:rmh@aybabtu.com">rmh@aybabtu.com</a>&=
gt;:</span><blockquote class=3D"gmail_quote" style=3D"border-left: 1px soli=
d rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
On Fri, Apr 18, 2008 at 11:06:19AM +0200, Laurent Dufr=E9chou wrote:<br> &g=
t;<br> <br>&gt; Now, I've just discovered Grub2.<br> &gt;<br> &gt; I'm wond=
ering if there is some patch to add support for TPM chip and<br> &gt; measu=
rement of files on system, thus on sata drive.<br>
 <br> <br>Just in case my last message was a bit too confusing, measurement=
 is something<br> that I think would be nice to have.&nbsp;&nbsp;It just ha=
ppens that we don&#39;t need a TPM<br> at all to implement it (TPM is not a=
bout measuring but _being_ measured, and<br>
 by an hostile party).<br> <br><br> --<br> Robert Millan<br> <br> &lt;GPLv2=
&gt; I know my rights; I want my phone call!<br> &lt;DRM&gt; What use is a =
phone call=85 if you are unable to speak?<br> (as seen on /.)<br> <br> </bl=
ockquote>
</div>

------=_Part_6796_4194599.1208520432832--


