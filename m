Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZtfP0-0001Bg-3V
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2015 12:29:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46763)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gaumless@gmail.com>) id 1ZteCq-0006hs-Ts
	for grub-devel@gnu.org; Tue, 03 Nov 2015 11:13:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gaumless@gmail.com>) id 1ZteCp-00039u-Sq
	for grub-devel@gnu.org; Tue, 03 Nov 2015 11:13:08 -0500
Received: from mail-ig0-x22b.google.com ([2607:f8b0:4001:c05::22b]:37583)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gaumless@gmail.com>) id 1ZteCp-00038z-Fx
	for grub-devel@gnu.org; Tue, 03 Nov 2015 11:13:07 -0500
Received: by igbhv6 with SMTP id hv6so15743457igb.0
	for <grub-devel@gnu.org>; Tue, 03 Nov 2015 08:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	bh=WZC+YDpjAxY/5nqmqSEnnZ+IOU7uTEGoqhrJJQOwHW8=;
	b=Oj+4PlV+Pt9zgX5zNc9iyg5SUW39Bw6cfkPF4bMK7/7h9wrkinCADTuScgWGAt68WR
	AZm2Y+4ESk3RMa3WYiVxQGOs3koFW9jDgDOFXTnce+2HgaQReIDf/xxCgtJ3T7DSdjfV
	2sn2vxEeYlcDe1XLYdNx14YHTQ2xYdOTH8YbDEOKhSXoKJxM0Nwi9fEoIm0U/eGq5hkl
	Nd/HwBwJVrwkllRv42JMOq0FbjPusuyMi2Sg08BYHCJ2IfSADfarZCQZRzea4LW5cAYF
	0YMQdeLyZ80kvbCOeGNceOmeODNpPymEmrg6wqUX2NQUrNxBzMf5dc87Ts0ZfOgNU3se
	PVBQ==
X-Received: by 10.50.78.101 with SMTP id a5mr17669183igx.81.1446567186640;
	Tue, 03 Nov 2015 08:13:06 -0800 (PST)
MIME-Version: 1.0
Received: by 10.36.127.10 with HTTP; Tue, 3 Nov 2015 08:12:47 -0800 (PST)
In-Reply-To: <56362757.3070801@gmail.com>
References: <56362757.3070801@gmail.com>
From: Martin Roth <gaumless@gmail.com>
Date: Tue, 3 Nov 2015 09:12:47 -0700
Message-ID: <CA+e+Ov7b_Mprdc20qLcha=HtN8Jde_-BU==9garVSX4qT4MTFg@mail.gmail.com>
Subject: Re: [coreboot] Dell Dimension 8300 reboots when grub2 cbfs module is
	loaded
To: Andrei Borzenkov <arvidjaar@gmail.com>,
	Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c05::22b
X-Mailman-Approved-At: Tue, 03 Nov 2015 12:29:45 -0500
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	coreboot <coreboot@coreboot.org>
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
X-List-Received-Date: Tue, 03 Nov 2015 16:13:10 -0000

Thanks Andrei,

Vladimir, what do you think?

Martin

On Sun, Nov 1, 2015 at 7:53 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> I was debugging problem reported by user on Dell Dimension 8300 - it
> rebooted when doing "ls -l". It turned out, the problem was triggered by
> loading cbfs which probed for header. System has 2GB memory, and attempt to
> read from address 0xffffffff caused instant reboot. 0xffffffff was returned
> by read from non-existing address 0xfffffffc.
>
> The proof of concept patch below avoids it, but I wonder what the proper fix
> is.
>
> diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c
> index a34eb88..a5a2fde 100644
> --- a/grub-core/fs/cbfs.c
> +++ b/grub-core/fs/cbfs.c
> @@ -344,8 +344,9 @@ init_cbfsdisk (void)
>
>    ptr = *(grub_uint32_t *) 0xfffffffc;
>    head = (struct cbfs_header *) (grub_addr_t) ptr;
> +  grub_dprintf ("cbfs", "head=%p\n", head);
>
> -  if (!validate_head (head))
> +  if (0xffffffff - ptr < sizeof (*head) || !validate_head (head))
>      return;
>
>    cbfsdisk_size = ALIGN_UP (grub_be_to_cpu32 (head->romsize),
>
>
> --
> coreboot mailing list: coreboot@coreboot.org
> http://www.coreboot.org/mailman/listinfo/coreboot

