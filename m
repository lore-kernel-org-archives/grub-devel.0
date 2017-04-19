Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d0u50-0000be-N6
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2017 14:11:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55594)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1d0u4y-0000bW-JB
	for grub-devel@gnu.org; Wed, 19 Apr 2017 14:11:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1d0u4v-0008If-EO
	for grub-devel@gnu.org; Wed, 19 Apr 2017 14:11:48 -0400
Received: from mail-lf0-x233.google.com ([2a00:1450:4010:c07::233]:36140)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1d0u4v-0008Hx-77
	for grub-devel@gnu.org; Wed, 19 Apr 2017 14:11:45 -0400
Received: by mail-lf0-x233.google.com with SMTP id c80so16767734lfh.3
	for <grub-devel@gnu.org>; Wed, 19 Apr 2017 11:11:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=sRxb5VmS5BxbrENWr5I/Jhl679Y0joz5UGwRk0Yq+Oo=;
	b=kGX/X2qb4TVcmJeb/VhGV0XhZ7wekVKiHwGbC8cYVzJXpb1QoN8FQzzYvFCLJRijZ6
	vgSXrcehO3zDsrHBfS/AHWeqziI0vwQOoP0v8ioX0+cEMAHO0JYv0h++U+sg/QXQISbF
	IK/XWZwRahiUWgAeWCz5ObYKucda+YT1+FrpOGBZlj8dsBjk46EdDJ27QdMLB3Czf+OM
	4WLBYGo70z09zGcg/CZc7+t8xkUKyCD0LWjZHICuPxSebuYaPt4m4Ji9Yf9W293DB4Wi
	FLwPd9qfuwiTf2xldUO3TPclDfceqSHz8m0CFOnNGdgEjqlepzZ715y6m2YbTEmpns3W
	+6jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=sRxb5VmS5BxbrENWr5I/Jhl679Y0joz5UGwRk0Yq+Oo=;
	b=Wq1YuF7+JHKblDVbVUigbP2yaYUDK4w+Upd3alYEU1DS5o1RxZ5bNF7c0LFUxhuvTU
	FvxNzGFUxSUAPyhQWvtRC3WrbWn7JkrGQfdWMhWhdq15cjEsQEHplMVGSPojjx/ry4Ab
	WMYZs3cz3vLjNgsloJ+eKFJj7KmXTAMiJKCEw8nZNN9ravFodHFL5aIUaZ/2LbH6ACXq
	QYtdy+/JxdpzqX0Zqq3ctTINucZ2Di61XECYLtudWXxNwm5pRwgY66KzmCEqDNdrifwW
	AaguEMBO/U6IV6bfTiGj/VVTi2CgO9g5CUZrQWpq3LmR+uFZBUmmy/QVkA4z58xMDEZE
	/iQg==
X-Gm-Message-State: AN3rC/6fWQUkazQU6iv/uVR9vN2Zk5A9SnYCcbSo6mofmalIrNAuBoWJ
	1pviWxD7eHHPqQkg
X-Received: by 10.46.5.211 with SMTP id 202mr1393853ljf.34.1492625503716;
	Wed, 19 Apr 2017 11:11:43 -0700 (PDT)
Received: from [192.168.1.5] (ppp109-252-90-38.pppoe.spdop.ru. [109.252.90.38])
	by smtp.gmail.com with ESMTPSA id g17sm202417ljd.23.2017.04.19.11.11.42
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 19 Apr 2017 11:11:43 -0700 (PDT)
Subject: Re: [PATCH] * grub-core/fs/udf.c: Add support for UUID
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1491849330-10140-1-git-send-email-pali.rohar@gmail.com>
	<20170419174839.GG18887@pali>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <4e6faeaf-904e-e7e1-627d-e825ce73e936@gmail.com>
Date: Wed, 19 Apr 2017 21:11:42 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <20170419174839.GG18887@pali>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4010:c07::233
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
X-List-Received-Date: Wed, 19 Apr 2017 18:11:49 -0000

19.04.2017 20:48, Pali Rohár пишет:
> Hi! I would like to remind this patch. It allows to use UUID of UDF
> partition in grub2. Linux tool blkid is already able to handle it, so it
> is possible to specify UUID of UDF partition in /etc/fstab.
> 
> UDF is filesystem used on optical disks (DVD), but also on hard disks as
> it is natively supported by Windows, Linux and Mac OS X kernels. Which
> is a good benefit for multi-boot environment.
> 
Yes, I wanted to review it, but did not have time. In any case we are in
complete freeze for next release, so it will have to wait until then.
Thank you for the patience.


