Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oex6W-0000AS-Ei
	for mharc-grub-devel@gnu.org; Fri, 30 Jul 2010 17:26:56 -0400
Received: from [140.186.70.92] (port=44093 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oex6T-00009Q-Ag
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:26:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Oex6S-00005Z-4y
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:26:53 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:44675)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Oex6R-00005T-TA
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:26:52 -0400
Received: by wyg36 with SMTP id 36so1780253wyg.0
	for <grub-devel@gnu.org>; Fri, 30 Jul 2010 14:26:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=1KOK70MAYuw2ywYfggwDEUwh626siwOdYaPsrxjbdXI=;
	b=Y5yefzecrb8No7SJzOR2DPrB2KD9gvNdBViR+u0ocQZ6ej6kPtSK0E3vNjA2+YFrNt
	JrDea5MIDRPZwuegelYOFFz+QxE+G8CgDoILCI5JhE2lJWhTGJVt/8cEpoDTT6Yyl1lJ
	JIdN++fgMtMVHSEPn6gys3YTBa4T16trhqr7A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=kbhW4D9Xx/Lm9V/22aqrhYSCW3LWynsVtcocptsds2QAKBZfO5DZMh2oPI544Qxl5J
	JI59S0ZfdMZry4R0fiAVaTsRZ1HcQBiC10HS8ToLpyxyhEu0vR4qD6PSzgaDl7wLTzV8
	8M5kVRF8e0MMGdIVk36PC2oMTxWPTD9apX8zs=
MIME-Version: 1.0
Received: by 10.216.35.65 with SMTP id t43mr126706wea.34.1280525211124; Fri, 
	30 Jul 2010 14:26:51 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.216.181.4 with HTTP; Fri, 30 Jul 2010 14:26:51 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.1007301407070.101472@oretfbsg.ybpny>
References: <AANLkTinrawvT3qxKqvySFQNUarcv5QCEptA=1ZRo7=Ev@mail.gmail.com>
	<alpine.GSO.2.00.1007291130510.101472@oretfbsg.ybpny>
	<AANLkTikJe2sgSOLMju=OXSChFvpdRg2YGAzpA+UAn4DP@mail.gmail.com>
	<alpine.GSO.2.00.1007301407070.101472@oretfbsg.ybpny>
Date: Fri, 30 Jul 2010 23:26:51 +0200
X-Google-Sender-Auth: 3Hmauarvesaff9tkW8uPB9wOvUw
Message-ID: <AANLkTi=f3Knk4CcSXcqKT4RmFjKNVmQ4epraCzABFrMG@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Enable `grub-probe -t device' resolution on ZFS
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
X-List-Received-Date: Fri, 30 Jul 2010 21:26:54 -0000

2010/7/30, Seth Goldberg <seth.goldberg@oracle.com>:
>    I saw your commit of these changes.  Why are you delivering a libzfs.h
> and  libnvpair.h?
> I think GRUB should be using the headers that are installed on
> the systems [...]

Unfortunately there are availability problems with libzfs.h and libnvpair.h.  On
FreeBSD they're not installed system-wide.  On OpenSolaris I can't see them
installed either (although in this one I'm probably missing something).

I'm all for switching to system-wide headers, and I completely agree with the
benefits.  If the problem is FreeBSD-specific, I'll report it to
FreeBSD developers
and switch as soon as it is feasible.

Note: part of <grub/util/libzfs.h> is GRUB-specific though (a
declaration for global
libzfs variable handle).

