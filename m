Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SeVy6-00026Y-TD
	for mharc-grub-devel@gnu.org; Tue, 12 Jun 2012 14:37:30 -0400
Received: from eggs.gnu.org ([208.118.235.92]:54257)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1SeVy1-0001zC-KM
	for grub-devel@gnu.org; Tue, 12 Jun 2012 14:37:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1SeVxz-0005Y5-VO
	for grub-devel@gnu.org; Tue, 12 Jun 2012 14:37:25 -0400
Received: from mail-ob0-f169.google.com ([209.85.214.169]:44201)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>)
	id 1SeVxv-0005PI-Vg; Tue, 12 Jun 2012 14:37:20 -0400
Received: by obbwd18 with SMTP id wd18so12089865obb.0
	for <multiple recipients>; Tue, 12 Jun 2012 11:37:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	bh=zxp0K2134BegV/L0JWfAvjH7a0uOWDS4h13+1I2wFNo=;
	b=N5rQ4i4l0u7ulQZP6MYvFB+q3oGw/pDGiZJfu238vHcioGJSaCYYl9wj+MAlXy9Rpg
	BEpO5XnFhT1CLjF9QwP9uj6iq2I1Wrs4l3u/8D2pGUPeqe5XCwO5AryvbsYo/8Qhkwgj
	slfe4TQjOjRpn6vJSfICn7wWexKzdgJSv+4trMfqgakmg4pzgQEW81Sgi9wVZCuWa1aO
	jGWRixTEN8yo8/Xru3RyUyC7sUdo18nY2by6gjBPt/wDxZzgHWCbYRNRBON7IJgXT2O4
	BTFcdC62W9K4GdoUP6KQu82CEXYdEMYP3TLoSh/tI9JjfmNRTPNZOfjZYZBKCy5v04ge
	TFEQ==
Received: by 10.182.113.97 with SMTP id ix1mr21576815obb.79.1339526236360;
	Tue, 12 Jun 2012 11:37:16 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.182.77.161 with HTTP; Tue, 12 Jun 2012 11:36:36 -0700 (PDT)
In-Reply-To: <654DF80AD31A344E93DBCC6280BD6DEF4ADA8783@NL0230MBX08N1.DIR.slb.com>
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA8783@NL0230MBX08N1.DIR.slb.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Tue, 12 Jun 2012 11:36:36 -0700
Message-ID: <CAHh2SORbA7KpxJ4_NrxQ44x-btJK+LMRoT7vrdY4U8CNkgRoWw@mail.gmail.com>
Subject: Re: Boot dell in uefi mode from usb stick
To: The development of GNU GRUB <grub-devel@gnu.org>, j-frankish@slb.com
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
Cc: help-grub <help-grub@gnu.org>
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
X-List-Received-Date: Tue, 12 Jun 2012 18:37:30 -0000

On Mon, Jun 11, 2012 at 6:38 PM, John Frankish <j-frankish@slb.com> wrote:
> I'm not sure if this is possible, but I've been trying to boot a dell laptop (latitude e6220) in uefi mode from a usb stick without success.
>
> Using:
>
> $ sudo grub-install --target=x86_64-efi --boot-directory=/mnt/sdc1/efi --removable
> Installation finished. No error reported.

This list is for grub development, user support questions should be
sent to help-grub (which I've CCd in my reply).
grub-install's --boot-directory option is for specifying the boot
directory, grub-install's --efi-directory option is for specifying the
directory which is the mountpoint for the EFI System Partition. Since
this is a removable device, you probably don't want it as a semi
permanent EFI boot entry, and you probably want other machines to be
able to boot from it, so you should add the "--removable" option as
well.

Assuming that sdc1 is a proper EFI System Partition, mounted at
/mnt/sdc1/, that gives you something like "sudo grub-install
--target=x86_64-efi --boot-directory=/mnt/sdc1/boot/
--efi-directory=/mnt/sdc1/ --removable". The --efi-directory option
requires grub 2.00 beta6 or newer.

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

