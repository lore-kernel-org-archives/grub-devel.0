Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F21UX-0001DH-Sg
	for mharc-grub-devel@gnu.org; Thu, 26 Jan 2006 02:24:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F21UW-0001Cw-7u
	for grub-devel@gnu.org; Thu, 26 Jan 2006 02:24:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F21UV-0001CX-Ak
	for grub-devel@gnu.org; Thu, 26 Jan 2006 02:24:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F21UV-0001CR-7f
	for grub-devel@gnu.org; Thu, 26 Jan 2006 02:24:23 -0500
Received: from [66.249.92.205] (helo=uproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F21S1-000813-Jo
	for grub-devel@gnu.org; Thu, 26 Jan 2006 02:21:49 -0500
Received: by uproxy.gmail.com with SMTP id u2so95796uge
	for <grub-devel@gnu.org>; Wed, 25 Jan 2006 23:21:28 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=i3EM4ahFUiwCAt01wCYxcTmHx06nxvD27iiHsq03UGQuPksaRzhuWTXNlv7M+3h7JgDyl4czO27YqMmWnBjyymORNfqANlSMltLCoaqiYOHvM9HaqOFMray+O4a93g0G07q0GhTF2NsvUFzyOwutAq3nNICNImGEf4to/E5oYVM=
Received: by 10.48.225.3 with SMTP id x3mr138906nfg;
	Wed, 25 Jan 2006 23:21:28 -0800 (PST)
Received: by 10.48.161.6 with HTTP; Wed, 25 Jan 2006 23:21:28 -0800 (PST)
Message-ID: <ef39265d0601252321q2c6c2216sd9b26866b2630e3d@mail.gmail.com>
Date: Thu, 26 Jan 2006 02:21:28 -0500
From: Poe Chen <poe.poechen@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87y814x8dc.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_56618_22360588.1138260088231"
References: <ef39265d0601251348k2c7dd83dub9aa6a5722ccbebd@mail.gmail.com>
	<87y814x8dc.fsf@xs4all.nl>
Subject: Re: Problem installing GRUB2 on a 2.1TB system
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
X-List-Received-Date: Thu, 26 Jan 2006 07:24:24 -0000

------=_Part_56618_22360588.1138260088231
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi, Marco,

Here is the mount output:

[root@colossus ~]# mount
/dev/sda2 on / type ext3 (rw)
none on /proc type proc (rw)
none on /sys type sysfs (rw)
none on /dev/pts type devpts (rw,gid=3D5,mode=3D620)
usbfs on /proc/bus/usb type usbfs (rw)
/dev/sda1 on /boot type ext3 (rw)
none on /dev/shm type tmpfs (rw)
/dev/sda4 on /home type ext3 (rw)
none on /proc/sys/fs/binfmt_misc type binfmt_misc (rw)
sunrpc on /var/lib/nfs/rpc_pipefs type rpc_pipefs (rw)

And you are right about boot sector with EFI GPT.  I'm having a hard time t=
o
get GRUB2 boot even after I install GRUB2 "successfully" on the disk (a
different system though).  If I've ever run parted again, it will recover
the "corrupted" partition table, GRUB2 is gone....

So is there any plan to support EFI in GRUB2 at all?  =3D)

For the time being, I'll keep booting from the floppy then....  =3D)

Thanks a lot,


Poe


