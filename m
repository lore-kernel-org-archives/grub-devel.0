Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtCv0-0005Yl-Bk
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 01:09:58 -0400
Received: from [140.186.70.92] (port=48379 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtCux-0005Yc-Bo
	for grub-devel@gnu.org; Wed, 08 Sep 2010 01:09:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1OtCuv-0000W9-U0
	for grub-devel@gnu.org; Wed, 08 Sep 2010 01:09:55 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:56309)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1OtCuv-0000Vn-Pn
	for grub-devel@gnu.org; Wed, 08 Sep 2010 01:09:53 -0400
Received: by wwc33 with SMTP id 33so3125767wwc.0
	for <grub-devel@gnu.org>; Tue, 07 Sep 2010 22:09:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=KE2+LeLT4P15gKor4B0QwWL1omNGvOKn6smmgVGoZ78=;
	b=BRBCH5Nm1Pc5srGpvSgEiQGsgi/s8m4JjiWlDEMsMGmCs4efaXStsjyG1YNib1mQjc
	sW2rrwSWfEcrm7pH05ztKYBwvhZtAJ+Vl5Nsbu9XbFGKO1yUoVTfdX0sEjspDLUTREIB
	BOQeHB6+nXrusPyy3jdRb8/Y4xoldMlAbmHIY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=aGFSA/hjTYg8sZF8eQpMYyWp2ZAqIFHgZ0TBvNMfZVKDMbr/i2sBVf/nmZOKhDM79o
	+9IV1L0HBd2PbrBEBuPR5v+cTUEHuBiX4qEBmj27ie7h/kxHK2NQZbxlwPMjrGPVdLo6
	yvd3eI2MImMoili0uvpzMu46En/Q5awTSXIsQ=
MIME-Version: 1.0
Received: by 10.216.8.138 with SMTP id 10mr269261wer.57.1283922591313; Tue, 07
	Sep 2010 22:09:51 -0700 (PDT)
Received: by 10.216.8.149 with HTTP; Tue, 7 Sep 2010 22:09:51 -0700 (PDT)
In-Reply-To: <20100907234220.54cf8040@gmail.com>
References: <20100907234220.54cf8040@gmail.com>
Date: Wed, 8 Sep 2010 14:39:51 +0930
Message-ID: <AANLkTimQiGZarAOki_GNeipJLzkxd_dF3Gqu-=3c_Ypw@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: LiveCD bootloader
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 08 Sep 2010 05:09:56 -0000

Hi,

On Wed, Sep 8, 2010 at 12:12 PM, Teresa e Junior
<teresaejunior@gmail.com> wrote:
> But due to some features I need (not the eyecandy), I noticed the CD
> only boots without gfx support (which is the most important for me).

You can't really safely use graphics support in a Live-CD anyway.

GRUB and Linux use "video mode numbers" to request a video mode. These
video mode numbers can be different for different video cards. Early
versions of VBE did define some standard mode numbers, but these
became obsolete in VBE version 2.0 (back in 1994). Software written
after 1994 shouldn't rely on these obsolete video mode numbers. For
example, if you're lucky mode 0x118 might be 1024*768 with 24-BPP, but
nothing guarantees that anymore, and it could easily be any other
video mode. There's also no guarantee that the the video card supports
the video mode (e.g. a lot of video cards only support 32-BPP video
modes and don't support any 24-BPP video modes; and some only support
24-BPP video modes and not 32-BPP video modes; and the same is true
for 15-BPP vs. 16-BPP).

Finally, even if you're lucky and VBE does support the video mode (and
it's the right one, not something else); there's no guarantee that the
monitor also supports the video mode (neither VBE nor GRUB nor Linux
bother the check the monitors EDID information to make sure). This can
be worse than "user can't see anything. For some (very old) "VGA only"
monitors exceeding the monitor's maximum timing frequencies can cause
the monitor to blow up (but these are quite rare now, for obvious
reasons). I've also heard rumours that for some LCDs built into
cheaper notebook type devices, exceeding the screen's maximum timing
frequencies can cause permanent damage.

Basically, the entire thing only works when the user tells GRUB/Linux
which video mode to use (and then it's the user's fault if they choose
something that doesn't work). It fails for a Live-CD which is meant to
work "as is" and isn't pre-configured by the user.

The only "least likely to fail" option would be to use standard VGA
video modes instead - e..g mode 0x12 (320*200*256 colours) or mode
0x13 (640*480*16 colours). These mode numbers are "guaranteed" (by VGA
compatibility) to be what you asked for, and are also "guaranteed" to
work with the monitor (by VGA compatibility for older monitors and by
VESA's "Safe Mode Timing" specification for newer monitors).
Unfortunately they also suck - very low resolution and/or poor colour
depth.

Of course, I'm not saying that you can't unsafely use graphics support
in a Live-CD - I'm sure plenty of people have done worse.



Cheers,

Brendan

