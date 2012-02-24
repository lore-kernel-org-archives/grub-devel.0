Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S12SM-0001On-2h
	for mharc-grub-devel@gnu.org; Fri, 24 Feb 2012 16:13:34 -0500
Received: from eggs.gnu.org ([208.118.235.92]:56054)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <venkivoice@gmail.com>) id 1S12SJ-0001Mh-9n
	for grub-devel@gnu.org; Fri, 24 Feb 2012 16:13:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <venkivoice@gmail.com>) id 1S12SI-0004G2-3Y
	for grub-devel@gnu.org; Fri, 24 Feb 2012 16:13:31 -0500
Received: from mail-we0-f169.google.com ([74.125.82.169]:51753)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <venkivoice@gmail.com>) id 1S12SH-0004Fy-Sr
	for grub-devel@gnu.org; Fri, 24 Feb 2012 16:13:30 -0500
Received: by wera13 with SMTP id a13so2233524wer.0
	for <grub-devel@gnu.org>; Fri, 24 Feb 2012 13:13:28 -0800 (PST)
Received-SPF: pass (google.com: domain of venkivoice@gmail.com designates
	10.180.96.8 as permitted sender) client-ip=10.180.96.8; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of venkivoice@gmail.com
	designates 10.180.96.8 as permitted sender)
	smtp.mail=venkivoice@gmail.com;
	dkim=pass header.i=venkivoice@gmail.com
Received: from mr.google.com ([10.180.96.8])
	by 10.180.96.8 with SMTP id do8mr8656793wib.21.1330118008557 (num_hops
	= 1); Fri, 24 Feb 2012 13:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=rJRYkRbDLzBdZ8Y19H+1gwwG6LaD+56K61oj8lsEsAs=;
	b=BMGHDch/xGnJuJVW6h3lxRzbZs0bhiSYqteTP5VcILMBLvJfZR6APy8fB6jJ4RZ3sl
	RJ0OjO7SQWSupzE/Z2v33BKBVgjd8rTLmZzaM65IBmkPXDpVxxHrKtpPOv19mLZBBm5/
	rEL/mNOsdIc895oyIBT4voHpU76/5Qc4JFWlE=
Received: by 10.180.96.8 with SMTP id do8mr6901779wib.21.1330118008340; Fri,
	24 Feb 2012 13:13:28 -0800 (PST)
MIME-Version: 1.0
Received: by 10.216.39.65 with HTTP; Fri, 24 Feb 2012 13:13:08 -0800 (PST)
From: venkat raman <venkivoice@gmail.com>
Date: Sat, 25 Feb 2012 02:43:08 +0530
Message-ID: <CAGghiOJNp=6cHA5KHpwCZkb4n2F15kgKUtDTDjAiUT1nA0BgVw@mail.gmail.com>
Subject: Help needed with Grub2 customization
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=f46d0444813b6580a304b9bc3baa
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Fri, 24 Feb 2012 21:13:32 -0000

--f46d0444813b6580a304b9bc3baa
Content-Type: text/plain; charset=ISO-8859-1

Hi All,

I need help in achieving below task.

"I have to configure grub that it would check for a file in windows boot
partition during boot. If the file is there it has to boot into linux else
it has to boot into windows. I also need to keymap a fnkey for booting into
Linux even the file is not there in the windows partition."

If I have not explained my requirement I can explain it in more detail.

Any help would be much appreciated.

Cheers,

Venkat
http://brainreaders.blogspot.com/

--f46d0444813b6580a304b9bc3baa
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi All,<br><br>I need help in achieving below task.<br><br>&quot;I have to =
configure grub that it would check for a file in windows boot partition dur=
ing boot. If the file is there it has to boot into linux else it has to boo=
t into windows. I also need to keymap a fnkey for booting into Linux even t=
he file is not there in the windows partition.&quot;<br>

<br>If I have not explained my requirement I can explain it in more detail.=
<br><br>Any help would be much appreciated.<br><br clear=3D"all">Cheers,<br=
><br>Venkat<br><a href=3D"http://brainreaders.blogspot.com/">http://brainre=
aders.blogspot.com/</a><br>

<br>

--f46d0444813b6580a304b9bc3baa--

