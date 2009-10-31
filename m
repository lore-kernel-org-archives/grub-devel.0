Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4J1x-0000d8-5d
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 14:50:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4J1v-0000d2-7N
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:50:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4J1q-0000cS-Nf
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:50:26 -0400
Received: from [199.232.76.173] (port=39881 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4J1q-0000cP-HN
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:50:22 -0400
Received: from mail-yw0-f194.google.com ([209.85.211.194]:51520)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <djvasi@gmail.com>) id 1N4J1q-00037c-5h
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:50:22 -0400
Received: by ywh32 with SMTP id 32so3673558ywh.14
	for <grub-devel@gnu.org>; Sat, 31 Oct 2009 11:50:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=CsHHCKCyHehFJM4goobgTJdLztKsy2Kp7hsFPztkKc8=;
	b=Ahy81/dTULsAonwituPr/xVTwhpYymW7CV+ns8HgcSQDDHOrJKxd+up9/eQf05iVWV
	SyfzVge/cgm3UWeLtU2yNrv2jaWB/6qPNezJtSFkty38M7Zw0yeM9hd+U2uQI7y1+pR8
	9u1hf5wzgZi4R8V0RmV0XrUzw2vNhWWVZu1GY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=D7R1LFdiiJoVw/nof75QhjJq4XJ387elM7saksZNEKbklyWDlFgzAMB82sozhrWvCf
	6Yi6ZOg/vJ+kfwk0HYPxLDuB8Fr1jnxTW//vPq4XF/QQJ+FQZWcQoNLEpX9KjlhMlrIm
	gjIW4fBFjm7UeU4NEP77ZodQ0RQSixL0x1uHw=
MIME-Version: 1.0
Sender: djvasi@gmail.com
Received: by 10.91.50.3 with SMTP id c3mr7158599agk.38.1257015021564; Sat, 31 
	Oct 2009 11:50:21 -0700 (PDT)
In-Reply-To: <4AEC8470.9060204@gmail.com>
References: <d8658f80910310215t2892982era860dbf083c1c9c8@mail.gmail.com>
	<d8658f80910311129r5b5beccdr748dc0b303b7c5b2@mail.gmail.com>
	<4AEC8470.9060204@gmail.com>
Date: Sat, 31 Oct 2009 14:50:21 -0400
X-Google-Sender-Auth: e630029b16550e73
Message-ID: <d8658f80910311150ibc0ae41ofc34fd956848d632@mail.gmail.com>
From: Dave Vasilevsky <dave@vasilevsky.ca>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GPT BIOS boot partition and installing to a partition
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
X-List-Received-Date: Sat, 31 Oct 2009 18:50:27 -0000

phcoder wrote:
> On EFI system try grub-efi.

I have indeed tried grub-efi, you can see the notes I left here:
https://help.ubuntu.com/community/MactelSupportTeam/EFI-Boot-Mactel#MacBook4,1
. Unfortunately inability to use both accelerated X and the console
makes me prefer grub-pc for the moment. I appreciate all the work
you've put into grub-efi though, it's great to see it improving.

> the best way is to use first sector of BPB for
> this. But the usability is limited.

I'm not sure I'm understanding, isn't the BPB just a few dozen bytes
in the boot sector? Some filesystems have a bit more room, but usually
not very much. The advantage of using the BIOS Boot Partition is that
you can embed the entire core.img, no?

> for BIOS boot you still need a specially adapted MBR for it anyway

Agreed that this is sub-optimal, but on my system it's the lesser of
evils for now.

Cheers,
Dave


