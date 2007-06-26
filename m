Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I32RJ-00067c-6R
	for mharc-grub-devel@gnu.org; Tue, 26 Jun 2007 00:14:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I32RH-00066u-Ip
	for grub-devel@gnu.org; Tue, 26 Jun 2007 00:14:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I32RG-00066N-E5
	for grub-devel@gnu.org; Tue, 26 Jun 2007 00:14:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I32RG-00066K-A7
	for grub-devel@gnu.org; Tue, 26 Jun 2007 00:14:02 -0400
Received: from ug-out-1314.google.com ([66.249.92.174])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ashok.grubdev@gmail.com>) id 1I32RE-0006kG-Tn
	for grub-devel@gnu.org; Tue, 26 Jun 2007 00:14:02 -0400
Received: by ug-out-1314.google.com with SMTP id 34so4634ugf
	for <grub-devel@gnu.org>; Mon, 25 Jun 2007 21:13:59 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=h3Euy3VYuQ9e3DUx5Ua4teWDAK+4MNeye6Qsqwioagk4E6Og/MnyI3K9WV1gFS3DZYM+WmBB/dpGJSfy8OcZ0uH5Xc9MZfkQv0SS/LB78MO6Nsxbta2Un5LhaMXeamOiBaqVQH2XPPLnlhVbPB85B1JO9snC5d9y5qxWNACl6aM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=YloL2A9/PAxeoglBRzW1v/ykUPhwYlaimmclPrgqdyoAHtKfHBH89BProUtcP7dTWqOvPoRUM7fjBnkwJGMetF/MyxJ4eg6ZPBURQR/aaBenlPlPwl8fCCd4qHg9PgoT/+zZrn5JqzOX3x9iGU8Jox6wrPNOx2+DcrmzptS1ou8=
Received: by 10.66.250.13 with SMTP id x13mr61051ugh.1182831239428;
	Mon, 25 Jun 2007 21:13:59 -0700 (PDT)
Received: by 10.67.103.18 with HTTP; Mon, 25 Jun 2007 21:13:59 -0700 (PDT)
Message-ID: <5efccdf20706252113j6e1f8794t34c82dfb71c14542@mail.gmail.com>
Date: Tue, 26 Jun 2007 00:13:59 -0400
From: "Ashok kumar" <ashok.grubdev@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87abuqomkl.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_1158_8743008.1182831239310"
References: <46752D5B.1000001@nic.fi> <87abuqomkl.fsf@xs4all.nl>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: status update for grub 2 developments?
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
X-List-Received-Date: Tue, 26 Jun 2007 04:14:04 -0000

------=_Part_1158_8743008.1182831239310
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On 6/23/07, Marco Gerards <mgerards@xs4all.nl> wrote:
>
> Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:
>
> Hi Vesa,
>
> > I think it would be wise to keep some kind of status updates from time
> > to time so we can keep track on what people are doing (related to grub
> > 2). If we continue with current situation we are long in 2010's before
> > we have next release.
>
> Agreed, we should head to he next release now.
>
> > I think it would also be important to coordinate more different
> > activities within grub 2. In example graphical menu has been issue for
> > several years now :). Therefore I would propose that we would setup a
> > group of people that would concentrate on specific issues related to
> > implmentation (like a work group or something). I do not see it as a
> > requirement that this group of people would implement the feature
> > (though that would be good), but most importantly to draft out how
> > features should work. When there is a spec written how feature should
> > work then it would be much easier to implement that feature and then it
> > would match ideology of other relevant developers (eg. to get patch
> > accepted).
>
> Right, it's a big problem that people send in patches that do not
> match what we had in mind.  Writing down things can prevent such
> problems.  We can use the wiki for that.  But in the longer term we
> need something with more structure.
>
> > I would see that at least following working groups should be formed. Of
> > course we could tackle design issue at a time and then move to other
> issues.
> >
> > - Graphical menu (needs API spec, configuration file specs, guidelines
> > for implementation, information how to integrate with scripting)
> >
> > - Network support (needs API spec, driver architecture, protocol stacks=
,
> > file system support)
>
> Actually, I thought a lot about networking.  I even have some code.
>
> As you know I will be working on ffmpeg during the summer.  I will try
> to free some evenings and weekends for GRUB 2 work.  In that time I
> will try to finish scripting support and networking.
>
> > Perhaps some others too... (please add)
>
> People worked on all kinds of ports.  Some patches have not been
> committed and suffer from bit rot.  The main problems were that the
> maintainers didn't have much time lately and the patches were big huge
> chunks of code.
>
> Something I think is important for GRUB 2 is regression testing.  So
> we can make sure things like scripting works, filesystems work
> correctly, etc.
>
> Another thing is the PPC port.  We need a macos loader.  It is high
> priority if we want to replace yaboot.
>
> > Anyway. First of all I would like to hear if you are developing
> > something above or something else, reply this e-mail and tell us about
> > it, there is no reason that work should be duplicated. Especially if yo=
u
> > are already developing a feature your words would be good to be heard.
> > If you are just reporting back list of stuff you are working on, please
> > keep list as simple and clean as we want only big picture :). You could
> > also describe how are you progressing with the feature.
>
> Well, if people want to work on scripting or networking they should
> talk to me.  I have lots of code on my hd that is incomplete or just
> not cleaned up.  It would be a waste of time if it were rewritten.
> And please poke me a lot to get me to work... ;)



I am interested on Networking. Please tell me your suggestion.


Ashok






