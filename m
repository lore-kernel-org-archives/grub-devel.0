Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aGCrp-0002KM-Qw
	for mharc-grub-devel@gnu.org; Mon, 04 Jan 2016 16:40:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35300)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aGCrm-0002KE-M8
	for grub-devel@gnu.org; Mon, 04 Jan 2016 16:40:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aGCrk-0004RL-Ur
	for grub-devel@gnu.org; Mon, 04 Jan 2016 16:40:38 -0500
Received: from mail-wm0-x243.google.com ([2a00:1450:400c:c09::243]:32781)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aGCrk-0004RF-LQ
	for grub-devel@gnu.org; Mon, 04 Jan 2016 16:40:36 -0500
Received: by mail-wm0-x243.google.com with SMTP id u188so197365wmu.0
	for <grub-devel@gnu.org>; Mon, 04 Jan 2016 13:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=+l/KQTofeMC3DSD5fw8MbcVwjfrY5B+T+uzAMMKhybY=;
	b=En+xT3QpS1JhxmDGvRP9PUk7S5ptSJFhg4YkCZj3uA52+nTuFrOWLXBSnxp2WU5lvH
	cOy7sWfCMTBegu1uk+Cid5Qx4k4x9E2Asy4RYUBh4Cz+3Uk+k4DU7NHHSUEU48AQwMmY
	9BWZjmTjH37cAgAsJMirckiqXYjNC7ci7ND7L14VFhu22uSl/biZdksrUtZq/jKjIJ0j
	5E7243rBuauykSDiD/zByDLxGLQVKQXQPdgiNVRufGZ3mHtcMupl7q/lHQBIyoTfdjVB
	7ob4u5MxKJD9f0KYzgCok/CpbHBCdKN89Q2I/GdOrEzpFv4wBDLxHJcTimNSaOxFw0h2
	e9BQ==
MIME-Version: 1.0
X-Received: by 10.28.170.139 with SMTP id t133mr582822wme.50.1451943635745;
	Mon, 04 Jan 2016 13:40:35 -0800 (PST)
Received: by 10.27.153.22 with HTTP; Mon, 4 Jan 2016 13:40:35 -0800 (PST)
Received: by 10.27.153.22 with HTTP; Mon, 4 Jan 2016 13:40:35 -0800 (PST)
In-Reply-To: <CAEaD8JPeB2-pcPKtM=ovdXc45mNNNkVx-eJqZ8LLVeDJctNzqg@mail.gmail.com>
References: <94D0CD8314A33A4D9D801C0FE68B40295BEE7B3B@G9W0745.americas.hpqcorp.net>
	<CAEaD8JPeB2-pcPKtM=ovdXc45mNNNkVx-eJqZ8LLVeDJctNzqg@mail.gmail.com>
Date: Mon, 4 Jan 2016 22:40:35 +0100
Message-ID: <CAEaD8JMQC6H+qJCWPpe9WcO8ec4NvMpUOqbJ8GXE+EeTaKAciw@mail.gmail.com>
Subject: Fwd: RE: GRUB release schedule?
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11442f18a47fb1052888f85e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::243
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 04 Jan 2016 21:40:40 -0000

--001a11442f18a47fb1052888f85e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

---------- Message transf=C3=A9r=C3=A9 ----------
De : "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date : 4 janv. 2016 10:40 PM
Objet : RE: GRUB release schedule?
=C3=80 : "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
Cc :

I'm currently running tests in order to make next beta. I see quite some
failures and try to sort them out
Le 4 janv. 2016 10:38 PM, "Elliott, Robert (Persistent Memory)" <
elliott@hpe.com> a =C3=A9crit :

