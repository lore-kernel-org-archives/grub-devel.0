Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBFQG-0000lY-LO
	for mharc-grub-devel@gnu.org; Tue, 24 Jun 2008 16:47:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBFQE-0000iP-2V
	for grub-devel@gnu.org; Tue, 24 Jun 2008 16:47:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBFQC-0000gy-GW
	for grub-devel@gnu.org; Tue, 24 Jun 2008 16:47:25 -0400
Received: from [199.232.76.173] (port=50457 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBFQC-0000gt-EV
	for grub-devel@gnu.org; Tue, 24 Jun 2008 16:47:24 -0400
Received: from ns39764.ovh.net ([91.121.25.85]:58256 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1KBFQB-0003go-Rp
	for grub-devel@gnu.org; Tue, 24 Jun 2008 16:47:24 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 6EC913D992
	for <grub-devel@gnu.org>; Tue, 24 Jun 2008 22:51:37 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 24 Jun 2008 22:47:19 +0200
User-Agent: KMail/1.9.9
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
In-Reply-To: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200806242247.19811.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Loading windows in macbook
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
X-List-Received-Date: Tue, 24 Jun 2008 20:47:26 -0000

On Tuesday 24 June 2008 22:11:18 Bean wrote:
> This patch fix two problem that can cause problem for grub-pc in macbook.
>
> 1, In grub-setup, we should skip the first 1024 bytes when comparing
> data, as it have previously made change to the buffer with
> install_dos_part and install_bsd_part, cause the comparison to fail.
> This problem is not showed if the loader can be embedded in mbr.
>
> 2. Macbook will halt if we disable a20, so I add a new option
> --keep-a20 to keep the a20 gate open.
>
> With this patch, you can chainload windows with the following command:
>
> set root=(hd0,4)
> chainloader --keep-a20 +1
> boot

Generally speaking, it is a bad idea to make this kind of option, since most 
users don't understand why, and it is a nightmare for distributors to make 
this working correctly (when should it be enabled?).

So please try to find a way to detect the right behavior for given hardware 
automatically rather than asking the user to do so. Usually, there should be 
some data in the BIOS to identify the vendor or something.

Okuji


