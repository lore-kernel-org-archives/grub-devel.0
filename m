Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aHK9H-00030W-Ja
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2016 18:39:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44924)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1aHK9E-0002xI-OJ
	for grub-devel@gnu.org; Thu, 07 Jan 2016 18:39:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1aHK9B-0004vs-IH
	for grub-devel@gnu.org; Thu, 07 Jan 2016 18:39:16 -0500
Received: from mail-io0-x22c.google.com ([2607:f8b0:4001:c06::22c]:35904)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1aHK9B-0004vo-BM
	for grub-devel@gnu.org; Thu, 07 Jan 2016 18:39:13 -0500
Received: by mail-io0-x22c.google.com with SMTP id g73so72169333ioe.3
	for <grub-devel@gnu.org>; Thu, 07 Jan 2016 15:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:cc:content-type;
	bh=lhRIAmMa7UuHL4b94qhZ9E4bMysRpWFlXtclvJXV10w=;
	b=AsRCP2X81dKA8P3kEP8jVKtUiimplAlJk7HPYWjwu2gIxDxnNKhyZxvvnJpRPKP91Z
	nJkSm9kpPAynIG1MnSbX/Y2LxTbBkNCymmfgqu0Dc2vDzqRoat0Fm4WAdbDJyRMR9VrA
	jHcu+cIigEs+IeL569F/TRDSrkvJ0GLe02VzIIT716NM/9DW6Rzob3tifVt1jppm0uSI
	FoQ6zU2AMKZZUEWnmiovUA7Ch49GtevlROygruQx305zyLX50MlSFe8RMvDfr7Zwi2zw
	MU90MbMNAnQlzAE4Z5Wf0XliOtAS1llvM6HiHbuSXLkpUos1DfLxc4h8lmglZoBuhraV
	MvRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=lhRIAmMa7UuHL4b94qhZ9E4bMysRpWFlXtclvJXV10w=;
	b=bUl9XivSiFxiP70jb9BsdZUJzJJ70cqoIWwpqU7KUFvCCSI0rZwMGgHZ+A3REr7kib
	a7h5enMy1qb0U5dBTInANLqXX5iMFJxLQGPQ3tYZPFmUioShA9GILTCX/qFo2Drr0oma
	75OntSZOlMpOUzzsgboW+S6WAT3MdQd5GV0AYPhM1fheL4joCg1jbQy44iDXG3RUmB53
	B7UplKPO7SAUUGgOEBbx+KLOwD6Pw8V5wp+WAYhrHEfJa8PSIZzirEnyqFGcxYvwga+h
	CMuRnA4Rt9fKtpSAPWaake46wSVjRd+3xjU4vjE6nV+hN1bmCygXpYTPPTp7/UcHnEjj
	f3RA==
X-Gm-Message-State: ALoCoQmm4RJmTR6acGj+EOWxdTQuz9NNIImXLTBn0OSqo2Qe5+sq4Q4lIf4putPuwmkH/6Z37DXZaL2b28QbI103W9D+Wwo1lg==
MIME-Version: 1.0
X-Received: by 10.107.164.25 with SMTP id n25mr113510870ioe.143.1452209952723; 
	Thu, 07 Jan 2016 15:39:12 -0800 (PST)
Sender: chris@colorremedies.com
Received: by 10.36.217.77 with HTTP; Thu, 7 Jan 2016 15:39:12 -0800 (PST)
X-Originating-IP: [73.229.6.140]
In-Reply-To: <CAL3q7H5Ac2OBhQvGA77=HmcgdRcV1UDPjWiyzkB7zWJF=upiHw@mail.gmail.com>
References: <568EB86F.7070800@gmail.com>
	<CAL3q7H5VsDHfwwnoHc9_N9cg1KrtFro6gW59-XRoPj_orUyKVw@mail.gmail.com>
	<CAJCQCtTCx4MBQyxNTyq1EpbxHTvuQrjJPehNR4jqw=9ZZu98Tg@mail.gmail.com>
	<CAL3q7H5Ac2OBhQvGA77=HmcgdRcV1UDPjWiyzkB7zWJF=upiHw@mail.gmail.com>
Date: Thu, 7 Jan 2016 16:39:12 -0700
X-Google-Sender-Auth: 9pB2gD55sBoozoz_UtrCmiKnzXA
Message-ID: <CAJCQCtQpCeCMdJM3SwMvmqEFQcNdjwTcgoDsJGjYrCFEaEH7pw@mail.gmail.com>
Subject: Re: btrfs trim erases bootloader area
From: Chris Murphy <lists@colorremedies.com>
To: fdmanana@gmail.com
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22c
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Chris Murphy <lists@colorremedies.com>,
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
X-List-Received-Date: Thu, 07 Jan 2016 23:39:17 -0000

On Thu, Jan 7, 2016 at 4:10 PM, Filipe Manana <fdmanana@gmail.com> wrote:
> On Thu, Jan 7, 2016 at 10:05 PM, Chris Murphy <lists@colorremedies.com> wrote:
>> On Thu, Jan 7, 2016 at 12:16 PM, Filipe Manana <fdmanana@gmail.com> wrote:
>>> On Thu, Jan 7, 2016 at 7:11 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>>>> As discussed on opensuse-factory list, running fstrim on btrfs erases
>>>> bootloader area, rendering system unbootable. See
>>>>
>>>> https://lists.opensuse.org/opensuse-factory/2016-01/msg00067.html
>>>> https://lists.opensuse.org/opensuse-factory/2016-01/msg00090.html
>>>>
>>>> and follow-ups that demonstrate that beginning of device gets zeroed out.
>>>>
>>>> Not sure what we can do, but from GRUB side I can only see disabling
>>>> embedding support on btrfs entirely.
>>>
>>> Try this (sent to the btrfs mailing list yesterday):
>>>
>>> http://git.kernel.org/cgit/linux/kernel/git/fdmanana/linux.git/commit/?h=integration-4.5&id=7b6cb6618b45bb383f9336ec89df5f1f31f9935b
>>>
>>> thanks
>>
>> The description is a bit confusing by referring to MBR, which mainly
>> exists only at LBA 0. In the case of extended partitions, the EBR
>> (using the same MBR format) is still outside the LBA range for Btrfs
>> to apply fitrim ioctl. The VBR however, would be inside that range,
>> and it's that 64KiB bootloader pad Btrfs reserves that's being
>> inadvertently obliterated. Correct?
>
> Right, the title and description is confusing. I lacked the
> terminology and all technical details of grub, so I just used MBR to
> refer to any sector containing code used by the boot loader.
> Do you like the following title/change log better?
>
> http://git.kernel.org/cgit/linux/kernel/git/fdmanana/linux.git/commit/?h=integration-4.5&id=6a340b36b68463ddca2b088c398d94a067a00e82
>
> I'll resend it later or tomorrow.
>

Looks good to me!

-- 
Chris Murphy

