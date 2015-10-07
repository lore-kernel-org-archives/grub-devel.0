Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zk5Dl-0002z5-Us
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2015 03:02:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36016)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zjrxu-0002Ul-69
	for grub-devel@gnu.org; Wed, 07 Oct 2015 12:53:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zjrxp-0006IX-TD
	for grub-devel@gnu.org; Wed, 07 Oct 2015 12:53:18 -0400
Received: from mail-lb0-x230.google.com ([2a00:1450:4010:c04::230]:33279)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zjrxp-0006Hu-La
	for grub-devel@gnu.org; Wed, 07 Oct 2015 12:53:13 -0400
Received: by lbos8 with SMTP id s8so18242491lbo.0
	for <grub-devel@gnu.org>; Wed, 07 Oct 2015 09:53:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-type:content-transfer-encoding;
	bh=GX0v3V3J6cVKBSbHnaM9WEPHlH+tzqj9qYaW2gqzuXk=;
	b=tByTO4ztOx11Z558Lq+cnI9bvU3EvG5AubAZ1pkCyRsRBG8EW6194/k7+3lxTZDLjn
	+/tgnq1qzpnSlbqzkmHzXo1XSPT8fdNMvHBTIrL4NufwxzkAERkg0v2KIosf+irBnjtr
	nAyMNAN0Qo7OehgxM77aeTT0QcEsnKRFd45n9xk0jTryJRRUxAyQH34bm38Dg+ANb7zh
	36LEnbXvdiGvpx/qhXM7hNcqP3AK3+EjbG7+ns7lW5zxdmRho5sJElxsaxWno6vfd9x1
	O+dDjcqxSidnHNd4uN47YmnitmzzkmsTTLYFl9MEyuED6BUIIWVO/IbPuhsHxYN9RAy5
	DClQ==
X-Received: by 10.112.137.169 with SMTP id qj9mr1202168lbb.34.1444236792900;
	Wed, 07 Oct 2015 09:53:12 -0700 (PDT)
Received: from [192.168.1.43] (ppp91-76-142-206.pppoe.mtu-net.ru.
	[91.76.142.206]) by smtp.gmail.com with ESMTPSA id
	rs1sm3779542lbb.21.2015.10.07.09.53.11
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 07 Oct 2015 09:53:12 -0700 (PDT)
Subject: Re: [PATCH] sparc64 - use correct drive name within
	grub_util_sparc_setup
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1444152103-140147-1-git-send-email-eric.snowberg@oracle.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56154DF7.6030601@gmail.com>
Date: Wed, 7 Oct 2015 19:53:11 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.3.0
MIME-Version: 1.0
In-Reply-To: <1444152103-140147-1-git-send-email-eric.snowberg@oracle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::230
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
X-List-Received-Date: Wed, 07 Oct 2015 16:53:19 -0000

06.10.2015 20:21, Eric Snowberg пишет:
> Incorrect drive name was being passed into grub_util_sparc_setup,
> causing the grub-install to fail.
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> ---
>   util/grub-install.c |    2 +-
>   1 files changed, 1 insertions(+), 1 deletions(-)
>
> diff --git a/util/grub-install.c b/util/grub-install.c
> index df5c7e5..eabd6de 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -1698,7 +1698,7 @@ main (int argc, char *argv[])
>   	/*  Now perform the installation.  */
>   	if (install_bootsector)
>   	  grub_util_sparc_setup (platdir, "boot.img", "core.img",
> -				 install_device, force,
> +				 install_drive, force,
>   				 fs_probe, allow_floppy,
>   				 0 /* unused */ );
>   	break;
>

Applied. Thanks!

