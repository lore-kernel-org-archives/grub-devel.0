Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L74CD-0006uN-4D
	for mharc-grub-devel@gnu.org; Mon, 01 Dec 2008 03:31:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L74CA-0006rt-Vo
	for grub-devel@gnu.org; Mon, 01 Dec 2008 03:31:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L74C9-0006qk-Nk
	for grub-devel@gnu.org; Mon, 01 Dec 2008 03:31:54 -0500
Received: from [199.232.76.173] (port=37679 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L74C7-0006qQ-3I
	for grub-devel@gnu.org; Mon, 01 Dec 2008 03:31:51 -0500
Received: from rv-out-0708.google.com ([209.85.198.242]:14185)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <notfed@gmail.com>) id 1L74C6-0003Ry-5o
	for grub-devel@gnu.org; Mon, 01 Dec 2008 03:31:50 -0500
Received: by rv-out-0708.google.com with SMTP id k29so4585720rvb.6
	for <grub-devel@gnu.org>; Mon, 01 Dec 2008 00:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=NLqiiuWWHXxJzDsySsB3JjSre2miYenHVfbMysUKYj0=;
	b=JNEM0U7X2QCbUD8/FW6tN3FemMAn1yYfXuBYVK+YXoQGqL1iY6RKjS3bmsn14ywIAk
	8ol66di9c9GfnyhFABO36ptkT0Xy3EMhFF8TY5Sk6HfaiQec9Jp3Y8ZbdCkfV+FUS+TS
	ieXc7K+fVs921nbbzhOUA7bqflYC0FpQ27A/U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=RjtHud1suD43NHYCmVRiDu3+ybBuN7JO5jirdJddafU79LqW7y6glQ5pv6qAXEt3hd
	ERWtAxlpuqDoAOkkvFr0hdgZiND6bNmpUkVUezD7Zjcldl2b5vcge4JdEklOpDOjBsVt
	UFmi2QYTHGlS1ucIDdolU7WFmjVhrZSD/KTyU=
Received: by 10.141.162.9 with SMTP id p9mr5101190rvo.202.1228120306364;
	Mon, 01 Dec 2008 00:31:46 -0800 (PST)
Received: by 10.141.176.7 with HTTP; Mon, 1 Dec 2008 00:31:46 -0800 (PST)
Message-ID: <2f271b430812010031y7763f67dh8fecfd1ecb7f1bf3@mail.gmail.com>
Date: Mon, 1 Dec 2008 03:31:46 -0500
From: "Jay Sullivan" <notfed@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <49326B0D.7060501@nic.fi>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_72398_7196051.1228120306364"
References: <2f271b430811291748r4298417ct5d430551ad41dcd0@mail.gmail.com>
	<49326B0D.7060501@nic.fi>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: I'm a newb, looking for guidance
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
X-List-Received-Date: Mon, 01 Dec 2008 08:31:55 -0000

------=_Part_72398_7196051.1228120306364
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Thank you for responding in such detail, it helps a lot.
Right now I'm not sure what I'm interested in -- I'm interested in
everything.
I'm going to try to install the current svn of grub2 to an test computer
that I have, and see what works and what doesn't.


On Sun, Nov 30, 2008 at 5:29 AM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wro=
te:

> Hi Jay,
>
> Welcome on the board!
>
> Jay Sullivan wrote:
> > Hi, I'm very interested in helping out with the grub project, but I don=
't
> > know where to begin!  I've been interested in the project for a long
> time,
> > but I try to respect people's time and I don't like to ask stupid
> questions
> > until I've searched hard for the answers by myself.  I've tried very ha=
rd
> to
> > find good documentation for GRUB, but, erm......all of the decent
> tutorials
> > out there are incomplete at best, and many of them make too many
> assumptions
> > to be very helpful.  I've read many tutorials but it seems like each on=
e
> > conflicts with the others.
>
> I assume you are wanting to help with GRUB 2.
>
> Well we have wiki.
>
> http://grub.enbug.org/
> http://grub.enbug.org/ContributingChangesToGrub
>
> This is supposed to be central point for developer oriented information.
> There are parts that are outdated. So if you see something weird or
> would like to know something better, please ask so we can improve the wik=
i.
>
> > First of all, I'm having trouble even understanding the grub
> architecture,
> > and most of that is because I am constantly seeing conflicting
> information
> > all over the internet due to the common fact that many people are
> ambiguous
> > with which branch of grub they are referring to. Also, there seems to b=
e
> a
> > plague of broken and outdated links.
>
> For GRUB 2 there exists only one official development branch (there are
> others but basically we want to keep it as one branch). Idea for GRUB 2
> is to promote other people to contribute patches to upstream.
>
> > In general, though, I've found that grub is extremely underdocumented;
> but
> > of the reading material which I have found to be at all helpful, there =
is
> a
> > MAJOR tendency to overcomplicate things.  I have a background in C and
> x86
> > assembly programming, and have had my fair share of device driving
> > programming.  I enjoy helping others track down bugs in their code, and=
 I
