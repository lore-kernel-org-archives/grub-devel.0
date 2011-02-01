Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PkDv7-00014O-3l
	for mharc-grub-devel@gnu.org; Tue, 01 Feb 2011 05:57:13 -0500
Received: from [140.186.70.92] (port=49333 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PkDv2-00011n-KV
	for grub-devel@gnu.org; Tue, 01 Feb 2011 05:57:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeff@jefftickle.com>) id 1PkDv1-0005hj-96
	for grub-devel@gnu.org; Tue, 01 Feb 2011 05:57:08 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:33363)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff@jefftickle.com>) id 1PkDv1-0005hd-1z
	for grub-devel@gnu.org; Tue, 01 Feb 2011 05:57:07 -0500
Received: by iwn40 with SMTP id 40so7575151iwn.0
	for <grub-devel@gnu.org>; Tue, 01 Feb 2011 02:57:06 -0800 (PST)
Received: by 10.42.219.130 with SMTP id hu2mr9260100icb.251.1296557825054;
	Tue, 01 Feb 2011 02:57:05 -0800 (PST)
MIME-Version: 1.0
Received: by 10.42.225.4 with HTTP; Tue, 1 Feb 2011 02:56:44 -0800 (PST)
In-Reply-To: <AANLkTi=7Ae7_cjVPHV=ZAnMyz38oAHN=S-VkKrPbWgSX@mail.gmail.com>
References: <AANLkTimNaKXsvOWW4t38Sk3np9uy-yh=KpXO7F16+VB=@mail.gmail.com>
	<AANLkTi=7Ae7_cjVPHV=ZAnMyz38oAHN=S-VkKrPbWgSX@mail.gmail.com>
From: Jeff Tickle <jeff@jefftickle.com>
Date: Tue, 1 Feb 2011 05:56:44 -0500
Message-ID: <AANLkTi=ghh4JyW21HC+Xz6GUuXgf41C22FSKtzNgDm=w@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf3043474897d9f9049b3664d2
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
Subject: Re: Detecting GRUB stage1 and locating stage2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 01 Feb 2011 10:57:10 -0000

--20cf3043474897d9f9049b3664d2
Content-Type: text/plain; charset=ISO-8859-1

That looks like exactly what I need, thanks.

On Tue, Feb 1, 2011 at 3:33 AM, <hansbkk@gmail.com> wrote:

> google boot-info-script
>
> On Tue, Feb 1, 2011 at 9:54 AM, Jeff Tickle <jeff@jefftickle.com> wrote:
> > Hello GRUB folks,
> >
> > While trying to figure out a recent failure in the Ubuntu installer on a
> > buddy's computer, I found that it would be useful to have a utility that
> > could look at the MBR of a specified block device, determine if it is
> > looking at GRUBv1 or GRUBv2 or something else, and tell me where stage1
> > thinks its stage2 is located, device and path.
> >
> > Is there already a utility that does this?  I googled a good bit and
> found
> > nothing.  If not, I'm not afraid of playing with a little C and looking
> at
> > block devices.  Does anyone have a clue where I might start?
> >
> > I found the string '/boot/grub' looking at my own /dev/hda at address
> 0x41c,
> > but I couldn't find anything that looked like a device such as
> (hd0,msdos0)
> > or /dev/sda1 or anything like that.  If anyone here could point me in the
> > right direction, I'd be glad to make this utility.
> >
> > -Jeff
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--20cf3043474897d9f9049b3664d2
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

That looks like exactly what I need, thanks.<br><br><div class=3D"gmail_quo=
te">On Tue, Feb 1, 2011 at 3:33 AM,  <span dir=3D"ltr">&lt;<a href=3D"mailt=
o:hansbkk@gmail.com">hansbkk@gmail.com</a>&gt;</span> wrote:<br><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex;">

google boot-info-script<br>
<div><div></div><div class=3D"h5"><br>
On Tue, Feb 1, 2011 at 9:54 AM, Jeff Tickle &lt;<a href=3D"mailto:jeff@jeff=
tickle.com">jeff@jefftickle.com</a>&gt; wrote:<br>
&gt; Hello GRUB folks,<br>
&gt;<br>
&gt; While trying to figure out a recent failure in the Ubuntu installer on=
 a<br>
&gt; buddy&#39;s computer, I found that it would be useful to have a utilit=
y that<br>
&gt; could look at the MBR of a specified block device, determine if it is<=
br>
&gt; looking at GRUBv1 or GRUBv2 or something else, and tell me where stage=
1<br>
&gt; thinks its stage2 is located, device and path.<br>
&gt;<br>
&gt; Is there already a utility that does this?=A0 I googled a good bit and=
 found<br>
&gt; nothing.=A0 If not, I&#39;m not afraid of playing with a little C and =
looking at<br>
&gt; block devices.=A0 Does anyone have a clue where I might start?<br>
&gt;<br>
&gt; I found the string &#39;/boot/grub&#39; looking at my own /dev/hda at =
address 0x41c,<br>
&gt; but I couldn&#39;t find anything that looked like a device such as (hd=
0,msdos0)<br>
&gt; or /dev/sda1 or anything like that.=A0 If anyone here could point me i=
n the<br>
&gt; right direction, I&#39;d be glad to make this utility.<br>
&gt;<br>
&gt; -Jeff<br>
&gt;<br>
</div></div>&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

--20cf3043474897d9f9049b3664d2--

