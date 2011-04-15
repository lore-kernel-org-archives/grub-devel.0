Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QAopl-0006qC-B9
	for mharc-grub-devel@gnu.org; Fri, 15 Apr 2011 15:37:37 -0400
Received: from eggs.gnu.org ([140.186.70.92]:38814)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <schauba@g.clemson.edu>) id 1QAopj-0006oz-97
	for grub-devel@gnu.org; Fri, 15 Apr 2011 15:37:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <schauba@g.clemson.edu>) id 1QAopi-0005ii-Ch
	for grub-devel@gnu.org; Fri, 15 Apr 2011 15:37:35 -0400
Received: from mail-yx0-f169.google.com ([209.85.213.169]:48231)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <schauba@g.clemson.edu>) id 1QAopi-0005ie-AO
	for grub-devel@gnu.org; Fri, 15 Apr 2011 15:37:34 -0400
Received: by yxt33 with SMTP id 33so1615771yxt.0
	for <grub-devel@gnu.org>; Fri, 15 Apr 2011 12:37:33 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.42.97.194 with SMTP id p2mr2794267icn.121.1302896252996; Fri,
	15 Apr 2011 12:37:32 -0700 (PDT)
Sender: schauba@g.clemson.edu
Received: by 10.231.37.6 with HTTP; Fri, 15 Apr 2011 12:37:32 -0700 (PDT)
Date: Fri, 15 Apr 2011 15:37:32 -0400
X-Google-Sender-Auth: d3O1PzcnGB7wH_xeY-TurOonVGc
Message-ID: <BANLkTin7C4gkc5wEbGY9NQDCxP2B_KHjYQ@mail.gmail.com>
Subject: Make grub treat a virtual hard disk as a physical hard disk
From: Swapnesh Chaubal <schauba@clemson.edu>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=20cf303bf94e56ccb304a0fa2cb7
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.213.169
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
X-List-Received-Date: Fri, 15 Apr 2011 19:37:36 -0000

--20cf303bf94e56ccb304a0fa2cb7
Content-Type: text/plain; charset=ISO-8859-1

Hey,

I am working on booting a physical machine using VHD files (regarding which
I have not accomplished much) and I believe one way to go about it would be
to make grub treat a virtual hard disk as physical hard disk. This way, the
physical machine does not need to know what it is booting from and the rest
of the booting and running should proceed as it normally does.

Is there any way to achieve this?

Thanks and Regards,
Swapnesh

--20cf303bf94e56ccb304a0fa2cb7
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hey,<br><br>I am working on booting a physical machine using VHD files (reg=
arding which I have not accomplished much) and I believe one way to go abou=
t it would be to make grub treat a virtual hard disk as physical hard disk.=
 This way, the physical machine does not need to know what it is booting fr=
om and the rest of the booting and running should proceed as it normally do=
es.<br>
<br>Is there any way to achieve this?<br><br>Thanks and Regards,<br>Swapnes=
h<br>

--20cf303bf94e56ccb304a0fa2cb7--

