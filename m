Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lwvg3-0006ic-SN
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2009 05:57:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lwvg1-0006hj-LV
	for grub-devel@gnu.org; Thu, 23 Apr 2009 05:57:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lwvfx-0006g1-Ku
	for grub-devel@gnu.org; Thu, 23 Apr 2009 05:57:05 -0400
Received: from [199.232.76.173] (port=59919 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lwvfx-0006fo-78
	for grub-devel@gnu.org; Thu, 23 Apr 2009 05:57:01 -0400
Received: from wf-out-1314.google.com ([209.85.200.174]:10915)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1Lwvfw-0003oo-K0
	for grub-devel@gnu.org; Thu, 23 Apr 2009 05:57:00 -0400
Received: by wf-out-1314.google.com with SMTP id 23so367644wfg.24
	for <grub-devel@gnu.org>; Thu, 23 Apr 2009 02:56:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=0JorPBbyS4Q/7uQK3KywYa1UqyHX/tldcyqiepS+1sk=;
	b=aJwC3cv5vGP44EbsT0KUvJLTqVRaPDD2QuiT/2teeHd2TpfOcTDNRcjbjZfgagE2gT
	Hw/CX7b+OS2QlAbb8enc7BGzsihLvSesLNHfkz9rNPX34rFpG5/by+NN91qA9ZAKDeFr
	mzOLwDb45Zvk3rOQOEdsnzs55X4ASGs6MYwoY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=WO+8mBSMPkGav+tvrwOHR0EboRcgIbr6Gv+rj207hA0wATAFX3ssWlBQDIIJoqaj6n
	LbWxCHT0tcoKii6o4JLfd5E8YMMJXjPxFBZKlPAGljP4IN5tc3Y+NZM8dZIiSztM3+Yu
	WW6mwlktTqpJbCI9PhyhqS9RXckM9dU6un5ek=
MIME-Version: 1.0
Received: by 10.142.84.5 with SMTP id h5mr293547wfb.81.1240480619719; Thu, 23 
	Apr 2009 02:56:59 -0700 (PDT)
In-Reply-To: <49F039BC.6090207@own-hero.net>
References: <49F039BC.6090207@own-hero.net>
Date: Thu, 23 Apr 2009 19:56:59 +1000
Message-ID: <7abf96460904230256t1aed7201jb5ac82643ccd3546@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub2 SVN on 64bit Xserve 2,1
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
X-List-Received-Date: Thu, 23 Apr 2009 09:57:06 -0000

Hello

I don't know much about this.

However, you're compiling it on a 64-bit kernel, right?

The limitation you are talking about is the 32-bit 2 64-bit
limitation. 32-bit only supports up to 3.25GB of RAM.

Have you tried compiling it on 32-bit os? That may (for some reason)
fix the problem.

Give it a go.

Panarchy


---------- Forwarded message ----------
From: decoder <decoder@own-hero.net>
Date: Thu, Apr 23, 2009 at 7:49 PM
Subject: Grub2 SVN on 64bit Xserve 2,1
To: grub-devel@gnu.org
Cc: st_admin@st.cs.uni-saarland.de


Hello all,


recently, we tried to use Grub2 SVN on a 64bit Apple Xserve (Model
2,1) using EFI and after Bean solved some Xserve specific problems
that were discussed on the Ubuntu forums
(http://ubuntuforums.org/showthread.php?t=995704) someone else finally
managed to boot his Xserve 2,1 model with Grub2.

Ours however, did not boot and we isolated the problem to be a memory
problem: When we plug in 4 GB or more, Grub2 fails (when you finally
type "boot" on the command line, the machine instantly reboots). If we
remove all but 2 GB of RAM, it works and we managed to boot a Debian
kernel. So this seems to be a bug which only appears on this type of
machine with >= 4GB of RAM.


Unfortunately, I haven't found a way yet to get any debug output for
you from the machine (serial console doesn't seem to be supported in
EFI). If there is anything we can do to get this bug solved, please
let us know.

If this is the wrong list for this discussion, I'm sorry, I wasn't
sure which list discusses Grub2 SVN bugs/problems :)



Thanks in advance,



Christian Holler
System Administrator

Saarland University

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel




On Thu, Apr 23, 2009 at 7:49 PM, decoder <decoder@own-hero.net> wrote:
> Hello all,
>
>
> recently, we tried to use Grub2 SVN on a 64bit Apple Xserve (Model 2,1)
> using EFI and after Bean solved some Xserve specific problems that were
> discussed on the Ubuntu forums
> (http://ubuntuforums.org/showthread.php?t=995704) someone else finally
> managed to boot his Xserve 2,1 model with Grub2.
>
> Ours however, did not boot and we isolated the problem to be a memory
> problem: When we plug in 4 GB or more, Grub2 fails (when you finally type
> "boot" on the command line, the machine instantly reboots). If we remove all
> but 2 GB of RAM, it works and we managed to boot a Debian kernel. So this
> seems to be a bug which only appears on this type of machine with >= 4GB of
> RAM.
>
>
> Unfortunately, I haven't found a way yet to get any debug output for you
> from the machine (serial console doesn't seem to be supported in EFI). If
> there is anything we can do to get this bug solved, please let us know.
>
> If this is the wrong list for this discussion, I'm sorry, I wasn't sure
> which list discusses Grub2 SVN bugs/problems :)
>
>
>
> Thanks in advance,
>
>
>
> Christian Holler
> System Administrator
>
> Saarland University
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


