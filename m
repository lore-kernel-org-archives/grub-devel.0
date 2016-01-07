Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aHJoj-0005cb-D1
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2016 18:18:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48725)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1aHIgi-0002os-JV
	for grub-devel@gnu.org; Thu, 07 Jan 2016 17:05:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1aHIgh-0003vo-LA
	for grub-devel@gnu.org; Thu, 07 Jan 2016 17:05:44 -0500
Received: from mail-ig0-x236.google.com ([2607:f8b0:4001:c05::236]:34475)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1aHIgh-0003vd-DB
	for grub-devel@gnu.org; Thu, 07 Jan 2016 17:05:43 -0500
Received: by mail-ig0-x236.google.com with SMTP id ik10so66383010igb.1
	for <grub-devel@gnu.org>; Thu, 07 Jan 2016 14:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:cc:content-type;
	bh=n4+43od/SRvHckSz7qtxIgm0EjB7TfbA+eonbiD3HX4=;
	b=0gJdXUXkxckPeoX/b1efalXCUuzf8OHALQ3aClkyQCG+oHkaNn3FCavMXzzmfsQdW8
	XsH/dX5/jIS2N4BMqxRBHwBQk5bK0SBKYxvRkdeICsLMLA5QzzTB7XJV2Hu07ZhTlZ2I
	0wZMVO1RXO2hSVTYltUycY2Cab5PUmaMLvCgdp14EnPGB+Kex4BkfKFbvoqbf/SysJVu
	2GZ6Yl+peplBhzFUuQc+5NtDRZDrr/9AZFuTlz92T/mGyV6LC3h4CCIu6mkWVI6kQxgq
	VYextIFuvYFCqmgmu5vmaW3dOzkHIhb0NUIM+ZSzT6YaZ52KZVgkEAU/eOBhTc7G2jPF
	MgqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=n4+43od/SRvHckSz7qtxIgm0EjB7TfbA+eonbiD3HX4=;
	b=GmoT9/pXnZANXaVaebzKruxoOasKbw6ltelv9xP2ouH3e2XZmAHWNhwS+JYWloiqSe
	eKlREcCW3skoAPKT3pcJNkWnCHSbR6iym4qP8l21GTKbwYE/bpjTVf+Mo/8JxBfhmBF+
	aoxU20TejoSLInnRIeL4n8VOt6amzt3OLHbASzqr0xURpHHzkisk/nR40ELyDwt39FIl
	np5R6+DiF6RNRwWBcgRyr80VFK+sCpEnPm9BojbJRhW45KgUBvIdbzKzBPDkTora4FOi
	A3z4A9+V+Th5zpo9WDOq07T4SdORp7+/nAXibO3aZ5gTpB5+MbE1Ino4VO76v/vNFXLz
	tNIg==
X-Gm-Message-State: ALoCoQl0AZQJQFTW0Xkf3gbuSA8Uv6m3JRPGQfpgRrOLU7x6Jo6a93UNcQdC/DIrjAMP1wmmHbgqA8tQlavLULlK2UPVeANWzQ==
MIME-Version: 1.0
X-Received: by 10.50.147.73 with SMTP id ti9mr17100685igb.36.1452204342320;
	Thu, 07 Jan 2016 14:05:42 -0800 (PST)
Sender: chris@colorremedies.com
Received: by 10.36.217.77 with HTTP; Thu, 7 Jan 2016 14:05:42 -0800 (PST)
X-Originating-IP: [2601:282:702:b65c:8035:cc48:1d8a:cd79]
In-Reply-To: <CAL3q7H5VsDHfwwnoHc9_N9cg1KrtFro6gW59-XRoPj_orUyKVw@mail.gmail.com>
References: <568EB86F.7070800@gmail.com>
	<CAL3q7H5VsDHfwwnoHc9_N9cg1KrtFro6gW59-XRoPj_orUyKVw@mail.gmail.com>
Date: Thu, 7 Jan 2016 15:05:42 -0700
X-Google-Sender-Auth: dE6bxKtP-yDtaMZgkaZVHtFgZ28
Message-ID: <CAJCQCtTCx4MBQyxNTyq1EpbxHTvuQrjJPehNR4jqw=9ZZu98Tg@mail.gmail.com>
Subject: Re: btrfs trim erases bootloader area
From: Chris Murphy <lists@colorremedies.com>
To: fdmanana@gmail.com
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::236
X-Mailman-Approved-At: Thu, 07 Jan 2016 18:18:04 -0500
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
X-List-Received-Date: Thu, 07 Jan 2016 22:05:45 -0000

On Thu, Jan 7, 2016 at 12:16 PM, Filipe Manana <fdmanana@gmail.com> wrote:
> On Thu, Jan 7, 2016 at 7:11 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>> As discussed on opensuse-factory list, running fstrim on btrfs erases
>> bootloader area, rendering system unbootable. See
>>
>> https://lists.opensuse.org/opensuse-factory/2016-01/msg00067.html
>> https://lists.opensuse.org/opensuse-factory/2016-01/msg00090.html
>>
>> and follow-ups that demonstrate that beginning of device gets zeroed out.
>>
>> Not sure what we can do, but from GRUB side I can only see disabling
>> embedding support on btrfs entirely.
>
> Try this (sent to the btrfs mailing list yesterday):
>
> http://git.kernel.org/cgit/linux/kernel/git/fdmanana/linux.git/commit/?h=integration-4.5&id=7b6cb6618b45bb383f9336ec89df5f1f31f9935b
>
> thanks

The description is a bit confusing by referring to MBR, which mainly
exists only at LBA 0. In the case of extended partitions, the EBR
(using the same MBR format) is still outside the LBA range for Btrfs
to apply fitrim ioctl. The VBR however, would be inside that range,
and it's that 64KiB bootloader pad Btrfs reserves that's being
inadvertently obliterated. Correct?



Chris Murphy

