Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YnToJ-0008Iv-AL
	for mharc-grub-devel@gnu.org; Wed, 29 Apr 2015 11:22:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35510)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnToG-0008EZ-Fu
	for grub-devel@gnu.org; Wed, 29 Apr 2015 11:22:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnToE-0002zi-5P
	for grub-devel@gnu.org; Wed, 29 Apr 2015 11:22:00 -0400
Received: from mail-wi0-x22a.google.com ([2a00:1450:400c:c05::22a]:35741)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnToD-0002zY-UN
	for grub-devel@gnu.org; Wed, 29 Apr 2015 11:21:58 -0400
Received: by widdi4 with SMTP id di4so184216466wid.0
	for <grub-devel@gnu.org>; Wed, 29 Apr 2015 08:21:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=xqqMkDYbq78mLwOj4gbczxt85cPNrtL7J5MPCZUFKMw=;
	b=GIE1Sa0ZoSPF4LIObeOT6Ef9PFB+f/V27w/2wyA+MIQHaN2ERW36bHSWkKSfFjIixS
	I49r7tGwxAW5F1bDgt24Slq/dKURn/c43ia8zrtHcmlFNwAHJNAI6/ymF60bIf94XXyW
	YByIMovluMDQYIUsQffNMWQtIOVu5Avd3PvAnP/70zmtPI+b6Tmw1gxcBFXqmffu3ZOO
	90azvPzy5Bn6K5+I1RnibDdziw/Ix8VfzhQcOp39GRRIsa9TFg7otrGDAx5mWxamnm1Q
	aGEzJyPIfZLe1MlIIe5ohkYY/d0Jn0D+2MgvPuL5eP5bJFYp5DVHfhKIJSjlT75Ia4uQ
	DWGg==
MIME-Version: 1.0
X-Received: by 10.194.82.38 with SMTP id f6mr14080550wjy.16.1430320917308;
	Wed, 29 Apr 2015 08:21:57 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Wed, 29 Apr 2015 08:21:57 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Wed, 29 Apr 2015 08:21:57 -0700 (PDT)
In-Reply-To: <20150429151011.GA5931@aepfle.de>
References: <20150423080306.GA15265@aepfle.de>
	<CAA91j0XL3zt9PkyquuQ89oB-R1Hs+d=gKd3RQg6SC_iLQ-GBrQ@mail.gmail.com>
	<5540F299.4020304@gmail.com> <20150429151011.GA5931@aepfle.de>
Date: Wed, 29 Apr 2015 17:21:57 +0200
Message-ID: <CAEaD8JPbMYh38oT0NXkjh+tjJ8PfeeLCL9HrK82W1jzpvVqURg@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bf0bfc230ec210514de8ae6
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22a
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
X-List-Received-Date: Wed, 29 Apr 2015 15:22:02 -0000

--047d7bf0bfc230ec210514de8ae6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Apr 29, 2015 5:10 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
>
> On Wed, Apr 29, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>
> > I'm aware of the problem and I fully agree with you. Automatic install
> > doesn't use those and I think the reason for it was to specify root in
> > early days of porting. I don't think it's used for anything nowadays.
>
> For PV guests the use case is simple: provide a generic grub binary,
> which recognizes optional knobs from the domU.cfg. This will be used to
> select one of the configured devices as root.
More details on this one please. Both command line and grub binary are on
host. How is managing changing one is different from the other?
> I can imagine that this can be used for OF or EFI as well.
>
> > Also unless there is a good usecase for having command line parsing, I'=
m
> > all for killing existing ieee1275 parsing altogether and not introducin=
g
> > any parsing in the future.
>
> So you want to dumb it down to the 80s PC level, even if some firmware
> implementations can set knobs?!
>
"It's shiny and new" or "this is from 80s" are fallacies and not arguments.
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7bf0bfc230ec210514de8ae6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On Apr 29, 2015 5:10 PM, &quot;Olaf Hering&quot; &lt;<a href=3D"mailto:olaf=
@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt;<br>
&gt; On Wed, Apr 29, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko wro=
te:<br>
&gt;<br>
&gt; &gt; I&#39;m aware of the problem and I fully agree with you. Automati=
c install<br>
&gt; &gt; doesn&#39;t use those and I think the reason for it was to specif=
y root in<br>
&gt; &gt; early days of porting. I don&#39;t think it&#39;s used for anythi=
ng nowadays.<br>
&gt;<br>
&gt; For PV guests the use case is simple: provide a generic grub binary,<b=
r>
&gt; which recognizes optional knobs from the domU.cfg. This will be used t=
o<br>
&gt; select one of the configured devices as root.<br>
More details on this one please. Both command line and grub binary are on h=
ost. How is managing changing one is different from the other?<br>
&gt; I can imagine that this can be used for OF or EFI as well.<br>
&gt;<br>
&gt; &gt; Also unless there is a good usecase for having command line parsi=
ng, I&#39;m<br>
&gt; &gt; all for killing existing ieee1275 parsing altogether and not intr=
oducing<br>
&gt; &gt; any parsing in the future.<br>
&gt;<br>
&gt; So you want to dumb it down to the 80s PC level, even if some firmware=
<br>
&gt; implementations can set knobs?!<br>
&gt;<br>
&quot;It&#39;s shiny and new&quot; or &quot;this is from 80s&quot; are fall=
acies and not arguments.<br>
&gt; Olaf<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7bf0bfc230ec210514de8ae6--

