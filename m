Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L7X2V-00062X-WE
	for mharc-grub-devel@gnu.org; Tue, 02 Dec 2008 10:19:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L7X2T-00061q-MB
	for grub-devel@gnu.org; Tue, 02 Dec 2008 10:19:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L7X2S-000616-Jz
	for grub-devel@gnu.org; Tue, 02 Dec 2008 10:19:49 -0500
Received: from [199.232.76.173] (port=50125 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L7X2S-000610-AV
	for grub-devel@gnu.org; Tue, 02 Dec 2008 10:19:48 -0500
Received: from ik-out-1112.google.com ([66.249.90.180]:16598)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <notfed@gmail.com>) id 1L7X2R-0003Db-GJ
	for grub-devel@gnu.org; Tue, 02 Dec 2008 10:19:48 -0500
Received: by ik-out-1112.google.com with SMTP id b32so2617774ika.2
	for <grub-devel@gnu.org>; Tue, 02 Dec 2008 07:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=rNzTBz1P91WiBczODFXRaoxbkdtI5qBL4HwVxIZpSPc=;
	b=hu14Ld+ly25hmpn2OyZ2KXAT8FrbP9b0NJ5tX1HzqxwtIEWThGInHgdkmwn7rZOWwh
	K2tjcC/Spmu0B9C4kIR2xibzzEHoF7ERcPs9B13v+lP12karKur1GsO9+tmaY1rPtLRT
	y+V3GtKaT+oCaYQRUxDFwhAid9jYMiA2vDoeQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=SlfvMtO02ls42WTs5kFW76Ix3YcQS4l6OWwabtfI58Ke6gsrgUlE249UUr42OgaAg9
	JvBpFS9yH0Pb8/8RIAC4N4AsivoE8VpGoBtc8NW4zEqdiTIr68Y70bW9QjF1EeLjB3yw
	jN7caTpcpBLB9+HR9lsPnlWAlhC5x2O7HyGMQ=
Received: by 10.210.66.1 with SMTP id o1mr14124341eba.174.1228231185309;
	Tue, 02 Dec 2008 07:19:45 -0800 (PST)
Received: by 10.210.13.2 with HTTP; Tue, 2 Dec 2008 07:19:45 -0800 (PST)
Message-ID: <2f271b430812020719s56b61665xafdb7771b28b3fe3@mail.gmail.com>
Date: Tue, 2 Dec 2008 10:19:45 -0500
From: "Jay Sullivan" <notfed@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <2f271b430812010031y7763f67dh8fecfd1ecb7f1bf3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_136566_25371765.1228231185327"
References: <2f271b430811291748r4298417ct5d430551ad41dcd0@mail.gmail.com>
	<49326B0D.7060501@nic.fi>
	<2f271b430812010031y7763f67dh8fecfd1ecb7f1bf3@mail.gmail.com>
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
X-List-Received-Date: Tue, 02 Dec 2008 15:19:49 -0000

------=_Part_136566_25371765.1228231185327
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Okay! I realized now that I would like to install the newest version of
grub2 to a USB drive.  Can anyone recommend to me the best way to do this?
This seems like a good idea since if it fails to boot, I can easily fallbac=
k
to my harddrive's bootloader.

I'd like to point out that I'm currently having trouble getting started wit=
h
grub2 development.  The reason is that I currently have grub-legacy
installed to my system, and I can't figure out how to get grub2 working
properly and I have a feeling that they are conflicting.  I have downloaded
GRUB-1.96, and configured and successfully ran makefile, but if I run
make-install will I overwrite grub-legacy? If not, how can I access the
grub2 shell?  I've attempted to install it but /usr/local/bin/grub still
holds grub-legacy.  Do I chainload core.img? Am I doing this whole thing
wrong?  Thanks and I'm sorry if I'm asking stupid questions =3D)

On Mon, Dec 1, 2008 at 3:31 AM, Jay Sullivan <notfed@gmail.com> wrote:

