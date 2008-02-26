Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTtAK-0003RL-46
	for mharc-grub-devel@gnu.org; Tue, 26 Feb 2008 01:19:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTtAH-0003Qo-TX
	for grub-devel@gnu.org; Tue, 26 Feb 2008 01:19:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTtAF-0003Pt-OF
	for grub-devel@gnu.org; Tue, 26 Feb 2008 01:19:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTtAF-0003Pq-LJ
	for grub-devel@gnu.org; Tue, 26 Feb 2008 01:19:43 -0500
Received: from ti-out-0910.google.com ([209.85.142.185])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JTtAF-0006V2-CE
	for grub-devel@gnu.org; Tue, 26 Feb 2008 01:19:43 -0500
Received: by ti-out-0910.google.com with SMTP id a20so1375391tia.10
	for <grub-devel@gnu.org>; Mon, 25 Feb 2008 22:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=dgi/TSF1l1PgwbNAo0lR1mBwTwZ24RSZhLiFY1MaDH0=;
	b=fwoFxAH6hiw/O1o9VEXfSIQ1Zn7971gQhkfMT5YvWcEC4w+7Wva1HyO8Eh7tiyLstfBcBSZmlCQTSbbDjxC4Pw+Cw9nYNXXY88DBr8sCb83EXV3Q2dN5wCDHFjSZR5wMfFFXftJq6px/bHhSbsqYQm9lfIJMSz9fWDtvLt9ALBg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=R7oxTnCK9ocKdg2Wp3UQPLsUTRn5lcZdHcmJA26Vab944fK9lZTgvGoGWURqsI3teUZYWruoLFwzONtxAOFVSl+fsEaVY5H/mZoO4xKZ0EglVeh89h9/tSkmVobJUXV0W7blHG/5e2gPWNYllRLLw15dw7aM7Ej8oxHprHfrI8Y=
Received: by 10.110.17.6 with SMTP id 6mr3342452tiq.0.1204006781286;
	Mon, 25 Feb 2008 22:19:41 -0800 (PST)
Received: by 10.110.20.10 with HTTP; Mon, 25 Feb 2008 22:19:41 -0800 (PST)
Message-ID: <ca0f59980802252219v5ac3252dibb98a1927cd4bb92@mail.gmail.com>
Date: Tue, 26 Feb 2008 14:19:41 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <fpvllf$tkq$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <fpigjk$s32$1@ger.gmane.org>
	<ca0f59980802201910v72d2578l3fd3dbc8c8c9973b@mail.gmail.com>
	<fpl9cd$1p2$1@ger.gmane.org> <20080224152927.GE25984@thorin>
	<fpvllf$tkq$1@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Anyone using the new aout support?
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
X-List-Received-Date: Tue, 26 Feb 2008 06:19:46 -0000

On Tue, Feb 26, 2008 at 8:15 AM, walt <wa1ter@myrealbox.com> wrote:
> Robert Millan wrote:
>  > On Thu, Feb 21, 2008 at 05:44:28PM -0800, walt wrote:
>  >> Bean wrote:
>  >>> On Thu, Feb 21, 2008 at 8:29 AM, walt<wa1ter@myrealbox.com>   wrote:
>  >>>> I just built grub2 from cvs to try all of Bean's wonderful work
>  >>>>   with BSD/UFS and aout.  I added no patches, and built on linux.
>  >>>>
>  >>>>   Everything seems to work very well indeed, except that the 'aout'
>  >>>>   command is still not available to me at the grub2 shell prompt.
>  >>>> ...
>  >>
>  >>> Unlike the first version, aout is not a standalone command now, it's
>  >>> just some helper function used by the bsd and multiboot module.
>  >> Yes, thanks!  I can use 'freebsd /boot/loader' now, and also the more
>  >> modern 'freebsd /boot/kernel/kernel' to load the kernel directly.
>  >>
>  >> Most excellent work, Bean, and thanks again.
>  >
>  > Btw, if you feel like it, you could write the missing add-on script so that
>  > update-grub works (i.e. like 10_linux, 10_hurd, etc).
>
>  Hm.  Bean hasn't replied, so maybe you were talking to me?  I'm not
>  opposed to trying, but I don't know what update-grub is designed to do.
>  Remember, I've never actually installed grub2 to a disk or even attempted
>  it, so I know nothing about the grub2 infrastructure.  I just boot grub2
>  from grub1 and admire the result :o)

10_xxx are scripts that output menuentry for a specific os. For
example, for 10_freebsd, you first check for boot files like
/boot/loader and /boot/kernel/kernel, if they exist, then the system
could be freebsd. Then, you output the menuentry to load this os. You
can check 10_linux to see how to write it.

-- 
Bean


