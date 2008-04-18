Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JmpOw-0007qi-9S
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2008 08:09:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JmpOt-0007qN-SX
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:09:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JmpOs-0007q8-9Z
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:09:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JmpOs-0007q5-7G
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:09:06 -0400
Received: from an-out-0708.google.com ([209.85.132.244])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <laurent.dufrechou@gmail.com>) id 1JmpOr-0005UD-Rj
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:09:06 -0400
Received: by an-out-0708.google.com with SMTP id c25so119804ana.84
	for <grub-devel@gnu.org>; Fri, 18 Apr 2008 05:09:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	bh=Xq387wYPycHu2snmuecdZHShTEpDcid4jOcVChQ+NSg=;
	b=Ctz7EVbxgKXsaMYmKFELAcdjfrYMydnAi4cIGEcdPUoKldk/lFKOB+4xq6wq2KOEcUhIkuvb4xllHQNNsdMv0zmQH/2TjPGrxAS8YhRhScTR3E3yo9h/jfbz+iVICHEUK7SVosih3SRDdK1jiS0rMda0rERmTzjMnMkf9F4uMDA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=AaHkliPNOJehzZlV8vUmMFiThkXVF6rQ3pDMg0bKgnM912QriFP+hdhkZf19xh+QA98ekB95nlMj/p4lKghnuKhTFANn3s6T3x/fE7RnV3BVEP0TA4ZBPNBVTcY6b0uw3oGA6nmRTnJJnSnsscNgKF6f/wYOAeo3y9nZTMN9VTQ=
Received: by 10.100.42.4 with SMTP id p4mr5010156anp.118.1208520539746;
	Fri, 18 Apr 2008 05:08:59 -0700 (PDT)
Received: by 10.100.172.5 with HTTP; Fri, 18 Apr 2008 05:08:59 -0700 (PDT)
Message-ID: <7ced318f0804180508j32d338ecm41763468225fe06b@mail.gmail.com>
Date: Fri, 18 Apr 2008 14:08:59 +0200
From: "Laurent Dufrechou" <laurent.dufrechou@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080418112720.GC26239@thorin>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_6819_13622779.1208520539736"
References: <48086495.1c365e0a.2f2f.107f@mx.google.com>
	<20080418112720.GC26239@thorin>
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
X-List-Received-Date: Fri, 18 Apr 2008 12:09:08 -0000

------=_Part_6819_13622779.1208520539736
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hope the mail will reach you this time...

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
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Laurent Dufrechou
Hardware Engineering

Marport
16 Blv Abb=E9 Louis LE CAM
56100 Lorient

T=E9l  : +33(0)635028304
Fax : +33(0)297884812

------=_Part_6819_13622779.1208520539736
Content-Type: text/html; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hope the mail will reach you this time...<br><br>Yeah I see what you mean.,=
 and I agree a lot. I got a TPM chip in my
computer that I could use to encrypt my hard dsk but I will never use
it as I don&#39;t have access to all the thing.<br>In fact what i&#39;m ask=
ig is for a special use case.<br>
My use case is that I provide an embedded computer running linux
operating system, and I want to be sure that the all system that I
can&#39;t remotly manage isn&#39;t corrupted to its task.<br>In this case I=
&#39;m in the case of the &quot;Hostile party Bad Guy wanting to measure yo=
u&quot; ;).<br>
I think TPM chip can only be used for that. Not for like they claim to give=
 to classical user a trusted computer.<br>I want to use it to trust MY comp=
uter used by another guy (that can be an attacker). (industry market, not c=
onsumer one)<br>

I think in this use case it is ehicaly correct as I try to measure and
ensure my system is not corrupted. (Must be the only case where TPM
chip are good at :) )<br><br>Laurent<br><br><div><span class=3D"gmail_quote=
">2008/4/18, Robert Millan &lt;<a href=3D"mailto:rmh@aybabtu.com">rmh@aybab=
tu.com</a>&gt;:</span><blockquote class=3D"gmail_quote" style=3D"border-lef=
t: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1=
ex;">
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
phone call=85 if you are unable to speak?<br> (as seen on /.)<br> <br> <br>
 <br>_______________________________________________<br> Grub-devel mailing=
 list<br> <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br> =
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.g=
nu.org/mailman/listinfo/grub-devel</a><br>
 </blockquote></div><br><br clear=3D"all"><br>-- <br>Laurent Dufrechou<br>H=
ardware Engineering<br><br>Marport<br>16 Blv Abb=E9 Louis LE CAM<br>56100 L=
orient<br><br>T=E9l&nbsp;&nbsp;: +33(0)635028304<br>Fax : +33(0)297884812

------=_Part_6819_13622779.1208520539736--


