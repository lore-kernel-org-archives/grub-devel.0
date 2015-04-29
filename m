Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YnU6x-00070J-3x
	for mharc-grub-devel@gnu.org; Wed, 29 Apr 2015 11:41:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42035)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnU6t-0006xC-I9
	for grub-devel@gnu.org; Wed, 29 Apr 2015 11:41:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnU6r-0003RT-Vy
	for grub-devel@gnu.org; Wed, 29 Apr 2015 11:41:15 -0400
Received: from mail-wi0-x22c.google.com ([2a00:1450:400c:c05::22c]:36242)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnU6r-0003RM-LB
	for grub-devel@gnu.org; Wed, 29 Apr 2015 11:41:13 -0400
Received: by wizk4 with SMTP id k4so185322712wiz.1
	for <grub-devel@gnu.org>; Wed, 29 Apr 2015 08:41:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=yBMq+bYVeZtD0Qb0b5rXzD00fxWOONIGBGwTs7Mv8+I=;
	b=oyZ4sJQ3ngaQ8KOXvnuFEjHPZ3dlibDTwSKG5AHMZ4jH/ZdURSv1trFm+gVZmW1ZCG
	axQyU2aAu1Hq1Pm17njxzdsbZOTQV2SnyDswXGJUO1NGh1wZ1QWNVHEvXT7n1/Bws9i7
	gdj45CU3PMQsCPctas4PKKYG9vE4ZHMnkA7uzIFCbNIP+r+RprgIjEFqDDVuPybligZX
	MoffPRmNxsTIaQYhEroa3NPTvzEbFVUZG+1WHUzRZwyxG3ASsVTBDPynK1uWqbjgRxB2
	JLKdaYYV7pI2k+6z54nY+Y4iq1KxC0jECUjlZ9ml3KkaTdsPNVX+05mcsLDfkFDVLrtG
	uVVQ==
MIME-Version: 1.0
X-Received: by 10.180.10.102 with SMTP id h6mr6680997wib.37.1430322072988;
	Wed, 29 Apr 2015 08:41:12 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Wed, 29 Apr 2015 08:41:12 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Wed, 29 Apr 2015 08:41:12 -0700 (PDT)
In-Reply-To: <20150429153527.GA12448@aepfle.de>
References: <20150423080306.GA15265@aepfle.de>
	<CAA91j0XL3zt9PkyquuQ89oB-R1Hs+d=gKd3RQg6SC_iLQ-GBrQ@mail.gmail.com>
	<5540F299.4020304@gmail.com> <20150429151011.GA5931@aepfle.de>
	<CAEaD8JPbMYh38oT0NXkjh+tjJ8PfeeLCL9HrK82W1jzpvVqURg@mail.gmail.com>
	<20150429153527.GA12448@aepfle.de>
Date: Wed, 29 Apr 2015 17:41:12 +0200
Message-ID: <CAEaD8JPqbhSLWTPOTxCRJ_k9gYpH61OCK8nbXUhJzrPwuyfY+w@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c2597c1330a90514decfed
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22c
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
X-List-Received-Date: Wed, 29 Apr 2015 15:41:17 -0000

--001a11c2597c1330a90514decfed
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Apr 29, 2015 5:35 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
>
> On Wed, Apr 29, Vladimir 'phcoder' Serbinenko wrote:
>
> >
> > On Apr 29, 2015 5:10 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
> > >
> > > On Wed, Apr 29, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> > >
> > > > I'm aware of the problem and I fully agree with you. Automatic
install
> > > > doesn't use those and I think the reason for it was to specify root
in
> > > > early days of porting. I don't think it's used for anything
nowadays.
> > >
> > > For PV guests the use case is simple: provide a generic grub binary,
> > > which recognizes optional knobs from the domU.cfg. This will be used
to
> > > select one of the configured devices as root.
> > More details on this one please. Both command line and grub binary are
on host.
> > How is managing changing one is different from the other?
>
> Not sure what you are asking, but:
> The distro provides a static binary, which has a certain level of
> features. And some of the features can be controlled from the outside by
> some knobs. The feature is to select a certain drive without user
> interaction,
This info is already in grub.cfg. Why does grub.cfg need help to find disk
with distro if it already contains a refence to it?

