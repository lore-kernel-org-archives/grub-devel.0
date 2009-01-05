Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LJgYi-0005TR-I9
	for mharc-grub-devel@gnu.org; Sun, 04 Jan 2009 22:55:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LJgYf-0005TC-6n
	for grub-devel@gnu.org; Sun, 04 Jan 2009 22:55:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LJgYd-0005T0-Oa
	for grub-devel@gnu.org; Sun, 04 Jan 2009 22:55:15 -0500
Received: from [199.232.76.173] (port=60314 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LJgYd-0005Sx-JI
	for grub-devel@gnu.org; Sun, 04 Jan 2009 22:55:15 -0500
Received: from mu-out-0910.google.com ([209.85.134.185]:15720)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1LJgYc-00076E-S0
	for grub-devel@gnu.org; Sun, 04 Jan 2009 22:55:15 -0500
Received: by mu-out-0910.google.com with SMTP id i2so3197874mue.6
	for <grub-devel@gnu.org>; Sun, 04 Jan 2009 19:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=ibBLtFS5pg9Uh/+jWDOPvlrhBFRVRTxFo5BlFRKFpzg=;
	b=eyavR84Sf2kVSXyreSM1UHihEZcB0r74ephqLukUo1pQSLlAFehI7BHvrvaW5/GhFD
	eIo2BDufThleuezCWDseWSqZvgVSsT4P1vLttR99zszKAFRTKyXsjxPo8Hdjl3aRf651
	80jci2zJPyNn9AMAa2xJkV7Gexa/b5MVZwVoo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=kwMP+Tw3MZg8pHFlJQGJpNmqDgnIo/vDj11VYwYuzobaFdLNBk4nkgOqJCJWor+Bbb
	gm8x+eBLD8AQ+ts3Aryh1GQTHBCX065FynrL6Ql67ynwHR24w49gCMoixZLEDdCiX5OP
	XraBvbS/ceGvouz9ROrLZB0+aXnb37AC9b2So=
Received: by 10.103.168.5 with SMTP id v5mr7224133muo.77.1231127713332;
	Sun, 04 Jan 2009 19:55:13 -0800 (PST)
Received: by 10.103.167.20 with HTTP; Sun, 4 Jan 2009 19:55:13 -0800 (PST)
Message-ID: <9f50a7a00901041955m2f1c9169mecef3aa7d4b83285@mail.gmail.com>
Date: Sun, 4 Jan 2009 21:55:13 -0600
From: "Jerone Young" <jerone@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <9f50a7a00901041945j566980c2t3fcc0390a092e24d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_146954_21562229.1231127713329"
References: <9f50a7a00901041945j566980c2t3fcc0390a092e24d@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Building a steady release cycle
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
X-List-Received-Date: Mon, 05 Jan 2009 03:55:17 -0000

------=_Part_146954_21562229.1231127713329
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Bah! Sent before I was done.

Oh I also noticed openSuse may start testing EFI support

http://en.opensuse.org/Testing:Features_11.1#Support_all_EFI_platforms_-_was:_Grub2_support_for_EFI_BIOS_.28Feature_No:_301882.29

Also Robert Millan has done a great job keeping things going (just had to
say that).

I wanted to get a general consensus on how folks felt about having more of a
release schedule to work things up to 2.0, and kind of get things out of the
experimental realm (at least that is the general feeling toward grub 2 at
the moment).

                                                    Jerone

On Sun, Jan 4, 2009 at 9:45 PM, Jerone Young <jerone@gmail.com> wrote:

> Hey guys,
>
>         I wanted to start up a discussion on building a steady release
> cycle. Many distros are now looking for some stability from Grub 2 as they
> are looking to include it in future releases. I was recently at the Ubuntu
> Developer Summit in December discussing the possibility of including grub 2
> in future releases. One of the big concerns was that there was not a steady
> release policy working up to 2.0.
>
>         The main features that seem to be on everyones mind (from what I
> see is):
>                      - stable x86 & x86-64 support
>                              - have some testing matrix for crazy old
> bioses that don't work and some quirk is needed
>                      - ability to boot grub2 from a CD (to replace
> isolinux)
>                      - More of a test matrix for features
>                              - LVM booting work?
>                              - RAID ?
>                              - RAID + LVM work?
>                      - EFI support
>
>          Some other features:
>                      - UUID support
>                      - loop
>                      - ntfs
>
>          While other archs are still being worked. These seem to be the
> most import at the moment. Of course this will help stabilies things for the
> other architectures also.
>
>         I'll  volunteer to doing the realeases (as I know noone wants this
> job). But just want a general consesus of a good schedule. To start things
> going. I was thinking marking an unstable binary release at the end of every
> month. While maybe setting some time table for stable (need to look the code
> over). I was thinking
>
>                                      * Mark unstable binary release for
> testing at the end of every month
>                                      * Marking a stable release after 2
> unstable binary releases (that have been tested).
>
>
>         What features do you guys think are still needed to bring things
> closer to a 2.0 release?
>
>
>
> I know this has been tried sooooooooooo many time in the past, but this
> time I'm going to try my best to get things going.
>
>
>

