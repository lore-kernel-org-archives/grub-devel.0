Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SNojE-00079f-IA
	for mharc-grub-devel@gnu.org; Fri, 27 Apr 2012 13:13:08 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56605)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1SNoj8-000776-DK
	for grub-devel@gnu.org; Fri, 27 Apr 2012 13:13:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1SNoj2-0001xx-7M
	for grub-devel@gnu.org; Fri, 27 Apr 2012 13:13:01 -0400
Received: from mail-pb0-f41.google.com ([209.85.160.41]:65049)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1SNoj1-0001xg-V4
	for grub-devel@gnu.org; Fri, 27 Apr 2012 13:12:56 -0400
Received: by pbcup15 with SMTP id up15so1265044pbc.0
	for <grub-devel@gnu.org>; Fri, 27 Apr 2012 10:12:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	bh=3/hYd1TTfI2m/tvJ723uJg/CR17nE3N9lBIjVpMWLJM=;
	b=LCXU2BMLCtCo24laIV36Y2JRqtGrOkpcLQjr0MSLsXFRxAVh3AxSDpdXo4gEwT22qz
	LGfmSmfKMn2pfGLitCn3g0XqQOKneUTJBpqaWaYyW8Avbj7xbXzrtaZleAO+Ubfd7HnO
	P+/KU2W85muSVGCa6JY88ThWWD3BahVYrH5eeXSliAmr68U5iLwzwjF2mBORsNJNOrxe
	+j2B3AlM2OnoBIQdXPrW8tQFY80FON4sjantOupR6+6SAEBjTg6jx/Td+yMBBBYWqD5h
	mAQJqTVSfbPfMmYelee0A1yiqJ3yoesaMuyAODAWH3uwpJs8GP4gl4pj9eymm/Z+lUd3
	0Ukw==
Received: by 10.68.135.40 with SMTP id pp8mr24720133pbb.13.1335546773785;
	Fri, 27 Apr 2012 10:12:53 -0700 (PDT)
Received: from shiva.selfip.org ([113.21.73.126])
	by mx.google.com with ESMTPS id s7sm6993907pbl.31.2012.04.27.10.12.51
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 27 Apr 2012 10:12:52 -0700 (PDT)
Date: Fri, 27 Apr 2012 22:42:34 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Subject: Re: grub2  loop back is not working
Message-ID: <20120427224234.5abba34d@shiva.selfip.org>
In-Reply-To: <4F9ABAE8.8060709@gmail.com>
References: <20120427202423.1499b925@shiva.selfip.org>
	<4F9ABAE8.8060709@gmail.com>
X-Mailer: Claws Mail 3.8.0 (GTK+ 2.24.10; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.160.41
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
X-List-Received-Date: Fri, 27 Apr 2012 17:13:06 -0000

On Fri, 27 Apr 2012 17:27:36 +0200
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> wrote:

> On 27.04.2012 16:54, J. Bakshi wrote:
> > Dear list,
> >
> > I have upgraded my grub installed in my pendrive from 1.95 to 1.99
> > And now the .iso images are not booting any more. oOne such configurati=
on
> > is
> 1.95 is very old anyway. Also now we're in release process for 2.00 and
> I suggest trying latest HEAD.
> "not booting" is very vague. You have to be way more precise than that

Thanks for your response. As I have mentioned, the problem is with those
having loop as below.

> >
> > `  `  `  `
> >  menuentry "Ubuntu Live 11.10 64bit" {
> >
> > 	set root=3D(hd0,2)
> >         loopback loop (hd0,2)/ubuntu-11.10-desktop-amd64.iso
> >         linux (loop)/casper/vmlinuz boot=3Dcasper iso-scan/filename=3D/=
ubuntu-11.10-desktop-amd64.iso noeject noprompt --
> >         initrd (loop)/casper/initrd.lz
> > }
> >
> > ` ` ` ` `
> >
> > I have found only the entry having loop is causing the problem.
> > How can I use the configuration in grub2 then ?
> >

