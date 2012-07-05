Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SmpGO-00021u-5o
	for mharc-grub-devel@gnu.org; Thu, 05 Jul 2012 12:50:44 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45619)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1SmpGG-0001vd-00
	for grub-devel@gnu.org; Thu, 05 Jul 2012 12:50:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1SmpGD-00014H-V1
	for grub-devel@gnu.org; Thu, 05 Jul 2012 12:50:35 -0400
Received: from mail-ob0-f169.google.com ([209.85.214.169]:65280)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>)
	id 1SmpG3-0000ot-36; Thu, 05 Jul 2012 12:50:23 -0400
Received: by obhx4 with SMTP id x4so11044899obh.0
	for <multiple recipients>; Thu, 05 Jul 2012 09:50:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	bh=3tqKJx4HBMq6iZnh9r4V03v83Ye7DTmYCgRqLhAm4QM=;
	b=NlqCDqSCxfijNRCN1Y+24NaIuLAdg+2ZwJkR5qOCQBM1b7j71SlykOO44sq1wsJsbS
	ERfe68rwqWnvnQD4IjInt7xFX0bPErrCqJWdjbz+3ssGcpHEptK+Ljssq7vO/QXtpN9o
	iDh8KdAVeP4O7QVcUiwz5N9yyuDHUZ5cMF/YevVH6McLvy370nHJAANl9BpF3SdlvaOi
	rAWhYop9pYQ7gPTV/mW8E2RW/ELAYzFDki/voNcHsFuucM7lCgw0SluRkFjLS1T9osJe
	SQKZfJRTvSFrbwHqIInmt+RWtUutK/5V5cwbm1Q15CPzNItiXZdd0ssyLfMJ4Aay6M2Y
	F9aw==
Received: by 10.182.167.39 with SMTP id zl7mr21866958obb.10.1341507020399;
	Thu, 05 Jul 2012 09:50:20 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.182.162.42 with HTTP; Thu, 5 Jul 2012 09:49:40 -0700 (PDT)
In-Reply-To: <CAHCtW1jd5CcadEgOk-8Coz=UOgEQj0RSsyw0kMyxSWtmcE5bCQ@mail.gmail.com>
References: <CAHCtW1jd5CcadEgOk-8Coz=UOgEQj0RSsyw0kMyxSWtmcE5bCQ@mail.gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Thu, 5 Jul 2012 09:49:40 -0700
Message-ID: <CAHh2SOTOu2gc5puMhvdaT4X4L1o_qRXPG=Q-0PjoXzmL0zWkAw@mail.gmail.com>
Subject: Re: --recheck option
To: "yannubuntu@gmail.com" <yannubuntu@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
Cc: help-grub@gnu.org, The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 05 Jul 2012 16:50:41 -0000

On Thu, Jul 5, 2012 at 5:19 AM, yannubuntu@gmail.com
<yannubuntu@gmail.com> wrote:
> Dear GRUB devs/helpers,
>
> A) Which are the situations where the --recheck option of grub-install must
> NOT be used? why grub-install wouldn't systematically probe a device map by
> default?

With grub 2.00, it does.
http://www.gnu.org/software/grub/manual/grub.html#Device-map .

>
> B) Some people recommend to use "grub-install /dev/sdX && grub-install
> --recheck /dev/sdX", do you think it is correct/useful?

As explained in the above documentation, grub utilities no longer need
a device.map file. Back when they did still need one, the first time
someone ran grub-install it would write a device.map (if one didn't
already exist). If that got out sync somehow then a later grub-install
might fail, and if that happened using the --recheck option (which
would write a new device.map, overwriting the old one) might allow the
installation to succeed.

Now, grub-install probes on the fly if no device.map exists, and never
creates a device.map file itself, and so "grub-install --recheck ..."
now actually simply deletes the device.map file, causing grub-install
to go back to the default state of probing on the fly.

Running grub-install twice is redundant, and adding the '--recheck' is
also usually not needed option at this point but won't hurt anything
(except in very specific situations like when you're passing an LVM
logical volume to a virtual machine as if it were a normal disk, in
which case you should know what you're doing and have a backup of your
device.map anyway).

So the advice is a little silly at this point, but not harmful.

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