> > love writing idiot-proof tutorials (being the idiot that I am).
> >
> > I'm not afraid to sit down and read thousands of lines of code if that'=
s
> > what it takes to be up to date with the project. I just want to make su=
re
> > I'm not headed in the wrong direction or anything.
>
> Ask what you want to know :)
>
> > I remember reading a LONG time ago that the ETA for GRUB-2.0 was
> "November
> > 2008," and so I expected to start seeing a lot more tutorials devoted t=
o
> > helping people prepare for it, but this hasn't happened as quickly as I=
'd
> > hoped.  So I figured I would try to delve into the project and see what=
's
> > REALLY going on.
>
> I would assume 2006 but hey :). So basically there are things to be
> done. There are different roles of developers. Some of them are
> developing specific features, and some of them are trying to catch up
> with features of GRUB legacy, and some just trying to follow the
> "roadmap" for GRUB 2. Which is kinda zapped at this time.
>
> Keypoint here is, what are your interests? What do you want to work on.
>
> Some pointers that we see missing:
>
> https://savannah.gnu.org/task/?group=3Dgrub
> http://grub.enbug.org/TodoList
>
> Oh.. before you start coding. Better start discussion on this list
> because there might be others working on the same thing, or there might
> be some ideas from long term developers how it should be made.
>
> > I've only been using linux for a little over a year, and before that wa=
s
> a
> > windows programmer (yes, I'm ashamed of my past), so I know I won't be
> much
> > help as far as programming anything useful anytime soon.  I can, howeve=
r,
> > offer to seek and hunt down typos or inconsistencies in the code
> comments,
> > that is unless the grub team is against that idea.  I think proper
> > documentation is the key to any project's long term survival, and I tak=
e
> > comments seriously and expect them to be unambiguous and at the same ti=
me
> > not superfluous.
>
> Don't be shamed by your past. It is good to have variable development
> background.
>
> Documentation for GRUB 2 is missing so I have nothing against updating
> that one.
>
> However just walking the source code and trying to understand everything
>  might be boring task. So I would prefer that take some of the bugs and
> see how they work (or why they wont) and then discuss it. Please skip
> bug reports about GRUB legacy and look at GRUB 2 issues if you go that
> path.
>
> https://savannah.gnu.org/bugs/?group=3Dgrub
>
> Thanks,
> Vesa J=E4=E4skel=E4inen
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_72398_7196051.1228120306364
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Thank you for responding in such detail, it helps a lot.&nbsp; <br>Right no=
w I&#39;m not sure what I&#39;m interested in -- I&#39;m interested in ever=
ything.&nbsp; <br>I&#39;m going to try to install the current svn of grub2 =
to an test computer that I have, and see what works and what doesn&#39;t.<b=
r>
<br><br><div class=3D"gmail_quote">On Sun, Nov 30, 2008 at 5:29 AM, Vesa J=
=E4=E4skel=E4inen <span dir=3D"ltr">&lt;<a href=3D"mailto:chaac@nic.fi">cha=
ac@nic.fi</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; p=
adding-left: 1ex;">
Hi Jay,<br>
<br>
Welcome on the board!<br>
<div class=3D"Ih2E3d"><br>
Jay Sullivan wrote:<br>
&gt; Hi, I&#39;m very interested in helping out with the grub project, but =
I don&#39;t<br>
&gt; know where to begin! &nbsp;I&#39;ve been interested in the project for=
 a long time,<br>
&gt; but I try to respect people&#39;s time and I don&#39;t like to ask stu=
pid questions<br>
&gt; until I&#39;ve searched hard for the answers by myself. &nbsp;I&#39;ve=
 tried very hard to<br>
&gt; find good documentation for GRUB, but, erm......all of the decent tuto=
rials<br>
&gt; out there are incomplete at best, and many of them make too many assum=
ptions<br>
&gt; to be very helpful. &nbsp;I&#39;ve read many tutorials but it seems li=
ke each one<br>
&gt; conflicts with the others.<br>
<br>
</div>I assume you are wanting to help with GRUB 2.<br>
<br>
Well we have wiki.<br>
<br>
<a href=3D"http://grub.enbug.org/" target=3D"_blank">http://grub.enbug.org/=
</a><br>
<a href=3D"http://grub.enbug.org/ContributingChangesToGrub" target=3D"_blan=
k">http://grub.enbug.org/ContributingChangesToGrub</a><br>
<br>
This is supposed to be central point for developer oriented information.<br=
>
There are parts that are outdated. So if you see something weird or<br>
would like to know something better, please ask so we can improve the wiki.=
<br>
<div class=3D"Ih2E3d"><br>
&gt; First of all, I&#39;m having trouble even understanding the grub archi=
tecture,<br>
&gt; and most of that is because I am constantly seeing conflicting informa=
tion<br>
&gt; all over the internet due to the common fact that many people are ambi=
guous<br>
&gt; with which branch of grub they are referring to. Also, there seems to =
be a<br>
&gt; plague of broken and outdated links.<br>
<br>
</div>For GRUB 2 there exists only one official development branch (there a=
re<br>
others but basically we want to keep it as one branch). Idea for GRUB 2<br>
is to promote other people to contribute patches to upstream.<br>
<div class=3D"Ih2E3d"><br>
&gt; In general, though, I&#39;ve found that grub is extremely underdocumen=
ted; but<br>
&gt; of the reading material which I have found to be at all helpful, there=
 is a<br>
&gt; MAJOR tendency to overcomplicate things. &nbsp;I have a background in =
C and x86<br>
&gt; assembly programming, and have had my fair share of device driving<br>
&gt; programming. &nbsp;I enjoy helping others track down bugs in their cod=
e, and I<br>
&gt; love writing idiot-proof tutorials (being the idiot that I am).<br>
&gt;<br>
&gt; I&#39;m not afraid to sit down and read thousands of lines of code if =
that&#39;s<br>
&gt; what it takes to be up to date with the project. I just want to make s=
ure<br>
&gt; I&#39;m not headed in the wrong direction or anything.<br>
<br>
</div>Ask what you want to know :)<br>
<div class=3D"Ih2E3d"><br>
&gt; I remember reading a LONG time ago that the ETA for GRUB-2.0 was &quot=
;November<br>
&gt; 2008,&quot; and so I expected to start seeing a lot more tutorials dev=
oted to<br>
&gt; helping people prepare for it, but this hasn&#39;t happened as quickly=
 as I&#39;d<br>
