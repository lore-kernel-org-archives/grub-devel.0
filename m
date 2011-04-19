Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QC3yw-0005ce-HV
	for mharc-grub-devel@gnu.org; Tue, 19 Apr 2011 02:00:14 -0400
Received: from eggs.gnu.org ([140.186.70.92]:59166)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elhamrastgoo@gmail.com>) id 1QC3yu-0005cV-22
	for grub-devel@gnu.org; Tue, 19 Apr 2011 02:00:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elhamrastgoo@gmail.com>) id 1QC3yt-00076c-1X
	for grub-devel@gnu.org; Tue, 19 Apr 2011 02:00:12 -0400
Received: from mail-vx0-f169.google.com ([209.85.220.169]:33451)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elhamrastgoo@gmail.com>) id 1QC3ys-00076W-VR
	for grub-devel@gnu.org; Tue, 19 Apr 2011 02:00:11 -0400
Received: by vxk20 with SMTP id 20so5447224vxk.0
	for <grub-devel@gnu.org>; Mon, 18 Apr 2011 23:00:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:from:date:message-id:subject:to
	:content-type; bh=ok7ZclFlQtmndcJTxnbm+SDeOpiYObAk/tJiJ7rDSrs=;
	b=TXF37qQhXb5HLC5CioQl35MumY71vj5S/+1waL0ide2/agulhttw9WgwnxR7dalkHl
	2YAO37mWjc1SBnJqdZF0+piXW1wVZFQPDcDSvOpSGfA4TPrAV7P1Sm2/fvTa+bWWSl8q
	8UP7qCo9fWv4wsyxP/xMCR37rPIb7/hmVaIt8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=WIGuvS1L3KKgL7Gg+iNmdHZKLyeCpDQ6KA+SXUkBxi1NxLmNBbkatfU/3aCNLUbYg5
	zAJLS8N+x9WIwVzlRE445ldn1hTLEAfthdOhNv1Iz6/+0NqfA+RBmXD879EubVyR3ja3
	HImg5NoVY2r1YVUaNMMcOtgTh/WhcfVZf8+8A=
Received: by 10.52.70.49 with SMTP id j17mr768736vdu.292.1303192810127; Mon,
	18 Apr 2011 23:00:10 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.52.166.231 with HTTP; Mon, 18 Apr 2011 22:59:50 -0700 (PDT)
From: Elham Rastgoo <elhamrastgoo@gmail.com>
Date: Tue, 19 Apr 2011 06:59:50 +0100
Message-ID: <BANLkTimU75SyjFU_FaWE4iVO0Wn3HnbbJQ@mail.gmail.com>
Subject: How can write the menu grub on the right in arabic language?
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=20cf307f39b48580ff04a13f386a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.220.169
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
X-List-Received-Date: Tue, 19 Apr 2011 06:00:12 -0000

--20cf307f39b48580ff04a13f386a
Content-Type: text/plain; charset=ISO-8859-1

> >  When I write the menu grub in arabic language and move title to  the
> > right
> >    in grub.cfg , it just stays on  the left :(
> >    Whereas I can move english title to the left or right !!!
> >    why??
Easy: you put the spaces before, so they are rendered to the *right* of
the text, not to the left.
as for the theme, I'll retest it. Have you tried with apebox theme?
yes, I have tried apebox theme, it doesn't work too,
I undrestand grub cann't load boot_menu tag, when I remove that from theme,
other tag load correctly!!
why?

-- 
Best Regards
E.R

--20cf307f39b48580ff04a13f386a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br>

&gt; &gt; =A0When I write the menu grub in arabic language and move title t=
o =A0the<br>
&gt; &gt; right<br>
&gt; &gt; =A0 =A0in grub.cfg , it just stays on =A0the left :(<br>
&gt; &gt; =A0 =A0Whereas I can move english title to the left or right !!!<=
br>
&gt; &gt; =A0 =A0why??<br>
Easy: you put the spaces before, so they are rendered to the *right* of<br>
the text, not to the left.<br>
as for the theme, I&#39;ll retest it. Have you tried with apebox theme?<br>
yes, I have tried apebox theme, it doesn&#39;t work too,<br>I undrestand gr=
ub cann&#39;t load boot_menu tag, when I remove that from theme, other tag =
load correctly!!<br>why?=A0 <br clear=3D"all"><br>-- <br><div dir=3D"ltr">B=
est Regards<br>

E.R</div><br>
</div>

--20cf307f39b48580ff04a13f386a--

