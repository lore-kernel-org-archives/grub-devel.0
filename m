Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JmpNy-0007Pz-N0
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2008 08:08:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JmpNx-0007Nu-5y
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:08:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JmpNv-0007MN-MP
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:08:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JmpNv-0007MF-If
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:08:07 -0400
Received: from hs-out-0708.google.com ([64.233.178.241])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <laurent.dufrechou@gmail.com>) id 1JmpNv-0005BC-7p
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:08:07 -0400
Received: by hs-out-0708.google.com with SMTP id 55so341589hsc.10
	for <grub-devel@gnu.org>; Fri, 18 Apr 2008 05:08:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	bh=FV2YvbLcMMjNfdH1GMdLbbvcrBNAslMz1aaAskit39I=;
	b=Ee+kMIiyDTrDv4aXdhJii4Lh1swtEwAkf4mQFd1TdY/hqRNDwrQjOmJ18Y+M0xEFe3HQgpzpzw2hqJ3svnHxzvDuCIsXwoxVETlWvqNEWuSYaz7gLEcGN/UU//5WiqJp4gZvhIDjwuNhq1+iQWCEvww1vxxw3WQtDF1vyftIBgU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=KTERosi+bbpNmD58bvFNn6AOhQjk21qTviZHhVXNT+5NuxLHmEhYkf6OqthO3uqDuOjJ6WXn1+NR1cTq6qQLoIrSVE3GSJqs20Lhuu1fVz/BVs0HUGcEyYxqW8kzKF223aR+B0pGopTteYkK5sE+MnCfK/+f3p6IEP8RKas5D8Q=
Received: by 10.100.108.20 with SMTP id g20mr5018647anc.106.1208520486326;
	Fri, 18 Apr 2008 05:08:06 -0700 (PDT)
Received: by 10.100.172.5 with HTTP; Fri, 18 Apr 2008 05:08:06 -0700 (PDT)
Message-ID: <7ced318f0804180508g3c09576au88ffbdb8583d3ea1@mail.gmail.com>
Date: Fri, 18 Apr 2008 14:08:06 +0200
From: "Laurent Dufrechou" <laurent.dufrechou@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080418112720.GC26239@thorin>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_6806_6020018.1208520486317"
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
X-List-Received-Date: Fri, 18 Apr 2008 12:08:09 -0000

------=_Part_6806_6020018.1208520486317
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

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

------=_Part_6806_6020018.1208520486317
Content-Type: text/html; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<br><br><div><span class=3D"gmail_quote">2008/4/18, Robert Millan &lt;<a hr=
ef=3D"mailto:rmh@aybabtu.com">rmh@aybabtu.com</a>&gt;:</span><blockquote cl=
ass=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); mar=
gin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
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
 </blockquote></div><br><br clear=3D"all"><br>

------=_Part_6806_6020018.1208520486317--


