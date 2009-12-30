Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NQ84y-0007yd-EQ
	for mharc-grub-devel@gnu.org; Wed, 30 Dec 2009 18:35:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NQ84w-0007yQ-TO
	for grub-devel@gnu.org; Wed, 30 Dec 2009 18:35:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NQ84r-0007xv-EI
	for grub-devel@gnu.org; Wed, 30 Dec 2009 18:35:45 -0500
Received: from [199.232.76.173] (port=35133 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NQ84r-0007xs-8Z
	for grub-devel@gnu.org; Wed, 30 Dec 2009 18:35:41 -0500
Received: from mail-yx0-f191.google.com ([209.85.210.191]:46133)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bbenson@gmail.com>) id 1NQ84q-0002Ws-Sm
	for grub-devel@gnu.org; Wed, 30 Dec 2009 18:35:41 -0500
Received: by yxe29 with SMTP id 29so35107267yxe.14
	for <grub-devel@gnu.org>; Wed, 30 Dec 2009 15:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=lnyymTqw3nPCeJm0qo1RrtWYbECrZtI9Kgm8BZKU9BA=;
	b=ULlpO4RxAnqDJGpG7MS0WVFOnPJP/JdTP8QC3APrmDhw1extaN12fw70rJh+hg3ooC
	HPfWDm0TDbpJjKRWJ4ngXItCck8YBmIwbuTX8173qdBgs+uiz5c2GI8C3VqV3qY7+K5r
	gS1nl/4+wf14E6EvcXR2K7sqC7NFly09v6eWE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=tTrHNUvAVfQPQtU2EWaOWXUxX36HI2KWh344bOg9aYadDXm7JNjWQm3kPdV7C5RY3I
	hihI49W7atu/gMERUF1tbkpAXsGmQh1xYXDiO4qfS5KLwyneyuk3I4vXfEpMDryIlOl9
	exMxcmAaDuIxy6amGR0AuGlG/sHQftNVrizwc=
MIME-Version: 1.0
Received: by 10.100.246.25 with SMTP id t25mr15128226anh.4.1262216139977; Wed, 
	30 Dec 2009 15:35:39 -0800 (PST)
In-Reply-To: <4B3B9BD4.3090800@gmail.com>
References: <4B157A71.5060402@gmail.com> <4B1582CD.2020906@gmail.com>
	<4B159518.8060709@gmail.com> <4B15A877.1080604@gmail.com>
	<4B171489.4050009@gmail.com> <4B17A304.5000204@gmail.com>
	<ea1996ba0912282027t6e7aef96q8d4d00ebd58b9417@mail.gmail.com>
	<4B398DD5.3070804@gmail.com>
	<ea1996ba0912282127l17bc365di41958c22750d250@mail.gmail.com>
	<4B3B9BD4.3090800@gmail.com>
Date: Wed, 30 Dec 2009 18:35:39 -0500
Message-ID: <ea1996ba0912301535o358544bbq81f8982fe6a2a6f8@mail.gmail.com>
From: "Bruce O. Benson" <bbenson@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0016e68deb35a73593047bfa98cc
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.info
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
X-List-Received-Date: Wed, 30 Dec 2009 23:35:47 -0000

--0016e68deb35a73593047bfa98cc
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

2009/12/30 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>

>
> Bruce O. Benson wrote:
> >
> > ...Would that be useful for someone to check in to trunk/docs?  I
> > don't wanna get deep into a piece of work like that if it's not wanted.
> >
> Be careful when merging with documents from wiki. Don't use content
> written by someone else. Histors of http://grub.enbug.org/Manual lists
> only 100 last revisions. It contains only you, Felix, chernomor
> <http://grub.enbug.org/chernomor>, Karl Kashofer and Chris Kandle.
> Assuming you sign copyright assignment then:
> -chernomor's contribution is just wrong
> -Karl's contribution is a link to another document
> So these 2 should be just removed
> Chris' edit is correct but copyright-insignificant so it should be kept
> and needs no assignment
> Unfortunately I was unable to check revision prior to r48
>

It would be unfortunate to lose the names.

OK I'm going to:
- insert statements of assignment for myself in the history log.
- insert a contributors section at the end.
- name the authors collectively as "GRUB Documentation Contributors"
- Insert an invariant version of the FDL, according to the FDL howto.
- insert a statement indicating contributions presume assignment of
copyright to FSF.  This is specifically due to to GRUB being an FSF
project.  Anybody else can change that.
- insert a statement encouraging contribution and addition of author names
to the contributions section so names are not lost.
- insert other relevant FSF doc recommendations
- supporting texinfo in wiki comment

If the brz repo guys want to use another manual, then perhaps the wiki page
could be moved to "QuickStart" or something fitting.

My Best,
Bruce

--0016e68deb35a73593047bfa98cc
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">2009/12/30 Vladimir &#39;=CF=86-coder/ph=
coder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail=
.com">phcoder@gmail.com</a>&gt;</span><br><blockquote class=3D"gmail_quote"=
 style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.=
8ex; padding-left: 1ex;">
<br><div class=3D"im">Bruce O. Benson wrote:<br>
&gt;<br>
&gt; ...Would that be useful for someone to check in to trunk/docs? =C2=A0I=
<br>
&gt; don&#39;t wanna get deep into a piece of work like that if it&#39;s no=
t wanted.<br>
&gt;<br>
</div>Be careful when merging with documents from wiki. Don&#39;t use conte=
nt<br>
written by someone else. Histors of <a href=3D"http://grub.enbug.org/Manual=
" target=3D"_blank">http://grub.enbug.org/Manual</a> lists<br>
only 100 last revisions. It contains only you, Felix, chernomor<br>
&lt;<a href=3D"http://grub.enbug.org/chernomor" target=3D"_blank">http://gr=
ub.enbug.org/chernomor</a>&gt;, Karl Kashofer and Chris Kandle.<br>
Assuming you sign copyright assignment then:<br>
-chernomor&#39;s contribution is just wrong<br>
-Karl&#39;s contribution is a link to another document<br>
So these 2 should be just removed<br>
Chris&#39; edit is correct but copyright-insignificant so it should be kept=
<br>
and needs no assignment<br>
Unfortunately I was unable to check revision prior to r48<br></blockquote><=
div><br>It would be unfortunate to lose the names.<br><br>OK I&#39;m going =
to:<br>- insert statements of assignment for myself in the history log.<br>
- insert a contributors section at the end.<br>- name the authors collectiv=
ely as &quot;GRUB Documentation Contributors&quot;<br>- Insert an invariant=
 version of the FDL, according to the FDL howto. <br>- insert a statement i=
ndicating contributions presume assignment of copyright to FSF.=C2=A0 This =
is specifically due to to GRUB being an FSF project.=C2=A0 Anybody else can=
 change that.<br>
- insert a statement encouraging contribution and addition of author names =
to the contributions section so names are not lost.=C2=A0 <br>- insert othe=
r relevant FSF doc recommendations<br>- supporting texinfo in wiki comment<=
br>
<br>If the brz repo guys want to use another manual, then perhaps the wiki =
page could be moved to &quot;QuickStart&quot; or something fitting.<br><br>=
My Best,<br>Bruce<br></div></div>

--0016e68deb35a73593047bfa98cc--