------=_Part_146954_21562229.1231127713329
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Bah! Sent before I was done. <br><br>Oh I also noticed openSuse may start testing EFI support<br><br><a href="http://en.opensuse.org/Testing:Features_11.1#Support_all_EFI_platforms_-_was:_Grub2_support_for_EFI_BIOS_.28Feature_No:_301882.29">http://en.opensuse.org/Testing:Features_11.1#Support_all_EFI_platforms_-_was:_Grub2_support_for_EFI_BIOS_.28Feature_No:_301882.29</a><br>
<br>Also Robert Millan has done a great job keeping things going (just had to say that).<br><br>I wanted to get a general consensus on how folks felt about having more of a release schedule to work things up to 2.0, and kind of get things out of the experimental realm (at least that is the general feeling toward grub 2 at the moment).<br>
<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Jerone<br><br><div class="gmail_quote">On Sun, Jan 4, 2009 at 9:45 PM, Jerone Young <span dir="ltr">&lt;<a href="mailto:jerone@gmail.com">jerone@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">Hey guys,<br><br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; I wanted to start up a discussion on building a steady release cycle. Many distros are now looking for some stability from Grub 2 as they are looking to include it in future releases. I was recently at the Ubuntu Developer Summit in December discussing the possibility of including grub 2 in future releases. One of the big concerns was that there was not a steady release policy working up to 2.0.<br>

<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; The main features that seem to be on everyones mind (from what I see is):<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - stable x86 &amp; x86-64 support<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - have some testing matrix for crazy old bioses that don&#39;t work and some quirk is needed<br>

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - ability to boot grub2 from a CD (to replace isolinux)<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - More of a test matrix for features <br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - LVM booting work?<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - RAID ?<br>

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - RAID + LVM work?<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - EFI support<br><br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Some other features:<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - UUID support<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - loop<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - ntfs <br>

<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; While other archs are still being worked. These seem to be the most import at the moment. Of course this will help stabilies things for the other architectures also.<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; I&#39;ll&nbsp; volunteer to doing the realeases (as I know noone wants this job). But just want a general consesus of a good schedule. To start things going. I was thinking marking an unstable binary release at the end of every month. While maybe setting some time table for stable (need to look the code over). I was thinking<br>

<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * Mark unstable binary release for testing at the end of every month<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * Marking a stable release after 2 unstable binary releases (that have been tested).<br>

<br><br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; What features do you guys think are still needed to bring things closer to a 2.0 release? <br><br><br><br>I know this has been tried sooooooooooo many time in the past, but this time I&#39;m going to try my best to get things going.<br>

<br><br>
</blockquote></div><br>

------=_Part_146954_21562229.1231127713329--


