Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RylPX-0001fk-JR
	for mharc-grub-devel@gnu.org; Sat, 18 Feb 2012 09:37:15 -0500
Received: from eggs.gnu.org ([140.186.70.92]:35913)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arbiel.perlacremaz@gmail.com>) id 1RyJU4-0005RA-0U
	for grub-devel@gnu.org; Fri, 17 Feb 2012 03:48:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arbiel.perlacremaz@gmail.com>) id 1RyJTy-0002Zy-CX
	for grub-devel@gnu.org; Fri, 17 Feb 2012 03:48:03 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:38127)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arbiel.perlacremaz@gmail.com>) id 1RyJTy-0002Zs-7y
	for grub-devel@gnu.org; Fri, 17 Feb 2012 03:47:58 -0500
Received: by obbta7 with SMTP id ta7so5062852obb.0
	for <grub-devel@gnu.org>; Fri, 17 Feb 2012 00:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=ld61HB8rGClDTYzyfSl37hYIpMW0rt/+CcolgIW9kYw=;
	b=Z6zbzNXqk7D6uvzSguybCTlFKhggbdyf0TmjGet3ePKaDHxFxbn8RHQ0Bf3L5fay4B
	e/4k5zLAWeMv+bCFDo+3w6UjYF79SRfBKAMMcBMN6zFdrUc0Uzo1r3xjFuuHHoOUFBot
	SSd1cnp4gFxH5yoB2iGCEuS1RhvGMFxYMzvcs=
MIME-Version: 1.0
Received: by 10.60.30.99 with SMTP id r3mr2302878oeh.73.1329468477297; Fri, 17
	Feb 2012 00:47:57 -0800 (PST)
Received: by 10.182.133.105 with HTTP; Fri, 17 Feb 2012 00:47:57 -0800 (PST)
Date: Fri, 17 Feb 2012 09:47:57 +0100
Message-ID: <CAM7r_M4udkr8DZrPQKQNOPz4JTnNYh2AC3NDD2RP3GmxnccqUA@mail.gmail.com>
Subject: Unhidding the partition to boot
From: Arbiel Perlacremaz <arbiel.perlacremaz@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=e89a8ff1c60e5453b404b9250090
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
X-Mailman-Approved-At: Sat, 18 Feb 2012 09:37:13 -0500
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
X-List-Received-Date: Fri, 17 Feb 2012 08:48:11 -0000

--e89a8ff1c60e5453b404b9250090
Content-Type: text/plain; charset=ISO-8859-1

Hi

When a Windows partition is hidden, it turns out that trying to boot it
will fail. This is apparently the case for Windows 7 as well as Windows XP.

The hiding of the partition may result from a blunder of the user. However,
this blunder can easily get fixed by the insertion of the command

parttool ${root} hidden-

between the search and the linux command of the menuentry

I run a test, and it works perfectly.

Can somebody update the /etc/grub.d/30_os-prober to distribute this
modification.

Thanks

Arbiel

--e89a8ff1c60e5453b404b9250090
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi<br><br>When a Windows partition is hidden, it turns out that trying to b=
oot it will fail. This is apparently the case for Windows 7 as well as Wind=
ows XP. <br><br>The hiding of the partition may result from a blunder of th=
e user. However, this blunder can easily get fixed by the insertion of the =
command<br>
<br>parttool ${root} hidden-<br><br>between the search and the linux comman=
d of the menuentry<br><br>I run a test, and it works perfectly.<br><br>Can =
somebody update the /etc/grub.d/30_os-prober to distribute this modificatio=
n.<br>
<br>Thanks<br><br>Arbiel<br>

--e89a8ff1c60e5453b404b9250090--

