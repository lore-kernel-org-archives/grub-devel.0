Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MuPoV-00043x-4K
	for mharc-grub-devel@gnu.org; Sun, 04 Oct 2009 08:03:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MuPoT-00042r-Kt
	for grub-devel@gnu.org; Sun, 04 Oct 2009 08:03:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MuPoO-0003xn-Gt
	for grub-devel@gnu.org; Sun, 04 Oct 2009 08:03:40 -0400
Received: from [199.232.76.173] (port=43767 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MuPoO-0003xZ-Bb
	for grub-devel@gnu.org; Sun, 04 Oct 2009 08:03:36 -0400
Received: from mail-vw0-f201.google.com ([209.85.212.201]:44111)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1MuPoN-0006Yn-Pz
	for grub-devel@gnu.org; Sun, 04 Oct 2009 08:03:36 -0400
Received: by vws39 with SMTP id 39so1235228vws.26
	for <grub-devel@gnu.org>; Sun, 04 Oct 2009 05:03:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=53+vBzEnv41q1wlioE78mUB4Ytcbg3DNDKqtzIE0Bek=;
	b=DrHzFM0hjVIHCjzDPTWjE1Auhe1O4SMvdeU83ideAtFuxCtTrSUdG+Zd1GTfLK/+o3
	jf2Cltc4Ix6IVuDHYph5pKp2TOfRGW1zNpXAx8KhTAl0Fp7BzY0x4zufsk4s+ar4f0dM
	CvRbHBMudsFY2gu4yOdptxQu7k+wLFrxavm90=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=wdS9+VqmuZllsZZtiJu5D2V5XF2D7sf4TUe0r6srFHgW1BAp7JICS3tQExlIebLU4q
	VzAniAXnMwV22+Up9WcrTvIgs4nqt9sm+UVsvjJmy4Fm9X4NKcORY1N990UUUJM1IugJ
	UzuwAXoqQmsMc0ZXCGAWcgHpSpPZ3rllS9w88=
MIME-Version: 1.0
Received: by 10.220.78.213 with SMTP id m21mr7862640vck.99.1254657814761; Sun, 
	04 Oct 2009 05:03:34 -0700 (PDT)
In-Reply-To: <ca0f59980910032127u3074582ai22cf9f7c3f7fdc04@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910010217i3276473fk889d9580fc77300a@mail.gmail.com>
	<a5d587fb0910010544k1a808a78x962276c241dedf71@mail.gmail.com>
	<ca0f59980910010633g56139482i7f9f6bf6349ce2e8@mail.gmail.com>
	<a5d587fb0910010753x14bcf8ete9ec36abfc5c5137@mail.gmail.com>
	<ca0f59980910010922gf2e793axe1b27ca85aa2cc19@mail.gmail.com>
	<a5d587fb0910020342m44cdb682scb245db68d9219f3@mail.gmail.com>
	<ca0f59980910030825r2dac5e9bydc365f5df4041e4f@mail.gmail.com>
	<a5d587fb0910031534w751233aj848e750eaf36962f@mail.gmail.com>
	<ca0f59980910032127u3074582ai22cf9f7c3f7fdc04@mail.gmail.com>
Date: Sun, 4 Oct 2009 23:03:34 +1100
Message-ID: <48f46e890910040503p71cd758al85cbc1d857ef0ef3@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016364d2b375d129f04751ac974
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Sun, 04 Oct 2009 12:03:41 -0000

--0016364d2b375d129f04751ac974
Content-Type: text/plain; charset=ISO-8859-1

Demo auto scrolling runs  OK on apple efi but some comments  -

Problem with different scaling between Text and Graphic mode on 1920x1200,
text loses the bottom  7th widget selection possibility.

I seem to expect an initial visible focussed panel indication, instead of
having to hit N to see it. Perhaps that is irrelevant at this stage.

Posted pictures on ubuntuforms to show Text versus Gfx.

On Sun, Oct 4, 2009 at 3:27 PM, Bean <bean123ch@gmail.com> wrote:

> On Sun, Oct 4, 2009 at 6:34 AM, Michal Suchanek <hramrach@centrum.cz>
> wrote:
> > 2009/10/3 Bean <bean123ch@gmail.com>:
> >> Hi,
> >>
> >> Update:
> >>
> >> Add auto scrolling support, view port would be adjusted automatically
> >> to show the current node. In the demo, there are five horizontal
> >> widgets, total length exceed that of the screen, using 'N' and 'P' to
> >> navigating between anchors, and you can see the hidden widget would
> >> scroll into view automatically, ESC to exit the demo.
> >>
> >
> > Hello,
> >
> > Do you have an update of the sample configuration for menu test?
> >
> > The old sample reports "class not found".
>
> Hi,
>
> It's at:
>
> http://grub4dos.sourceforge.net/menu.zip
>
> Download it again and replace the files.
>
> --
> Bean
>
> gitgrub home: http://github.com/grub/grub/
> my fork page: http://github.com/bean123/grub/
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Cros (pxw)

--0016364d2b375d129f04751ac974
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Demo auto scrolling runs=A0 OK on apple efi but some comments=A0 -<br><br>P=
roblem with different scaling between Text and Graphic mode on 1920x1200,<b=
r>text loses the bottom=A0 7th widget selection possibility.<br><br>I seem =
to expect an initial visible focussed panel indication, instead of having t=
o hit N to see it. Perhaps that is irrelevant at this stage.<br>
<br>Posted pictures on ubuntuforms to show Text versus Gfx.<br><br><div cla=
ss=3D"gmail_quote">On Sun, Oct 4, 2009 at 3:27 PM, Bean <span dir=3D"ltr">&=
lt;<a href=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.com</a>&gt;</span=
> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class=3D"im"=
>On Sun, Oct 4, 2009 at 6:34 AM, Michal Suchanek &lt;<a href=3D"mailto:hram=
rach@centrum.cz">hramrach@centrum.cz</a>&gt; wrote:<br>

&gt; 2009/10/3 Bean &lt;<a href=3D"mailto:bean123ch@gmail.com">bean123ch@gm=
ail.com</a>&gt;:<br>
&gt;&gt; Hi,<br>
&gt;&gt;<br>
&gt;&gt; Update:<br>
&gt;&gt;<br>
&gt;&gt; Add auto scrolling support, view port would be adjusted automatica=
lly<br>
&gt;&gt; to show the current node. In the demo, there are five horizontal<b=
r>
&gt;&gt; widgets, total length exceed that of the screen, using &#39;N&#39;=
 and &#39;P&#39; to<br>
&gt;&gt; navigating between anchors, and you can see the hidden widget woul=
d<br>
&gt;&gt; scroll into view automatically, ESC to exit the demo.<br>
&gt;&gt;<br>
&gt;<br>
&gt; Hello,<br>
&gt;<br>
&gt; Do you have an update of the sample configuration for menu test?<br>
&gt;<br>
&gt; The old sample reports &quot;class not found&quot;.<br>
<br>
</div>Hi,<br>
<br>
It&#39;s at:<br>
<div class=3D"im"><br>
<a href=3D"http://grub4dos.sourceforge.net/menu.zip" target=3D"_blank">http=
://grub4dos.sourceforge.net/menu.zip</a><br>
<br>
</div>Download it again and replace the files.<br>
<div class=3D"im"><br>
--<br>
Bean<br>
<br>
gitgrub home: <a href=3D"http://github.com/grub/grub/" target=3D"_blank">ht=
tp://github.com/grub/grub/</a><br>
my fork page: <a href=3D"http://github.com/bean123/grub/" target=3D"_blank"=
>http://github.com/bean123/grub/</a><br>
<br>
<br>
_______________________________________________<br>
</div><div><div></div><div class=3D"h5">Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<=
br><br><br>

--0016364d2b375d129f04751ac974--


