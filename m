Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HkpUj-0000oc-0I
	for mharc-grub-devel@gnu.org; Sun, 06 May 2007 18:46:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HkpUh-0000o2-3F
	for grub-devel@gnu.org; Sun, 06 May 2007 18:46:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HkpUf-0000m7-Hk
	for grub-devel@gnu.org; Sun, 06 May 2007 18:46:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HkpUf-0000lo-0c
	for grub-devel@gnu.org; Sun, 06 May 2007 18:46:17 -0400
Received: from wx-out-0506.google.com ([66.249.82.227])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <dustinharriman@gmail.com>) id 1HkpNk-0005EQ-5s
	for grub-devel@gnu.org; Sun, 06 May 2007 18:39:08 -0400
Received: by wx-out-0506.google.com with SMTP id s17so1295616wxc
	for <grub-devel@gnu.org>; Sun, 06 May 2007 15:39:07 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=FE/8940f86jcpkFGqzbfDciGZ+BoOYIcqRtqwxTzkcw8o8bklz0iUGh48TRUsrhlYPPsA8uXKYUqjqBr5mlvORKzMXlGVvBPQEvN4/4/9vscRcaxYRun5Ej54sRi3Mli1/wg/3pUQuoE2+Bajdjh/Cs5DuyA1H323vh+kf4ZKRg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=ggiTHTMU6TK8h07mCkevp9IK2UsxwTmXNa58OcUgMtPuplT7Vd0GK3JnQVWOe06vcrAXgaOtxWnIzrGKkrzn0/GE3xPZC5gr2APfUi79QTpsV3ZXAXte/u5dV9wPC4FV4tXz5qubtcOGNjzedV/BNNYuno/jrNDZAoqeuQrai3s=
Received: by 10.70.57.2 with SMTP id f2mr9746552wxa.1178491147583;
	Sun, 06 May 2007 15:39:07 -0700 (PDT)
Received: by 10.70.57.20 with HTTP; Sun, 6 May 2007 15:39:07 -0700 (PDT)
Message-ID: <8f1791d20705061539s71ece81dj84919b6c92b75216@mail.gmail.com>
Date: Sun, 6 May 2007 15:39:07 -0700
From: "Dustin Harriman" <dustinharriman@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Feature Request: menu.lst should be split into smaller conf files
	for the convenience and safety of distro-specific kernel
	package maintainers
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
X-List-Received-Date: Sun, 06 May 2007 22:46:19 -0000

Hello,

I use Ubuntu Linux 6.10, which comes with grub.  The majority of all
grub users probably have a very similar setup, what with Ubuntu being
the most commonly installed Linux, yadda yadda.

I recently installed a newer version of the linux kernel as a routine
security update, using their extremely convenient "update notifier".
After the new kernel was installed, menu.lst got updated badly (as
part of that software package installation), leaving my system
unbootable.

I had to use a rescue CD and repair the menu.lst by hand.  The problem
was all the devices in all sections for each kernel were changed to be
the wrong boot device, ie. /dev/hda1 instead of /dev/hda3, and hd(0,0)
instead of hd(0,2).

How many newbies out there are smart enough to boot from a rescue CD
and repair a damaged menu.lst by hand, knowing about devices and the
grub syntax for addressing them, such as "hd(0,0)"?  I would argue
very few.  At that point it's probably time for many of them to freak
out, cry and re-install Windows.

I thought to myself: that problem shouldn't have happened.  If
anything, only one kernel should have gotten screwed up (ie. the newly
installed one), not all of the previously existing ones as well.

Now admittedly, that was Ubuntu's fault for somehow mistaking what my
boot device was, but grub could have minimized the damage with a more
software packager-friendly format.  I think grub should have a design
that insulates from such problems.

Could menu.lst please be separated into several smaller config files,
like Apache does?  Note how Apache's httpd.conf used to be huge and
very unwieldly, but now they have many smaller configs, which are put
in separate files in /etc/apache/conf.d/?  Each of these smaller,
separate configs makes it very easy and clean for package maintainers
to add and remove what they need for Apache to support them.

For example, if I install an Apache-based program like, say
PHPMyAdmin, it creates a new file in /etc/apache/conf.d specific to
PHPMyAdmin, and does not touch httpd.conf, which avoids potential
munging of the customizations I've done in httpd.conf.

In the same way, when I install a new linux kernel like in the example
above, I think it should create a new file, in, say, /boot/grub/conf.d
with the grub configs just for that new kernel, leaving other files
(and other kernel configs) alone, especially the menu.lst.

menu.lst should only contain preference-related stuff like what splash
screen to use, the delay to wait, etc.  Then in a separate directory,
each small conf file has one version of a linux kernel on one
partition (plus the alternative to boot that kernel in single user
mode).  Then when a new kernel gets installed, that's a new, separate
conf file.  The option to boot to windows or into memtest86 would each
also be a separate conf file.

This way any new software package I install that needs to change a
grub configuration just brainlessly plops a small file into the right
directory (which the end user is not supposed to edit), rather than
carefully and automagically trying to edit menu.lst and not screw up
any customizations done there by the end user.  Removal of that
software package is just as easy and clean, the small file is just
deleted again: there are no customizations that are in danger of being
lost, as they live in menu.lst.  And no danger of hurting the other
kernel configs.

Please help the newbies out there who can't recover from this disaster
like I was able to.  Remember, if a newbie can't boot at all, that's a
big blocker for them.  Please don't leave it to each distro to figure
out how to safely edit menu.lst and not damage end user
customizations, when grub could make it trivial for everyone in one
pop.

Thanks,
Dustin Harriman

My Blog: http://ca.blog.360.yahoo.com/dustinharriman
RSS Feed: http://ca.blog.360.yahoo.com/rss-RkGSoVA1brWtXrVH9Gr5CzgVujwwGg--=
?cq=3D1

"Freedom is not the capacity to do whatever we please; freedom is the
capacity to make intelligent choices"  -Francis Moore Lapp=E9


