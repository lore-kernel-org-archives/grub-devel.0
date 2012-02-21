Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RzluN-0004BQ-Ra
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 04:21:15 -0500
Received: from eggs.gnu.org ([140.186.70.92]:54352)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dce.pulkit@gmail.com>) id 1RzluF-0003ns-PT
	for grub-devel@gnu.org; Tue, 21 Feb 2012 04:21:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dce.pulkit@gmail.com>) id 1Rzlu9-0007SE-RH
	for grub-devel@gnu.org; Tue, 21 Feb 2012 04:21:07 -0500
Received: from mail-vx0-f169.google.com ([209.85.220.169]:34946)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dce.pulkit@gmail.com>) id 1Rzlu9-0007S1-Ii
	for grub-devel@gnu.org; Tue, 21 Feb 2012 04:21:01 -0500
Received: by vcbf13 with SMTP id f13so5124167vcb.0
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 01:21:00 -0800 (PST)
Received-SPF: pass (google.com: domain of dce.pulkit@gmail.com designates
	10.52.26.206 as permitted sender) client-ip=10.52.26.206; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of dce.pulkit@gmail.com
	designates 10.52.26.206 as permitted sender)
	smtp.mail=dce.pulkit@gmail.com;
	dkim=pass header.i=dce.pulkit@gmail.com
Received: from mr.google.com ([10.52.26.206])
	by 10.52.26.206 with SMTP id n14mr12690392vdg.51.1329816060302
	(num_hops = 1); Tue, 21 Feb 2012 01:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=ViZYU+mUenQkm0JqYzix3NvAjfKZbTaBrOiQQKhpHmI=;
	b=d+1fosCkDbz7zF3vNmX0fkCMNxf4GoeLUbtfvlk39N97llQro5Ucjz+YR0jm4b847e
	4I0kLo5S4wT/tCIRCR+8wAmXauWzKXMnbnfnK3PtD9uY/614qyvxjZyHUW6FEDM5wk+V
	LQAK66aT30EBrZCJX6aU2dyTpYaWTETtL7Cfo=
MIME-Version: 1.0
Received: by 10.52.26.206 with SMTP id n14mr10305013vdg.51.1329816060264; Tue,
	21 Feb 2012 01:21:00 -0800 (PST)
Received: by 10.220.193.201 with HTTP; Tue, 21 Feb 2012 01:21:00 -0800 (PST)
Date: Tue, 21 Feb 2012 14:51:00 +0530
Message-ID: <CAFQe7dMru2oULh+1hvgEtKjyjNzaJm9UA4yeQmDKCE7+evifHg@mail.gmail.com>
Subject: grub-0.97 reboot
From: pulkit <dce.pulkit@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=20cf3079bd4ee380d604b975ed06
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.220.169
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
X-List-Received-Date: Tue, 21 Feb 2012 09:21:14 -0000

--20cf3079bd4ee380d604b975ed06
Content-Type: text/plain; charset=ISO-8859-1

Hi all,

I want to add a small feature to the grub-0.97.
my disk partition layout is
1)partition1-Main kernel(A) and rootfs image(A)
2)partition2-Recovery kernel(B) and rootfs(B).

I have made two entry for these in menu.lst with default set to 0 i.e
always execute the main kernel.
I am checking sha1 of the kernel during boot time and in case of sha1
mismatch i want to boot with the
second recovery kernel and do firmware recovery.

My sha1 is working fine but i am not able to boot with the second kernel
during sha1 mismatch.

Earlier i thought to edit the configuration file(menu.lst) in case of sha1
mismatch and use grub_reboot.
But  no write support is there for ext in grub-0.97.
So I am looking for another methods

Regards
Pulkit

--20cf3079bd4ee380d604b975ed06
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div>Hi all,<br></div><div><br></div><div>I want to add a small feature to =
the grub-0.97.</div><div>my disk partition layout is</div><div>1)partition1=
-Main kernel(A) and rootfs image(A)</div><div>2)partition2-Recovery kernel(=
B) and rootfs(B).</div>
<div><br></div><div>I have made two entry for these in menu.lst with defaul=
t set to 0 i.e always execute the main kernel.</div><div>I am checking sha1=
 of the kernel during boot time and in case of sha1 mismatch i want to boot=
 with the</div>
<div>second recovery kernel and do firmware recovery.</div><div><br></div><=
div>My sha1 is working fine but i am not able to boot with the second kerne=
l during sha1 mismatch.</div><div><br></div><div>Earlier i thought to edit =
the configuration file(menu.lst) in case of sha1 mismatch and use grub_rebo=
ot.</div>
<div>But =A0no write support is there for ext in grub-0.97.</div><div>So I =
am looking for another methods</div><div><br></div><div>Regards</div><div>P=
ulkit</div><div><br></div><div>=A0</div><div><br></div>

--20cf3079bd4ee380d604b975ed06--

