Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zk5Hy-0006jZ-JM
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2015 03:06:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49131)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZjkCr-0005CQ-PE
	for grub-devel@gnu.org; Wed, 07 Oct 2015 04:36:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZjkCh-000515-SR
	for grub-devel@gnu.org; Wed, 07 Oct 2015 04:36:05 -0400
Received: from mail-vk0-x22a.google.com ([2607:f8b0:400c:c05::22a]:35610)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZjkCh-00050u-OF
	for grub-devel@gnu.org; Wed, 07 Oct 2015 04:36:03 -0400
Received: by vkao3 with SMTP id o3so6348780vka.2
	for <grub-devel@gnu.org>; Wed, 07 Oct 2015 01:36:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=P2TgCoueP29UtNwCbvZXdDsNn2pY0C8b9wSwDwVkjMU=;
	b=KfR2WtnrzipUAlzcKvTbjlhb2NdiI7ymJv9KeUXpJ7Qp40HuwPa3QEEtWTcjjE7rWj
	CCpjQvb9Yz0EvKGGWq6zNKGsP+F3OtSBWsiimlkLOkyUR7qbWPycEuLFydSm34i3LtgY
	/mcqkEB5z0JqQA5vJm/Z7FLKiYOS2Hi5S40q/Nd5fODRZtw8KhVn/+hhWE2zKBahqtjV
	M0MC14lA+0s3KXGX2JnJMrnyXERBlTduGSdyszIZLwJ87zAgd3pT3qGAID6JHW8VonPR
	rxKI9rHNleq05xlM/Ke7oZcMqWvTYCQRCCOicQIgohyUYsgDxkHlHnssK//XON521zk9
	rbBQ==
MIME-Version: 1.0
X-Received: by 10.31.33.134 with SMTP id h128mr25701766vkh.138.1444206963227; 
	Wed, 07 Oct 2015 01:36:03 -0700 (PDT)
Received: by 10.103.80.27 with HTTP; Wed, 7 Oct 2015 01:36:03 -0700 (PDT)
In-Reply-To: <1444153184-252565-1-git-send-email-eric.snowberg@oracle.com>
References: <1444153184-252565-1-git-send-email-eric.snowberg@oracle.com>
Date: Wed, 7 Oct 2015 11:36:03 +0300
Message-ID: <CAA91j0WMXOr6YYwExEeXrmrzBpsUQEX01_0F4AOhj8AqtsOV9Q@mail.gmail.com>
Subject: Re: [PATCH] sparc64: boot performance improvements
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c05::22a
Cc: Eric Snowberg <eric.snowberg@oracle.com>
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
X-List-Received-Date: Wed, 07 Oct 2015 08:36:15 -0000

On Tue, Oct 6, 2015 at 8:39 PM, Eric Snowberg <eric.snowberg@oracle.com> wrote:
> Keep of devices open.  This can save 6 - 7 seconds per open call and
> can decrease boot times from over 10 minutes to 29 seconds on
> larger SPARC systems.  The open/close calls with some vendors'
> SAS controllers cause the entire card to be reinitialized after
> each close.
>

Is it necessary to close these handles before launching kernel? It
sounds like it can accumulate quite a lot of them - are there any
memory limits/restrictions? Also your patch is rather generic and so
applies to any IEEE1275 platform, I think some of them may have less
resources. Just trying to understand what run-time cost is.

> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> ---
>  grub-core/kern/ieee1275/ieee1275.c |   39 ++++++++++++++++++++++++++++++++++++
>  1 files changed, 39 insertions(+), 0 deletions(-)
>
> diff --git a/grub-core/kern/ieee1275/ieee1275.c b/grub-core/kern/ieee1275/ieee1275.c
> index 9821702..30f973b 100644
> --- a/grub-core/kern/ieee1275/ieee1275.c
> +++ b/grub-core/kern/ieee1275/ieee1275.c
> @@ -19,11 +19,24 @@
>
>  #include <grub/ieee1275/ieee1275.h>
>  #include <grub/types.h>
> +#include <grub/misc.h>
> +#include <grub/list.h>
> +#include <grub/mm.h>
>
>  #define IEEE1275_PHANDLE_INVALID  ((grub_ieee1275_cell_t) -1)
>  #define IEEE1275_IHANDLE_INVALID  ((grub_ieee1275_cell_t) 0)
>  #define IEEE1275_CELL_INVALID     ((grub_ieee1275_cell_t) -1)
>
> +struct grub_of_opened_device
> +{
> +  struct grub_of_opened_device *next;
> +  struct grub_of_opened_device **prev;
> +  grub_ieee1275_ihandle_t ihandle;
> +  char *path;
> +};
> +
> +static struct grub_of_opened_device *grub_of_opened_devices;
> +
>
>
>  int
> @@ -452,6 +465,18 @@ grub_ieee1275_open (const char *path, grub_ieee1275_ihandle_t *result)
>    }
>    args;
>
> +  struct grub_of_opened_device *dev;
> +
> +  FOR_LIST_ELEMENTS(dev, grub_of_opened_devices)
> +    if (grub_strcmp(dev->path, path) == 0)
> +      break;
> +
> +  if (dev)
> +  {
> +    *result = dev->ihandle;
> +    return 0;
> +  }
> +
>    INIT_IEEE1275_COMMON (&args.common, "open", 1, 1);
>    args.path = (grub_ieee1275_cell_t) path;
>
> @@ -460,6 +485,11 @@ grub_ieee1275_open (const char *path, grub_ieee1275_ihandle_t *result)
>    *result = args.result;
>    if (args.result == IEEE1275_IHANDLE_INVALID)
>      return -1;
> +
> +  dev = grub_zalloc(sizeof(struct grub_of_opened_device));

Error check

> +  dev->path = grub_strdup(path);

Ditto

> +  dev->ihandle = args.result;
> +  grub_list_push(GRUB_AS_LIST_P (&grub_of_opened_devices), GRUB_AS_LIST (dev));
>    return 0;
>  }
>
> @@ -473,6 +503,15 @@ grub_ieee1275_close (grub_ieee1275_ihandle_t ihandle)
>    }
>    args;
>
> +  struct grub_of_opened_device *dev;
> +
> +  FOR_LIST_ELEMENTS(dev, grub_of_opened_devices)
> +    if (dev->ihandle == ihandle)
> +      break;
> +
> +  if (dev)
> +    return 0;
> +

How can we come here (i.e. can we get open handle without grub_ieee1275_open)?

>    INIT_IEEE1275_COMMON (&args.common, "close", 1, 0);
>    args.ihandle = ihandle;
>
> --
> 1.7.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

