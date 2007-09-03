Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ISIrU-0003KE-P0
	for mharc-grub-devel@gnu.org; Mon, 03 Sep 2007 16:49:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ISIrT-0003JX-Ie
	for grub-devel@gnu.org; Mon, 03 Sep 2007 16:49:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ISIrR-0003Hz-PS
	for grub-devel@gnu.org; Mon, 03 Sep 2007 16:49:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ISIrR-0003Hw-L3
	for grub-devel@gnu.org; Mon, 03 Sep 2007 16:49:29 -0400
Received: from ns39764.ovh.net ([91.121.25.85] helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1ISIrQ-0000Sj-Sy
	for grub-devel@gnu.org; Mon, 03 Sep 2007 16:49:29 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by kotoba.storever.com (Postfix) with ESMTP id 9A9E93EBEA;
	Mon,  3 Sep 2007 22:50:01 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: grub-devel@gnu.org
Date: Mon, 3 Sep 2007 22:49:26 +0200
User-Agent: KMail/1.9.4
References: <000001c7811e$9f928490$030010ac@ozeki>
In-Reply-To: <000001c7811e$9f928490$030010ac@ozeki>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200709032249.26299.okuji@enbug.org>
X-Detected-Kernel: Linux 2.6 (newer, 3)
Cc: Hitoshi Ozeki <h-ozeki@ck2.so-net.ne.jp>
Subject: Re: GRUB 1.95 cannot read the ufs filesystem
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
X-List-Received-Date: Mon, 03 Sep 2007 20:49:32 -0000

On Tuesday 17 April 2007 20:31, Hitoshi Ozeki wrote:
> In addition, ufs filesystem has no label.
>
> ----begin-------------------------------
> static struct grub_fs grub_ufs_fs =
>   {
>     .name = "ufs",
>     .dir = grub_ufs_dir,
>     .open = grub_ufs_open,
>     .read = grub_ufs_read,
>     .close = grub_ufs_close,
>     .label = grub_ufs_label,
>     .next = 0
>   };
> ----end---------------------------------
>
> The '.label' should set to 0.
> On the original code, The 'label' function returns the invalid pointer,
> so the 'ls -l' command gets wrong.

That is right, but I think UFS2 supports a volume name. Does anybody know it?

Thanks,
Okuji