> Thank you for responding in such detail, it helps a lot.
> Right now I'm not sure what I'm interested in -- I'm interested in
> everything.
> I'm going to try to install the current svn of grub2 to an test computer
> that I have, and see what works and what doesn't.
>
>
>
> On Sun, Nov 30, 2008 at 5:29 AM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> w=
rote:
>
>> Hi Jay,
>>
>> Welcome on the board!
>>
>> Jay Sullivan wrote:
>> > Hi, I'm very interested in helping out with the grub project, but I
>> don't
>> > know where to begin!  I've been interested in the project for a long
>> time,
>> > but I try to respect people's time and I don't like to ask stupid
>> questions
>> > until I've searched hard for the answers by myself.  I've tried very
>> hard to
>> > find good documentation for GRUB, but, erm......all of the decent
>> tutorials
>> > out there are incomplete at best, and many of them make too many
>> assumptions
>> > to be very helpful.  I've read many tutorials but it seems like each o=
ne
>> > conflicts with the others.
>>
>> I assume you are wanting to help with GRUB 2.
>>
>> Well we have wiki.
>>
>> http://grub.enbug.org/
>> http://grub.enbug.org/ContributingChangesToGrub
>>
>> This is supposed to be central point for developer oriented information.
>> There are parts that are outdated. So if you see something weird or
>> would like to know something better, please ask so we can improve the
>> wiki.
>>
>> > First of all, I'm having trouble even understanding the grub
>> architecture,
>> > and most of that is because I am constantly seeing conflicting
>> information
>> > all over the internet due to the common fact that many people are
>> ambiguous
>> > with which branch of grub they are referring to. Also, there seems to =
be
>> a
>> > plague of broken and outdated links.
>>
>> For GRUB 2 there exists only one official development branch (there are
>> others but basically we want to keep it as one branch). Idea for GRUB 2
>> is to promote other people to contribute patches to upstream.
>>
>> > In general, though, I've found that grub is extremely underdocumented;
>> but
>> > of the reading material which I have found to be at all helpful, there
>> is a
>> > MAJOR tendency to overcomplicate things.  I have a background in C and
>> x86
>> > assembly programming, and have had my fair share of device driving
>> > programming.  I enjoy helping others track down bugs in their code, an=
d
>> I
>> > love writing idiot-proof tutorials (being the idiot that I am).
>> >
>> > I'm not afraid to sit down and read thousands of lines of code if that=
's
>> > what it takes to be up to date with the project. I just want to make
>> sure
>> > I'm not headed in the wrong direction or anything.
>>
>> Ask what you want to know :)
>>
>> > I remember reading a LONG time ago that the ETA for GRUB-2.0 was
>> "November
>> > 2008," and so I expected to start seeing a lot more tutorials devoted =
to
>> > helping people prepare for it, but this hasn't happened as quickly as
>> I'd
>> > hoped.  So I figured I would try to delve into the project and see
>> what's
>> > REALLY going on.
>>
>> I would assume 2006 but hey :). So basically there are things to be
>> done. There are different roles of developers. Some of them are
>> developing specific features, and some of them are trying to catch up
>> with features of GRUB legacy, and some just trying to follow the
>> "roadmap" for GRUB 2. Which is kinda zapped at this time.
>>
>> Keypoint here is, what are your interests? What do you want to work on.
>>
>> Some pointers that we see missing:
>>
>> https://savannah.gnu.org/task/?group=3Dgrub
>> http://grub.enbug.org/TodoList
>>
>> Oh.. before you start coding. Better start discussion on this list
>> because there might be others working on the same thing, or there might
>> be some ideas from long term developers how it should be made.
>>
>> > I've only been using linux for a little over a year, and before that w=
as
>> a
>> > windows programmer (yes, I'm ashamed of my past), so I know I won't be
>> much
>> > help as far as programming anything useful anytime soon.  I can,
>> however,
>> > offer to seek and hunt down typos or inconsistencies in the code
>> comments,
>> > that is unless the grub team is against that idea.  I think proper
>> > documentation is the key to any project's long term survival, and I ta=
ke
>> > comments seriously and expect them to be unambiguous and at the same
>> time
>> > not superfluous.
>>
>> Don't be shamed by your past. It is good to have variable development
>> background.
>>
>> Documentation for GRUB 2 is missing so I have nothing against updating
>> that one.
>>
>> However just walking the source code and trying to understand everything
>>  might be boring task. So I would prefer that take some of the bugs and
>> see how they work (or why they wont) and then discuss it. Please skip
>> bug reports about GRUB legacy and look at GRUB 2 issues if you go that
>> path.
>>
>> https://savannah.gnu.org/bugs/?group=3Dgrub
>>
>> Thanks,
>> Vesa J=E4=E4skel=E4inen
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>

------=_Part_136566_25371765.1228231185327
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Okay! I realized now that I would like to install the newest version of gru=
b2 to a USB drive.&nbsp; Can anyone recommend to me the best way to do this=
?&nbsp; This seems like a good idea since if it fails to boot, I can easily=
 fallback to my harddrive&#39;s bootloader.&nbsp; <br>
<br>I&#39;d like to point out that I&#39;m currently having trouble getting=
 started with grub2 development.&nbsp; The reason is that I currently have =
grub-legacy installed to my system, and I can&#39;t figure out how to get g=
rub2 working properly and I have a feeling that they are conflicting.&nbsp;=
 I have downloaded GRUB-1.96, and configured and successfully ran makefile,=
 but if I run make-install will I overwrite grub-legacy? If not, how can I =
access the grub2 shell?&nbsp; I&#39;ve attempted to install it but /usr/loc=
al/bin/grub still holds grub-legacy.&nbsp; Do I chainload core.img? Am I do=
ing this whole thing wrong?&nbsp; Thanks and I&#39;m sorry if I&#39;m askin=
g stupid questions =3D)<br>
<br><div class=3D"gmail_quote">On Mon, Dec 1, 2008 at 3:31 AM, Jay Sullivan=
 <span dir=3D"ltr">&lt;<a href=3D"mailto:notfed@gmail.com">notfed@gmail.com=
</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"border=
-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-lef=
t: 1ex;">
Thank you for responding in such detail, it helps a lot.&nbsp; <br>Right no=
w I&#39;m not sure what I&#39;m interested in -- I&#39;m interested in ever=
ything.&nbsp; <br>I&#39;m going to try to install the current svn of grub2 =
to an test computer that I have, and see what works and what doesn&#39;t.<d=
iv>
<div></div><div class=3D"Wj3C7c"><br>
<br><br><div class=3D"gmail_quote">On Sun, Nov 30, 2008 at 5:29 AM, Vesa J=
=E4=E4skel=E4inen <span dir=3D"ltr">&lt;<a href=3D"mailto:chaac@nic.fi" tar=
get=3D"_blank">chaac@nic.fi</a>&gt;</span> wrote:<br><blockquote class=3D"g=
mail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt=
 0pt 0pt 0.8ex; padding-left: 1ex;">

Hi Jay,<br>
<br>
Welcome on the board!<br>
<div><br>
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
<div><br>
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
<div><br>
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
<div><br>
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
<div><br>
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
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>
</div></div></blockquote></div><br>

------=_Part_136566_25371765.1228231185327--


