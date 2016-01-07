Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aHIbJ-0006Ti-PS
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2016 17:00:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44243)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fdmanana@gmail.com>) id 1aHG3O-0007Nu-Hk
	for grub-devel@gnu.org; Thu, 07 Jan 2016 14:16:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fdmanana@gmail.com>) id 1aHG3N-00018K-LE
	for grub-devel@gnu.org; Thu, 07 Jan 2016 14:16:58 -0500
Received: from mail-io0-x230.google.com ([2607:f8b0:4001:c06::230]:36173)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fdmanana@gmail.com>) id 1aHG3N-000182-Fx
	for grub-devel@gnu.org; Thu, 07 Jan 2016 14:16:57 -0500
Received: by mail-io0-x230.google.com with SMTP id g73so64711239ioe.3
	for <grub-devel@gnu.org>; Thu, 07 Jan 2016 11:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:reply-to:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=/OVWw2WEj0Ql36MgTTAc7rJFb2i0wNYzY0HJe96ya4w=;
	b=sIodtdXNcgAq1XgoMJ79j/e7Eoe4QIzUPjcu/wru35TMWBM1An/qoWLl00JOfnxsMx
	4E2c3a9iobzt4ld59RuGSclgGENrWCVMJlbXVbf2Qe3+c9BADd885HK25vQBg0se30nP
	xn7L3tA4HL6k0MXAuHCn5alfS/ILIGd2qBxINaj+704OI9T+DFxc6jdRH35ek4dSaYWg
	756JuabjgPsc5duOoebhHa03fnl/WpYnnUNLgEBEczJfH53v+5dp65rXMlwFU9Xam5Vk
	gmO2oUCGQJ7n2wQFMm64srbaNf+FNZBIBCPQWPbG0/Tsfmu89acx/C+YInIcCMx5F8sG
	8/GQ==
MIME-Version: 1.0
X-Received: by 10.107.133.143 with SMTP id p15mr48534609ioi.58.1452194216950; 
	Thu, 07 Jan 2016 11:16:56 -0800 (PST)
Received: by 10.36.192.134 with HTTP; Thu, 7 Jan 2016 11:16:56 -0800 (PST)
In-Reply-To: <568EB86F.7070800@gmail.com>
References: <568EB86F.7070800@gmail.com>
Date: Thu, 7 Jan 2016 19:16:56 +0000
Message-ID: <CAL3q7H5VsDHfwwnoHc9_N9cg1KrtFro6gW59-XRoPj_orUyKVw@mail.gmail.com>
Subject: Re: btrfs trim erases bootloader area
From: Filipe Manana <fdmanana@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::230
X-Mailman-Approved-At: Thu, 07 Jan 2016 17:00:08 -0500
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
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
X-List-Received-Date: Thu, 07 Jan 2016 19:16:59 -0000

On Thu, Jan 7, 2016 at 7:11 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> As discussed on opensuse-factory list, running fstrim on btrfs erases
> bootloader area, rendering system unbootable. See
>
> https://lists.opensuse.org/opensuse-factory/2016-01/msg00067.html
> https://lists.opensuse.org/opensuse-factory/2016-01/msg00090.html
>
> and follow-ups that demonstrate that beginning of device gets zeroed out.
>
> Not sure what we can do, but from GRUB side I can only see disabling
> embedding support on btrfs entirely.

Try this (sent to the btrfs mailing list yesterday):

http://git.kernel.org/cgit/linux/kernel/git/fdmanana/linux.git/commit/?h=integration-4.5&id=7b6cb6618b45bb383f9336ec89df5f1f31f9935b

thanks

>
>
> --
> To unsubscribe from this list: send the line "unsubscribe linux-btrfs" in
> the body of a message to majordomo@vger.kernel.org
> More majordomo info at  http://vger.kernel.org/majordomo-info.html



-- 
Filipe David Manana,

"Reasonable men adapt themselves to the world.
 Unreasonable men adapt the world to themselves.
 That's why all progress depends on unreasonable men."