On 1/25/06, Marco Gerards <mgerards@xs4all.nl> wrote:
>
> Poe Chen <poe.poechen@gmail.com> writes:
>
> > I'm the same guy who has successfully floppy boot GRUB2 on a 2.1TBsyste=
m.
> > =3D)
> >
> > Here are the problems that I've encountered to get GRUB2 installed onto
> my
> > system running CentOS 4.2 with latest updates.
> >
> > -grub-probefs can't detect the file system on my server.
> >
> > Here are the system info:
> >
> > [root@colossus ~]# df -k
> > Filesystem           1K-blocks      Used Available Use% Mounted on
> > /dev/sda2              4032124   2810480   1016816  74% /
> > /dev/sda1               101086     11576     84291  13% /boot
> > none                    516768         0    516768   0% /dev/shm
> > /dev/sda4            2300710112   1547872 2182292912   1% /home
> >
> > And here is the result:
> >
> > [root@colossus ~]# grub-probefs -v /dev/sda
> > grub-probefs: info: changing current directory to /dev
> > grub-probefs: info: changing current directory to cpu
> > grub-probefs: info: changing current directory to mapper
> > grub-probefs: info: changing current directory to input
> > grub-probefs: info: changing current directory to net
> > grub-probefs: info: changing current directory to shm
> > grub-probefs: info: changing current directory to pts
> > cannot find a GRUB device for /dev/sda.
>
> What kind of filesystem do you use?  Can you show the output of
> `mount'?
>
> Please be *very* careful with installing on GPT.  The only way to use
> GRUB with GPT is by using a floppy.  This is because it does not have
> a bootsector.  The intended way of booting such system is by using
> EFI.  Unfortunately I don't have such system available and GRUB 2 is
> not changed so it can deal with EFI.
>
> Also see my other email regarding this issue:
> http://lists.gnu.org/archive/html/grub-devel/2005-11/msg00163.html
>
> Any ideas and suggestions regarding this problem are welcome.  I
> expect more people will run into this problem.
>
> Thanks,
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_56618_22360588.1138260088231
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi, Marco,<br><br>Here is the mount output:<br><br>[root@colossus ~]# mount=
<br>/dev/sda2 on / type ext3 (rw)<br>none on /proc type proc (rw)<br>none o=
n /sys type sysfs (rw)<br>none on /dev/pts type devpts (rw,gid=3D5,mode=3D6=
20)
<br>usbfs on /proc/bus/usb type usbfs (rw)<br>/dev/sda1 on /boot type ext3 =
(rw)<br>none on /dev/shm type tmpfs (rw)<br>/dev/sda4 on /home type ext3 (r=
w)<br>none on /proc/sys/fs/binfmt_misc type binfmt_misc (rw)<br>sunrpc on /=
var/lib/nfs/rpc_pipefs type rpc_pipefs (rw)
<br><br>And you are right about boot sector with EFI GPT.&nbsp; I'm having =
a hard time to get GRUB2 boot even after I install GRUB2 &quot;successfully=
&quot; on the disk (a different system though).&nbsp; If I've ever run part=
ed again, it will recover the &quot;corrupted&quot; partition table, GRUB2 =
is gone....
<br><br>So is there any plan to support EFI in GRUB2 at all?&nbsp; =3D)<br>=
<br>For the time being, I'll keep booting from the floppy then....&nbsp; =
=3D)<br><br>Thanks a lot,<br><br><br>Poe<br><br><br><div><span class=3D"gma=
il_quote">On 1/25/06,=20
<b class=3D"gmail_sendername">Marco Gerards</b> &lt;<a href=3D"mailto:mgera=
rds@xs4all.nl">mgerards@xs4all.nl</a>&gt; wrote:</span><blockquote class=3D=
"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0=
pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Poe Chen &lt;<a href=3D"mailto:poe.poechen@gmail.com">poe.poechen@gmail.com=
</a>&gt; writes:<br><br>&gt; I'm the same guy who has successfully floppy b=
oot GRUB2 on a 2.1TB system.<br>&gt; =3D)<br>&gt;<br>&gt; Here are the prob=
lems that I've encountered to get GRUB2 installed onto my
<br>&gt; system running CentOS 4.2 with latest updates.<br>&gt;<br>&gt; -gr=
ub-probefs can't detect the file system on my server.<br>&gt;<br>&gt; Here =
are the system info:<br>&gt;<br>&gt; [root@colossus ~]# df -k<br>&gt; Files=
ystem&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1K-blocks=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Used Available Use% Mounted on
<br>&gt; /dev/sda2&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;4032124&nbsp;&nbsp; 2810480&nbsp;&nbsp; 1016816&=
nbsp;&nbsp;74% /<br>&gt; /dev/sda1&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 101086&nbsp;&nbsp;&nbsp;&nbsp; =
11576&nbsp;&nbsp;&nbsp;&nbsp; 84291&nbsp;&nbsp;13% /boot<br>&gt; none&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;516768&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;516768&nbsp;&nbsp; 0% /dev/shm<=
br>&gt; /dev/sda4&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;2300710112&nbsp;&nbsp; 1547872 2182292912&nbsp;&nbsp; 1% /hom=
e
<br>&gt;<br>&gt; And here is the result:<br>&gt;<br>&gt; [root@colossus ~]#=
 grub-probefs -v /dev/sda<br>&gt; grub-probefs: info: changing current dire=
ctory to /dev<br>&gt; grub-probefs: info: changing current directory to cpu
<br>&gt; grub-probefs: info: changing current directory to mapper<br>&gt; g=
rub-probefs: info: changing current directory to input<br>&gt; grub-probefs=
: info: changing current directory to net<br>&gt; grub-probefs: info: chang=
ing current directory to shm
<br>&gt; grub-probefs: info: changing current directory to pts<br>&gt; cann=
ot find a GRUB device for /dev/sda.<br><br>What kind of filesystem do you u=
se?&nbsp;&nbsp;Can you show the output of<br>`mount'?<br><br>Please be *ver=
y* careful with installing on GPT.&nbsp;&nbsp;The only way to use
<br>GRUB with GPT is by using a floppy.&nbsp;&nbsp;This is because it does =
not have<br>a bootsector.&nbsp;&nbsp;The intended way of booting such syste=
m is by using<br>EFI.&nbsp;&nbsp;Unfortunately I don't have such system ava=
ilable and GRUB 2 is<br>not changed so it can deal with EFI.
<br><br>Also see my other email regarding this issue:<br><a href=3D"http://=
lists.gnu.org/archive/html/grub-devel/2005-11/msg00163.html">http://lists.g=
nu.org/archive/html/grub-devel/2005-11/msg00163.html</a><br><br>Any ideas a=
nd suggestions regarding this problem are welcome.&nbsp;&nbsp;I
<br>expect more people will run into this problem.<br><br>Thanks,<br>Marco<=
br><br><br><br>_______________________________________________<br>Grub-deve=
l mailing list<br><a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org
</a><br><a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel">http:/=
/lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote></div><br>

------=_Part_56618_22360588.1138260088231--