> Ideas are welcome where to store this information are also welcome :).
> > We would need to track requirements for features on component level.
> > More automated the better.
>
> Something like savannah.  Okuji doesn't like savannah that much,
> IIRC.  And I don't either.  But I agree that too much goes wrong to
> keep on working this way.
>
> --
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_1158_8743008.1182831239310
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<br><br><div><span class=3D"gmail_quote">On 6/23/07, <b class=3D"gmail_send=
ername">Marco Gerards</b> &lt;<a href=3D"mailto:mgerards@xs4all.nl">mgerard=
s@xs4all.nl</a>&gt; wrote:</span><blockquote class=3D"gmail_quote" style=3D=
"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padd=
ing-left: 1ex;">
Vesa J=E4=E4skel=E4inen &lt;<a href=3D"mailto:chaac@nic.fi">chaac@nic.fi</a=
>&gt; writes:<br><br>Hi Vesa,<br><br>&gt; I think it would be wise to keep =
some kind of status updates from time<br>&gt; to time so we can keep track =
on what people are doing (related to grub
<br>&gt; 2). If we continue with current situation we are long in 2010&#39;=
s before<br>&gt; we have next release.<br><br>Agreed, we should head to he =
next release now.<br><br>&gt; I think it would also be important to coordin=
ate more different
<br>&gt; activities within grub 2. In example graphical menu has been issue=
 for<br>&gt; several years now :). Therefore I would propose that we would =
setup a<br>&gt; group of people that would concentrate on specific issues r=
elated to
<br>&gt; implmentation (like a work group or something). I do not see it as=
 a<br>&gt; requirement that this group of people would implement the featur=
e<br>&gt; (though that would be good), but most importantly to draft out ho=
w
<br>&gt; features should work. When there is a spec written how feature sho=
uld<br>&gt; work then it would be much easier to implement that feature and=
 then it<br>&gt; would match ideology of other relevant developers (eg. to =
get patch
<br>&gt; accepted).<br><br>Right, it&#39;s a big problem that people send i=
n patches that do not<br>match what we had in mind.&nbsp;&nbsp;Writing down=
 things can prevent such<br>problems.&nbsp;&nbsp;We can use the wiki for th=
at.&nbsp;&nbsp;But in the longer term we
<br>need something with more structure.<br><br>&gt; I would see that at lea=
st following working groups should be formed. Of<br>&gt; course we could ta=
ckle design issue at a time and then move to other issues.<br>&gt;<br>&gt; =
- Graphical menu (needs API spec, configuration file specs, guidelines
<br>&gt; for implementation, information how to integrate with scripting)<b=
r>&gt;<br>&gt; - Network support (needs API spec, driver architecture, prot=
ocol stacks,<br>&gt; file system support)<br><br>Actually, I thought a lot =
about networking.&nbsp;&nbsp;I even have some code.
<br><br>As you know I will be working on ffmpeg during the summer.&nbsp;&nb=
sp;I will try<br>to free some evenings and weekends for GRUB 2 work.&nbsp;&=
nbsp;In that time I<br>will try to finish scripting support and networking.=
<br><br>&gt; Perhaps some others too... (please add)
<br><br>People worked on all kinds of ports.&nbsp;&nbsp;Some patches have n=
ot been<br>committed and suffer from bit rot.&nbsp;&nbsp;The main problems =
were that the<br>maintainers didn&#39;t have much time lately and the patch=
es were big huge
<br>chunks of code.<br><br>Something I think is important for GRUB 2 is reg=
ression testing.&nbsp;&nbsp;So<br>we can make sure things like scripting wo=
rks, filesystems work<br>correctly, etc.<br><br>Another thing is the PPC po=
rt.&nbsp;&nbsp;We need a macos loader.&nbsp;&nbsp;It is high
<br>priority if we want to replace yaboot.<br><br>&gt; Anyway. First of all=
 I would like to hear if you are developing<br>&gt; something above or some=
thing else, reply this e-mail and tell us about<br>&gt; it, there is no rea=
son that work should be duplicated. Especially if you
<br>&gt; are already developing a feature your words would be good to be he=
ard.<br>&gt; If you are just reporting back list of stuff you are working o=
n, please<br>&gt; keep list as simple and clean as we want only big picture=
 :). You could
<br>&gt; also describe how are you progressing with the feature.<br><br>Wel=
l, if people want to work on scripting or networking they should<br>talk to=
 me.&nbsp;&nbsp;I have lots of code on my hd that is incomplete or just<br>=
not cleaned up.&nbsp;&nbsp;It would be a waste of time if it were rewritten=
.
<br>And please poke me a lot to get me to work... ;)</blockquote><div><br><=
br>I am interested on Networking. Please tell me your suggestion.<br><br><b=
r>Ashok<br><br><br><br><br>&nbsp;</div><br><blockquote class=3D"gmail_quote=
" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0=
.8ex; padding-left: 1ex;">
&gt; Ideas are welcome where to store this information are also welcome :).=
<br>&gt; We would need to track requirements for features on component leve=
l.<br>&gt; More automated the better.<br><br>Something like savannah.&nbsp;=
&nbsp;Okuji doesn&#39;t like savannah that much,
<br>IIRC.&nbsp;&nbsp;And I don&#39;t either.&nbsp;&nbsp;But I agree that to=
o much goes wrong to<br>keep on working this way.<br><br>--<br>Marco<br><br=
><br><br>_______________________________________________<br>Grub-devel mail=
ing list<br><a href=3D"mailto:Grub-devel@gnu.org">
Grub-devel@gnu.org</a><br><a href=3D"http://lists.gnu.org/mailman/listinfo/=
grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br></block=
quote></div><br>

------=_Part_1158_8743008.1182831239310--