> Any thoughts on this request (and my requests for a 4.3 tag to
> signify that NVDIMM fixes are in place)?
>
>
>
> -----Original Message-----
> From: grub-devel-bounces+elliott=3Dhp.com@gnu.org [mailto:
> grub-devel-bounces+elliott=3Dhp.com@gnu.org] On Behalf Of Josef Bacik
> Sent: Tuesday, December 08, 2015 3:34 PM
> To: The development of GNU GRUB <grub-devel@gnu.org>
> Subject: Re: GRUB release schedule?
>
> On 12/08/2015 03:55 PM, Peter Jones wrote:
> > On Mon, Jul 20, 2015 at 09:25:56PM +0200, Vladimir 'phcoder' Serbinenko
> wrote:
> >> I'll do next beta tomorrow and will assess current open bugs to see ho=
w
> far
> >> we're from release
> >
> > Did this ever happen?  It doesn't appear as though it did.
> >
> > So I'm back with my original question: What's the path to regular
> > releases?  I don't honestly believe we have to fix everything about
> > source control, patch contribution, and test suites to do that, though
> > those are all important things.  Plenty of projects do releases with th=
e
> > same tools this one has, with great success.  But this is one more case
> > where the search for perfection is stopping us from having any releases
> > *at all*.
> >
> > "Fix everything in the code *and* the infrastructure and then do a
> > release" is not workable.  We need to have regular releases, and we nee=
d
> > to make improvements to the project's infrastructure and processes be a
> > part of those releases.  Waiting for a flag day with each thing to be
> > improved just means delaying indefinitely, especially if the wish list
> > includes things nobody is actively working on.
> >
> > So that means we need two things: 1) decide on a schedule for one
> release,
> > 2) decide when the ones after it will be.
> >
> > Here's a suggestion: Schedule a release at the end of January, and work
> > towards that.  It doesn't have to be perfect; everybody is shipping
> > something based on the current tree already anyway.  Then plan on
> > another release at the end of July, and follow that plan indefinitely.
> > It's okay if there are reasons to adjust it sometimes, but let's start
> > with a plan.
> >
> > Thoughts?
> >
>
> I'd like to second this.  ATM we're just running whatever is in my
> github copy of grub2, which I rebase whenever somebody tells me to.  If
> we have consistent releases then it'll make it easier for me to run
> automated tests internally as well as have clear indicators when I need
> to rebase and figure out what outstanding patches I still have pending.
>   Thanks,
>
> Josef
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11442f18a47fb1052888f85e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">---------- Message transf=C3=A9r=C3=A9 ---------=
-<br>De=C2=A0: &quot;Vladimir &#39;phcoder&#39; Serbinenko&quot; &lt;<a hre=
f=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;<br>Date=C2=A0: 4 j=
anv. 2016 10:40 PM<br>Objet=C2=A0: RE: GRUB release schedule?<br>=C3=80=C2=
=A0: &quot;Elliott, Robert (Persistent Memory)&quot; &lt;<a href=3D"mailto:=
elliott@hpe.com">elliott@hpe.com</a>&gt;<br>Cc=C2=A0: <br><br type=3D"attri=
bution"><p dir=3D"ltr">I&#39;m currently running tests in order to make nex=
t beta. I see quite some failures and try to sort them out</p>
<div class=3D"gmail_quote">Le=C2=A04 janv. 2016 10:38 PM, &quot;Elliott, Ro=
bert (Persistent Memory)&quot; &lt;<a href=3D"mailto:elliott@hpe.com" targe=
t=3D"_blank">elliott@hpe.com</a>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribu=
tion"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">Any thoughts on this request (and my r=
equests for a 4.3 tag to<br>
signify that NVDIMM fixes are in place)?<br>
<br>
<br>
<br>
-----Original Message-----<br>
From: grub-devel-bounces+elliott=3D<a href=3D"mailto:hp.com@gnu.org" target=
=3D"_blank">hp.com@gnu.org</a> [mailto:<a href=3D"mailto:grub-devel-bounces=
%2Belliott" target=3D"_blank">grub-devel-bounces+elliott</a>=3D<a href=3D"m=
ailto:hp.com@gnu.org" target=3D"_blank">hp.com@gnu.org</a>] On Behalf Of Jo=
sef Bacik<br>
Sent: Tuesday, December 08, 2015 3:34 PM<br>
To: The development of GNU GRUB &lt;<a href=3D"mailto:grub-devel@gnu.org" t=
arget=3D"_blank">grub-devel@gnu.org</a>&gt;<br>
Subject: Re: GRUB release schedule?<br>
<br>
On 12/08/2015 03:55 PM, Peter Jones wrote:<br>
&gt; On Mon, Jul 20, 2015 at 09:25:56PM +0200, Vladimir &#39;phcoder&#39; S=
erbinenko wrote:<br>
&gt;&gt; I&#39;ll do next beta tomorrow and will assess current open bugs t=
o see how far<br>
&gt;&gt; we&#39;re from release<br>
&gt;<br>
&gt; Did this ever happen?=C2=A0 It doesn&#39;t appear as though it did.<br=
>
&gt;<br>
&gt; So I&#39;m back with my original question: What&#39;s the path to regu=
lar<br>
&gt; releases?=C2=A0 I don&#39;t honestly believe we have to fix everything=
 about<br>
&gt; source control, patch contribution, and test suites to do that, though=
<br>
&gt; those are all important things.=C2=A0 Plenty of projects do releases w=
ith the<br>
&gt; same tools this one has, with great success.=C2=A0 But this is one mor=
e case<br>
&gt; where the search for perfection is stopping us from having any release=
s<br>
&gt; *at all*.<br>
&gt;<br>
&gt; &quot;Fix everything in the code *and* the infrastructure and then do =
a<br>
&gt; release&quot; is not workable.=C2=A0 We need to have regular releases,=
 and we need<br>
&gt; to make improvements to the project&#39;s infrastructure and processes=
 be a<br>
&gt; part of those releases.=C2=A0 Waiting for a flag day with each thing t=
o be<br>
&gt; improved just means delaying indefinitely, especially if the wish list=
<br>
&gt; includes things nobody is actively working on.<br>
&gt;<br>
&gt; So that means we need two things: 1) decide on a schedule for one rele=
ase,<br>
&gt; 2) decide when the ones after it will be.<br>
&gt;<br>
&gt; Here&#39;s a suggestion: Schedule a release at the end of January, and=
 work<br>
&gt; towards that.=C2=A0 It doesn&#39;t have to be perfect; everybody is sh=
ipping<br>
&gt; something based on the current tree already anyway.=C2=A0 Then plan on=
<br>
&gt; another release at the end of July, and follow that plan indefinitely.=
<br>
&gt; It&#39;s okay if there are reasons to adjust it sometimes, but let&#39=
;s start<br>
&gt; with a plan.<br>
&gt;<br>
&gt; Thoughts?<br>
&gt;<br>
<br>
I&#39;d like to second this.=C2=A0 ATM we&#39;re just running whatever is i=
n my<br>
github copy of grub2, which I rebase whenever somebody tells me to.=C2=A0 I=
f<br>
we have consistent releases then it&#39;ll make it easier for me to run<br>
automated tests internally as well as have clear indicators when I need<br>
to rebase and figure out what outstanding patches I still have pending.<br>
=C2=A0 Thanks,<br>
<br>
Josef<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>
</div>

--001a11442f18a47fb1052888f85e--