&gt; hoped. &nbsp;So I figured I would try to delve into the project and se=
e what&#39;s<br>
&gt; REALLY going on.<br>
<br>
</div>I would assume 2006 but hey :). So basically there are things to be<b=
r>
done. There are different roles of developers. Some of them are<br>
developing specific features, and some of them are trying to catch up<br>
with features of GRUB legacy, and some just trying to follow the<br>
&quot;roadmap&quot; for GRUB 2. Which is kinda zapped at this time.<br>
<br>
Keypoint here is, what are your interests? What do you want to work on.<br>
<br>
Some pointers that we see missing:<br>
<br>
<a href=3D"https://savannah.gnu.org/task/?group=3Dgrub" target=3D"_blank">h=
ttps://savannah.gnu.org/task/?group=3Dgrub</a><br>
<a href=3D"http://grub.enbug.org/TodoList" target=3D"_blank">http://grub.en=
bug.org/TodoList</a><br>
<br>
Oh.. before you start coding. Better start discussion on this list<br>
because there might be others working on the same thing, or there might<br>
be some ideas from long term developers how it should be made.<br>
<div class=3D"Ih2E3d"><br>
&gt; I&#39;ve only been using linux for a little over a year, and before th=
at was a<br>
&gt; windows programmer (yes, I&#39;m ashamed of my past), so I know I won&=
#39;t be much<br>
&gt; help as far as programming anything useful anytime soon. &nbsp;I can, =
however,<br>
&gt; offer to seek and hunt down typos or inconsistencies in the code comme=
nts,<br>
&gt; that is unless the grub team is against that idea. &nbsp;I think prope=
r<br>
&gt; documentation is the key to any project&#39;s long term survival, and =
I take<br>
&gt; comments seriously and expect them to be unambiguous and at the same t=
ime<br>
&gt; not superfluous.<br>
<br>
</div>Don&#39;t be shamed by your past. It is good to have variable develop=
ment<br>
background.<br>
<br>
Documentation for GRUB 2 is missing so I have nothing against updating<br>
that one.<br>
<br>
However just walking the source code and trying to understand everything<br=
>
&nbsp;might be boring task. So I would prefer that take some of the bugs an=
d<br>
see how they work (or why they wont) and then discuss it. Please skip<br>
bug reports about GRUB legacy and look at GRUB 2 issues if you go that path=
.<br>
<br>
<a href=3D"https://savannah.gnu.org/bugs/?group=3Dgrub" target=3D"_blank">h=
ttps://savannah.gnu.org/bugs/?group=3Dgrub</a><br>
<br>
Thanks,<br>
Vesa J=E4=E4skel=E4inen<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

------=_Part_72398_7196051.1228120306364--


