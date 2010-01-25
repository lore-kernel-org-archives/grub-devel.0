Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZOtw-0000dD-UQ
	for mharc-grub-devel@gnu.org; Mon, 25 Jan 2010 08:22:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZOtu-0000cj-ME
	for grub-devel@gnu.org; Mon, 25 Jan 2010 08:22:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZOtq-0000aN-AV
	for grub-devel@gnu.org; Mon, 25 Jan 2010 08:22:42 -0500
Received: from [199.232.76.173] (port=42819 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZOtq-0000aH-1Z
	for grub-devel@gnu.org; Mon, 25 Jan 2010 08:22:38 -0500
Received: from mail-bw0-f219.google.com ([209.85.218.219]:33330)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <skodabenz@gmail.com>) id 1NZOtp-0003OJ-Aa
	for grub-devel@gnu.org; Mon, 25 Jan 2010 08:22:37 -0500
Received: by bwz19 with SMTP id 19so2682686bwz.8
	for <grub-devel@gnu.org>; Mon, 25 Jan 2010 05:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:from:date:message-id
	:subject:to:content-type;
	bh=6MHNrfNOnzhoUclieIufvEjwLQs+HTDiKtjkxmIwdBM=;
	b=pZ67LOC1WOnjDDq+zoD0jTDPjsOpthdB5eAEpjbU+2GOAu76XhBgXAGvX4cx4ypjbF
	GBOw2IcQzVu5fsGWUT+GtK+PwNASF6ZH7Fz/Epf6qBTlYZZbpAuelPpnjHMerjAtH7Kr
	Gvi5Ypv1ZhoK0I5lQldwjHuE1UzCbLIi0ZIWA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=wlY7j1uGGuB7L8CaoRqNOU9ATvmPW4s3rzaPnL2W8S3hOyttvlQLS8Fh1X5Ie67dn9
	78lDFCzrTruA70iR9pOWoUnEXysO0+s5wMqR4/gxdjy5uJQvBGJzMf0E5GgtJTOLy38C
	apfam8ASzR/OEgAc+EHW2LTO1+2JwTfbaba3s=
MIME-Version: 1.0
Received: by 10.204.34.143 with SMTP id l15mr398539bkd.169.1264425756139; Mon, 
	25 Jan 2010 05:22:36 -0800 (PST)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Mon, 25 Jan 2010 18:52:16 +0530
Message-ID: <3c6a49541001250522m3ae8370fp6efaf8cba788a59e@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=000325555b560a21ac047dfd10c6
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Changes in GRUB help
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
X-List-Received-Date: Mon, 25 Jan 2010 13:22:42 -0000

--000325555b560a21ac047dfd10c6
Content-Type: text/plain; charset=UTF-8

>
> Date: Mon, 25 Jan 2010 09:08:45 +0100
> From: Robert Millan <rmh@aybabtu.com>
> Subject: Re: Changes in GRUB help
> To: The development of GNU GRUB <grub-devel@gnu.org>
> Message-ID: <20100125080845.GI13584@thorin>
> Content-Type: text/plain; charset=us-ascii
>
> On Sun, Jan 24, 2010 at 11:15:11PM +0530, KESHAV P.R. wrote:
> > * Add support for Fedora's initramfs (semi-patch attached) - name like
> > initramfs-2.6.31.9-174.fc12.x86_64.img .
>
> Your patch looks like it ought to work;  have you tested it?
>
> > Please document grub-extras in grub.enbug.org website.
>
> You can do that if you like; it's a wiki.
>
> --
> Robert Millan
>

Yes, the patch definitely works. It is part of Fedora's GRUB2 src-rpm
package. But I changed the 10_linux.in file manually before compiling grub2.
The strange thing is that even without any initrd line in the menuentry, the
Fedora system boots successfully (my guess is that the Fedora's kernel
searches for its compatible initramfs file without relying on grub or
grub2).

As for documenting grub-extras, I don't know how to use a wiki . Also please
change the behavior of the "help" command as soon as possible. Thank you.

--000325555b560a21ac047dfd10c6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margi=
n: 0pt 0pt 0pt 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-le=
ft: 1ex;">
Date: Mon, 25 Jan 2010 09:08:45 +0100<br>
From: Robert Millan &lt;<a href=3D"mailto:rmh@aybabtu.com">rmh@aybabtu.com<=
/a>&gt;<br>
Subject: Re: Changes in GRUB help<br>
To: The development of GNU GRUB &lt;<a href=3D"mailto:grub-devel@gnu.org">g=
rub-devel@gnu.org</a>&gt;<br>
Message-ID: &lt;20100125080845.GI13584@thorin&gt;<br>
Content-Type: text/plain; charset=3Dus-ascii<br>
<br>
On Sun, Jan 24, 2010 at 11:15:11PM +0530, KESHAV P.R. wrote:<br>
&gt; * Add support for Fedora&#39;s initramfs (semi-patch attached) - name =
like<br>
&gt; initramfs-2.6.31.9-174.fc12.x86_64.img .<br>
<br>
Your patch looks like it ought to work; =C2=A0have you tested it?<br>
<br>
&gt; Please document grub-extras in <a href=3D"http://grub.enbug.org" targe=
t=3D"_blank">grub.enbug.org</a> website.<br>
<br>
You can do that if you like; it&#39;s a wiki.<br>
<br>
--<br>
Robert Millan<br></blockquote><div><br>Yes, the patch definitely works. It =
is part of Fedora&#39;s GRUB2 src-rpm package. But I changed the <a href=3D=
"http://10_linux.in">10_linux.in</a> file manually before compiling grub2. =
The strange thing is that even without any initrd line in the menuentry, th=
e Fedora system boots successfully (my guess is that the Fedora&#39;s kerne=
l searches for its compatible initramfs file without relying on grub or gru=
b2). <br>

</div></div><br>As for documenting grub-extras, I don&#39;t know how to use=
 a wiki . Also please change the behavior of the &quot;help&quot; command a=
s soon as possible. Thank you.<br>

--000325555b560a21ac047dfd10c6--


