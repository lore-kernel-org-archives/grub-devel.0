Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XHsh4-0000rJ-57
	for mharc-grub-devel@gnu.org; Thu, 14 Aug 2014 06:55:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50037)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1XHsgw-0000pp-AS
	for grub-devel@gnu.org; Thu, 14 Aug 2014 06:55:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1XHsgq-0007gr-Aw
	for grub-devel@gnu.org; Thu, 14 Aug 2014 06:55:34 -0400
Received: from mail-oa0-x22b.google.com ([2607:f8b0:4003:c02::22b]:41909)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1XHsgq-0007gk-1n
	for grub-devel@gnu.org; Thu, 14 Aug 2014 06:55:28 -0400
Received: by mail-oa0-f43.google.com with SMTP id i7so800987oag.16
	for <grub-devel@gnu.org>; Thu, 14 Aug 2014 03:55:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=LvseGNeptPDa/VqeIeLef1DVuIqrrHeUyomj5391/Dw=;
	b=XOYcE9aicqg/7SaUBkUD44QPgMp4cZKorHjyKLn0foMTxAWACXlSV9Rq2z1RjgnzHz
	IDGFgsc+i7W3dR3VJm9iy/g7IhV9lJNWlnq2WX8BYJKhqv4zvGZjwDzGasGARmvQBzOy
	wK6RvkxXxW9HCN6SKfhzBa6aVVGS2zQ9vaaLF1muGI8qowujEx7fk2K93pTQtJDY7TYO
	Fcqgo6b1R1hSyHd2iJSeDVW6+47L5oKzG9Jn0E8GOIp/4nTCErDdxM6645o8lx5VauAI
	wcuKDh6y7371YEYgfLRkseaz90ddlkN07i3i5P+FIXD+F70nbM0NXNBA9fzkvsS2YA2f
	uMHg==
X-Received: by 10.60.45.234 with SMTP id q10mr11614483oem.25.1408013727411;
	Thu, 14 Aug 2014 03:55:27 -0700 (PDT)
Received: from linux-dsax.tai.apac.novell.com ([130.57.30.250])
	by mx.google.com with ESMTPSA id wa9sm6868389oeb.6.2014.08.14.03.55.24
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 14 Aug 2014 03:55:26 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Thu, 14 Aug 2014 18:50:00 +0800
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] Fix incorrect address reference in btrfs
Message-ID: <20140814105000.GA26305@linux-dsax.tai.apac.novell.com>
References: <1408011465-25794-1-git-send-email-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1408011465-25794-1-git-send-email-mchang@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::22b
Cc: Takashi Iwai <tiwai@suse.de>, Jeff Mahoney <jeffm@suse.com>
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
X-List-Received-Date: Thu, 14 Aug 2014 10:55:40 -0000

CC Takashi and Jeff

On Thu, Aug 14, 2014 at 06:17:45PM +0800, Michael Chang wrote:
> We encountered a weird random kernel initrd unpacking error on btrfs
> and finally found it was caused by incorrect address reference in range
> check for type GRUB_BTRFS_EXTENT_REGULAR and the entire result is
> unpredictable.
> 
> This is a quick fix to make the address reference to the
> grub_btrfs_entent_data structure correctly, not the pointer variable
> to it.
> 
> Any suggestions to this patch is welcome.
> ---
>  grub-core/fs/btrfs.c |    2 +-
>  1 files changed, 1 insertions(+), 1 deletions(-)
> 
> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> index f7b6c15..95a8fa6 100644
> --- a/grub-core/fs/btrfs.c
> +++ b/grub-core/fs/btrfs.c
> @@ -1051,7 +1051,7 @@ grub_btrfs_extent_read (struct grub_btrfs_data *data,
>  
>  	  data->extend = data->extstart + grub_le_to_cpu64 (data->extent->size);
>  	  if (data->extent->type == GRUB_BTRFS_EXTENT_REGULAR
> -	      && (char *) &data->extent + elemsize
> +	      && (char *) data->extent + elemsize
>  	      >= (char *) &data->extent->filled + sizeof (data->extent->filled))
>  	    data->extend =
>  	      data->extstart + grub_le_to_cpu64 (data->extent->filled);
> -- 
> 1.7.3.4
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