>and the knob is a string in the cmdline in the PV domU
> case.
>
> > > > Also unless there is a good usecase for having command line
parsing, I'm
> > > > all for killing existing ieee1275 parsing altogether and not
introducing
> > > > any parsing in the future.
> > > So you want to dumb it down to the 80s PC level, even if some firmwar=
e
> > > implementations can set knobs?!
> > "It's shiny and new" or "this is from 80s" are fallacies and not
arguments.
>
> Its not new that a firmware provides an interface to query its
> properties AND that a firmware provides an interface the adjust
> properties. OF does that. EFI maybe, no idea. And in some sense a PV
> guest via its cmdline does that as well. I have however not looked how
> the cmdline is passed to the PV kernel and how its retrieved in the PV
> kernel.
>
And your point is? Just that something is available doesn't mean it's usefu=
l
> My laptop with its BIOS provides nothing like that because the concept
> is based on the PC from the 80s. Or whatever.
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a11c2597c1330a90514decfed
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On Apr 29, 2015 5:35 PM, &quot;Olaf Hering&quot; &lt;<a href=3D"mailto:olaf=
@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt;<br>
&gt; On Wed, Apr 29, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt;<br>
&gt; &gt;<br>
&gt; &gt; On Apr 29, 2015 5:10 PM, &quot;Olaf Hering&quot; &lt;<a href=3D"m=
ailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; On Wed, Apr 29, Vladimir &#39;=CF=86-coder/phcoder&#39; Serb=
inenko wrote:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; I&#39;m aware of the problem and I fully agree with you=
. Automatic install<br>
&gt; &gt; &gt; &gt; doesn&#39;t use those and I think the reason for it was=
 to specify root in<br>
&gt; &gt; &gt; &gt; early days of porting. I don&#39;t think it&#39;s used =
for anything nowadays.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; For PV guests the use case is simple: provide a generic grub=
 binary,<br>
&gt; &gt; &gt; which recognizes optional knobs from the domU.cfg. This will=
 be used to<br>
&gt; &gt; &gt; select one of the configured devices as root.<br>
&gt; &gt; More details on this one please. Both command line and grub binar=
y are on host.<br>
&gt; &gt; How is managing changing one is different from the other?<br>
&gt;<br>
&gt; Not sure what you are asking, but:<br>
&gt; The distro provides a static binary, which has a certain level of<br>
&gt; features. And some of the features can be controlled from the outside =
by<br>
&gt; some knobs. The feature is to select a certain drive without user<br>
&gt; interaction, <br>
This info is already in grub.cfg. Why does grub.cfg need help to find disk =
with distro if it already contains a refence to it?</p>
<p dir=3D"ltr">&gt;and the knob is a string in the cmdline in the PV domU<b=
r>
&gt; case.<br>
&gt;<br>
&gt; &gt; &gt; &gt; Also unless there is a good usecase for having command =
line parsing, I&#39;m<br>
&gt; &gt; &gt; &gt; all for killing existing ieee1275 parsing altogether an=
d not introducing<br>
&gt; &gt; &gt; &gt; any parsing in the future.<br>
&gt; &gt; &gt; So you want to dumb it down to the 80s PC level, even if som=
e firmware<br>
&gt; &gt; &gt; implementations can set knobs?!<br>
&gt; &gt; &quot;It&#39;s shiny and new&quot; or &quot;this is from 80s&quot=
; are fallacies and not arguments.<br>
&gt;<br>
&gt; Its not new that a firmware provides an interface to query its<br>
&gt; properties AND that a firmware provides an interface the adjust<br>
&gt; properties. OF does that. EFI maybe, no idea. And in some sense a PV<b=
r>
&gt; guest via its cmdline does that as well. I have however not looked how=
<br>
&gt; the cmdline is passed to the PV kernel and how its retrieved in the PV=
<br>
&gt; kernel.<br>
&gt;<br>
And your point is? Just that something is available doesn&#39;t mean it&#39=
;s useful<br>
&gt; My laptop with its BIOS provides nothing like that because the concept=
<br>
&gt; is based on the PC from the 80s. Or whatever.<br>
&gt;<br>
&gt; Olaf<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--001a11c2597c1330a90514decfed--

