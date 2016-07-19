Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bPVpM-00089L-8G
	for mharc-grub-devel@gnu.org; Tue, 19 Jul 2016 10:16:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38576)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1bPVpK-00089F-DK
	for grub-devel@gnu.org; Tue, 19 Jul 2016 10:16:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1bPVpJ-0007Us-EB
	for grub-devel@gnu.org; Tue, 19 Jul 2016 10:16:50 -0400
Received: from mail-pa0-x244.google.com ([2607:f8b0:400e:c03::244]:34749)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1bPVpJ-0007Uc-6O
	for grub-devel@gnu.org; Tue, 19 Jul 2016 10:16:49 -0400
Received: by mail-pa0-x244.google.com with SMTP id hh10so1439414pac.1
	for <grub-devel@gnu.org>; Tue, 19 Jul 2016 07:16:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:subject:references:cc:to:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=3J3lb+YyY88m2vGmpAAhfndPeNj8WsC9n9OGV/xW0ZA=;
	b=fLxuwwCiL6jL4GHtSaRZOjzzjbSPvayiX+SJW13yjS6qBb8P6UO27lVDi4DJVgykeq
	+5pj6JgKgffbQlfAI8u64rRhOInaK7sYhnYoxaxWQRWaQizzCZelw9dIF4fbl82nlWcU
	pmd73Fhjaoj7sZZ+CIfsJyOib7blcDcOJKX8fq1sdbMIwbyktUmZ/L2WJk6h+AQsQXvc
	91egtchosptxo/4Ka/Xp7jQV2qCLW2KRtkYbzdmEqRwFYaqGxRalBak4hC7Uo7hMur6c
	dzplLV/UIXnkL0SgI2RGRg8ma/mwjw18+avKNpzrvMZLdiJ0X10/H7EsFk8SBMuQEAD/
	iZUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:from:subject:references:cc:to:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=3J3lb+YyY88m2vGmpAAhfndPeNj8WsC9n9OGV/xW0ZA=;
	b=gLDsR9bznfqIHFWOTfz5NkJMLC+9XKhWD/fQMKDHPcnl8pQuZks74V4wZLpmfPbJ+l
	L2V0PTKwBDf3ut1g2e33pdgRcE8kJUb48WJ58AQ9kq2w3wjV6vAX56GsYyG3nutTCuSk
	iGa/mdiDt3HlI5SQpJuQayLk5cjmRgeNjzmBQlipfXDtypHppweWIa6vRdGazWVRoQ5I
	W+8WpZQclrtsM1Aur/6//Yrvh9mA6FiNQLTU2mdGSpCPX2Bap4DItvvFD24DBBDvK2Fl
	jbRDqBrcKUA7D16xv7O1qdQk8gFF1mT7gBQSQuzSJQKMcmc0hNqfuP242VMDcstMkxtk
	OnwA==
X-Gm-Message-State: ALyK8tID9cZ1OYkT3ZhHS3AKE/E0dbnoFFi97/o3WFtyarC1egggPVj8j/CzQ4MR8OsLug==
X-Received: by 10.66.47.196 with SMTP id f4mr65447069pan.126.1468937808352;
	Tue, 19 Jul 2016 07:16:48 -0700 (PDT)
Received: from ?IPv6:2601:602:9c00:cf41:a15c:1ca:cdf1:57a3?
	([2601:602:9c00:cf41:a15c:1ca:cdf1:57a3])
	by smtp.googlemail.com with ESMTPSA id
	72sm5632836pfs.51.2016.07.19.07.16.47
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 19 Jul 2016 07:16:47 -0700 (PDT)
From: Nick Vinson <nvinson234@gmail.com>
Subject: Re: [GRUB PARTUUID PATCH 2/2] Update grub script template files
References: <cover.1466385925.git.nvinson234@gmail.com>
	<db158d26cd280c68e946072e80a14a54a4ed1eab.1466385925.git.nvinson234@gmail.com>
	<20160719140705.18303-1-nvinson234@gmail.com>
Cc: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Message-ID: <c0863726-6dfd-9e43-7f0d-e4f8ae0b7417@gmail.com>
Date: Tue, 19 Jul 2016 07:16:43 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <20160719140705.18303-1-nvinson234@gmail.com>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400e:c03::244
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 19 Jul 2016 14:16:51 -0000

My apologies.  It looks like most of my reply was cut-off when this
email was sent.  I'm pasting the missing part below.

Thanks,
Nicholas Vinson

> I found a minor error in my original patch for 10_linux.in.  I created the patch
> below to fix it.  My apologies for not noticing it in the original
> submission.

On 07/19/2016 07:07 AM, Nicholas Vinson wrote:
> Thanks,
> Nicholas Vinson
> 
> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
> ---
> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> index 5a78513..dc9bab0 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -224,11 +224,11 @@ while [ "x$list" != "x" ] ; do
>    elif test -z "${initramfs}" ; then
>      # "UUID=" and "ZFS=" magic is parsed by initrd or initramfs.  Since there's
>      # no initrd or builtin initramfs, it can't work here.  However, if
>      # GRUB_DEVICE_PARTUUID is not empty we can use that here if
>      # GRUD_DISABLE_LINUX_UUID is not set to true.
> -    if [ "x${GRUB_DISABLE_LINUX_UUID}" != "xtrue" ]
> +    if [ "x${GRUB_DISABLE_LINUX_UUID}" != "xtrue" ]	\
>          && [ "x${GRUB_DEVICE_PARTUUID}" != "x" ]; then
>          linux_root_device_thisversion="PARTUUID=${GRUB_DEVICE_PARTUUID}"
>      else
>          linux_root_device_thisversion=${GRUB_DEVICE}
>      fi
> 

