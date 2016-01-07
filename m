Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aHJhQ-00030T-Hq
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2016 18:10:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56278)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fdmanana@gmail.com>) id 1aHJhN-0002zr-Qn
	for grub-devel@gnu.org; Thu, 07 Jan 2016 18:10:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fdmanana@gmail.com>) id 1aHJhM-0002cD-QF
	for grub-devel@gnu.org; Thu, 07 Jan 2016 18:10:29 -0500
Received: from mail-io0-x22b.google.com ([2607:f8b0:4001:c06::22b]:33644)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fdmanana@gmail.com>) id 1aHJhM-0002c0-LL
	for grub-devel@gnu.org; Thu, 07 Jan 2016 18:10:28 -0500
Received: by mail-io0-x22b.google.com with SMTP id q21so269305553iod.0
	for <grub-devel@gnu.org>; Thu, 07 Jan 2016 15:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:reply-to:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=mq6DfY4wIcsFfMB0gAIDkgQ11q92AsIgOjOcfACfKjo=;
	b=i3NFTt/3sxsAHKwi6P4w/Gppqm38TD0pL82huiKYlaEcdmQR1xk3vdR/P0xQ+JeEsO
	6JqkOUrPgQiTEj2HbWdUcftDug8olEYUzSC90jxB9YNZ4P92ll0Y8qHILi7Q4C6HvdX0
	hYZCysvsaQuX1LOvVmKK7JOWzT+FXVfVjuOfYBlMnp9i1Nrolz2DZc3mpPi4wzzKlWrY
	gHX+CWwan+JbbEJ4u7k4doIocas89ETnqjCprYSMQ4/PUGQG/TcazeaHNTDMp5XC7UGM
	wMeE+xWFG8gl+ddTqGlmI66eXZy5/ZsyFp5ZOKKzkx8mcQN898Th7mWVhQuyx+dm90q+
	fQdQ==
MIME-Version: 1.0
X-Received: by 10.107.130.209 with SMTP id m78mr4158193ioi.69.1452208228311;
	Thu, 07 Jan 2016 15:10:28 -0800 (PST)
Received: by 10.36.192.134 with HTTP; Thu, 7 Jan 2016 15:10:28 -0800 (PST)
In-Reply-To: <CAJCQCtTCx4MBQyxNTyq1EpbxHTvuQrjJPehNR4jqw=9ZZu98Tg@mail.gmail.com>
References: <568EB86F.7070800@gmail.com>
	<CAL3q7H5VsDHfwwnoHc9_N9cg1KrtFro6gW59-XRoPj_orUyKVw@mail.gmail.com>
	<CAJCQCtTCx4MBQyxNTyq1EpbxHTvuQrjJPehNR4jqw=9ZZu98Tg@mail.gmail.com>
Date: Thu, 7 Jan 2016 23:10:28 +0000
Message-ID: <CAL3q7H5Ac2OBhQvGA77=HmcgdRcV1UDPjWiyzkB7zWJF=upiHw@mail.gmail.com>
Subject: Re: btrfs trim erases bootloader area
From: Filipe Manana <fdmanana@gmail.com>
To: Chris Murphy <lists@colorremedies.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22b
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	"linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>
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
X-List-Received-Date: Thu, 07 Jan 2016 23:10:31 -0000

On Thu, Jan 7, 2016 at 10:05 PM, Chris Murphy <lists@colorremedies.com> wrote:
> On Thu, Jan 7, 2016 at 12:16 PM, Filipe Manana <fdmanana@gmail.com> wrote:
>> On Thu, Jan 7, 2016 at 7:11 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>>> As discussed on opensuse-factory list, running fstrim on btrfs erases
>>> bootloader area, rendering system unbootable. See
>>>
>>> https://lists.opensuse.org/opensuse-factory/2016-01/msg00067.html
>>> https://lists.opensuse.org/opensuse-factory/2016-01/msg00090.html
>>>
>>> and follow-ups that demonstrate that beginning of device gets zeroed out.
>>>
>>> Not sure what we can do, but from GRUB side I can only see disabling
>>> embedding support on btrfs entirely.
>>
>> Try this (sent to the btrfs mailing list yesterday):
>>
>> http://git.kernel.org/cgit/linux/kernel/git/fdmanana/linux.git/commit/?h=integration-4.5&id=7b6cb6618b45bb383f9336ec89df5f1f31f9935b
>>
>> thanks
>
> The description is a bit confusing by referring to MBR, which mainly
> exists only at LBA 0. In the case of extended partitions, the EBR
> (using the same MBR format) is still outside the LBA range for Btrfs
> to apply fitrim ioctl. The VBR however, would be inside that range,
> and it's that 64KiB bootloader pad Btrfs reserves that's being
> inadvertently obliterated. Correct?

Right, the title and description is confusing. I lacked the
terminology and all technical details of grub, so I just used MBR to
refer to any sector containing code used by the boot loader.
Do you like the following title/change log better?

http://git.kernel.org/cgit/linux/kernel/git/fdmanana/linux.git/commit/?h=integration-4.5&id=6a340b36b68463ddca2b088c398d94a067a00e82

I'll resend it later or tomorrow.

thanks

>
>
>
> Chris Murphy



-- 
Filipe David Manana,

"Reasonable men adapt themselves to the world.
 Unreasonable men adapt the world to themselves.
 That's why all progress depends on unreasonable men."

