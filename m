Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QApCI-0001E5-Pv
	for mharc-grub-devel@gnu.org; Fri, 15 Apr 2011 16:00:54 -0400
Received: from eggs.gnu.org ([140.186.70.92]:46897)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <schauba@g.clemson.edu>) id 1QApCD-0001Cx-VL
	for grub-devel@gnu.org; Fri, 15 Apr 2011 16:00:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <schauba@g.clemson.edu>) id 1QApCA-0001Uw-70
	for grub-devel@gnu.org; Fri, 15 Apr 2011 16:00:49 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:62214)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <schauba@g.clemson.edu>) id 1QApCA-0001Uo-44
	for grub-devel@gnu.org; Fri, 15 Apr 2011 16:00:46 -0400
Received: by iwg8 with SMTP id 8so3512829iwg.0
	for <grub-devel@gnu.org>; Fri, 15 Apr 2011 13:00:45 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.231.117.93 with SMTP id p29mr1982392ibq.126.1302897643582;
	Fri, 15 Apr 2011 13:00:43 -0700 (PDT)
Sender: schauba@g.clemson.edu
Received: by 10.231.37.6 with HTTP; Fri, 15 Apr 2011 13:00:43 -0700 (PDT)
In-Reply-To: <20110415194151.GP343@caffeine.csclub.uwaterloo.ca>
References: <BANLkTin7C4gkc5wEbGY9NQDCxP2B_KHjYQ@mail.gmail.com>
	<20110415194151.GP343@caffeine.csclub.uwaterloo.ca>
Date: Fri, 15 Apr 2011 16:00:43 -0400
X-Google-Sender-Auth: hdLCctfR3HmuzjC-MTw1M6Wy-cA
Message-ID: <BANLkTinOfjvZQHcN8BViXtq=OpUHp_pvcw@mail.gmail.com>
Subject: Re: Make grub treat a virtual hard disk as a physical hard disk
From: Swapnesh Chaubal <schauba@clemson.edu>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0050450158ff3976c504a0fa7fd6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
Cc: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Apr 2011 20:00:53 -0000

--0050450158ff3976c504a0fa7fd6
Content-Type: text/plain; charset=ISO-8859-1

Thank you for the quick reply Len, but it raised more questions in my mind
than it answered.

As for why I am doing this, it is a project that I am working on. I need to
boot physical machines using virtual images via network. One use of the
project is to keep each file systems as a single file on the server and
booting from there. The physical machine will be dummy terminal with nothing
much on it.

Booting the physical machine is only part of the bigger problem which is to
boot it via a network.

Thanks,
Swapnesh

On Fri, Apr 15, 2011 at 3:41 PM, Lennart Sorensen <
lsorense@csclub.uwaterloo.ca> wrote:

> On Fri, Apr 15, 2011 at 03:37:32PM -0400, Swapnesh Chaubal wrote:
> > I am working on booting a physical machine using VHD files (regarding
> which
> > I have not accomplished much) and I believe one way to go about it would
> be
> > to make grub treat a virtual hard disk as physical hard disk. This way,
> the
> > physical machine does not need to know what it is booting from and the
> rest
> > of the booting and running should proceed as it normally does.
> >
> > Is there any way to achieve this?
>
> And who is going to map the VHD file to the physical disk for the system
> running from the VHD file?
>
> You probably could convince grub to read a filesystem, find a vhd file,
> teach grub how to parse it and figure out how to find the right offsets
> in it to read its filesystem and find the kernel to boot that way, but
> you still have the larger problem of then making that kernel work with
> a VHD file rather than direct hardware access (in fact it would have to
> do both.  Read the physical device and filesystem to get at the vhd and
> read that).
>
> I really have to wonder what the point of the exercise is?
>
> --
> Len Sorensen
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--0050450158ff3976c504a0fa7fd6
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Thank you for the quick reply Len, but it raised more questions in my mind =
than it answered.<br><br>As for why I am doing this, it is a project that I=
 am working on. I need to boot physical machines using virtual images via n=
etwork. One use of the project is to keep each file systems as a single fil=
e on the server and booting from there. The physical machine will be dummy =
terminal with nothing much on it.<br>
<br>Booting the physical machine is only part of the bigger problem which i=
s to boot it via a network. <br><br>Thanks,<br>Swapnesh<br><br><div class=
=3D"gmail_quote">On Fri, Apr 15, 2011 at 3:41 PM, Lennart Sorensen <span di=
r=3D"ltr">&lt;<a href=3D"mailto:lsorense@csclub.uwaterloo.ca">lsorense@cscl=
ub.uwaterloo.ca</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; borde=
r-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;"><div><div></div><=
div class=3D"h5">On Fri, Apr 15, 2011 at 03:37:32PM -0400, Swapnesh Chaubal=
 wrote:<br>

&gt; I am working on booting a physical machine using VHD files (regarding =
which<br>
&gt; I have not accomplished much) and I believe one way to go about it wou=
ld be<br>
&gt; to make grub treat a virtual hard disk as physical hard disk. This way=
, the<br>
&gt; physical machine does not need to know what it is booting from and the=
 rest<br>
&gt; of the booting and running should proceed as it normally does.<br>
&gt;<br>
&gt; Is there any way to achieve this?<br>
<br>
</div></div>And who is going to map the VHD file to the physical disk for t=
he system<br>
running from the VHD file?<br>
<br>
You probably could convince grub to read a filesystem, find a vhd file,<br>
teach grub how to parse it and figure out how to find the right offsets<br>
in it to read its filesystem and find the kernel to boot that way, but<br>
you still have the larger problem of then making that kernel work with<br>
a VHD file rather than direct hardware access (in fact it would have to<br>
do both. =A0Read the physical device and filesystem to get at the vhd and<b=
r>
read that).<br>
<br>
I really have to wonder what the point of the exercise is?<br>
<font color=3D"#888888"><br>
--<br>
Len Sorensen<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></blockquote></div><br>

--0050450158ff3976c504a0fa7fd6--

