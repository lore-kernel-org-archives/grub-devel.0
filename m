Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciyFX-0003uN-W4
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2017 02:00:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45575)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ciyFV-0003uD-4t
	for grub-devel@gnu.org; Wed, 01 Mar 2017 02:00:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ciyFU-0000PP-BA
	for grub-devel@gnu.org; Wed, 01 Mar 2017 02:00:33 -0500
Received: from mail-qk0-x241.google.com ([2607:f8b0:400d:c09::241]:35524)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1ciyFU-0000PB-5z
	for grub-devel@gnu.org; Wed, 01 Mar 2017 02:00:32 -0500
Received: by mail-qk0-x241.google.com with SMTP id n127so8538095qkf.2
	for <grub-devel@gnu.org>; Tue, 28 Feb 2017 23:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=fEs69nLcRiVHemB0UPJVaUvKm+wU7puOgJz2SKfGi5w=;
	b=ifE0edI3jx/EtlnKJiBLpVPUV16y8e76BmaUWFG1SHhGydzSzE4tV+Q1/qhFie52SC
	gvExUP61nymbhlzlEPlMVsFkWJPyICgoM/XOUGvm5cgBiYoCyaTeYm2/jXjifEZQHKWY
	rjoRFHxEJKjVn6J/1XHE0Fthl8yT0rFseJuPROaaUKzZ1LL8CbulLUZU8kcOxRxdOi+E
	wLsWoGu8pI5/ZmUS0mYKSI8g/+VJMA7qeW/9IGlj/v+Wm+7fJH/sVNN5AbGpFL8CVQaj
	j9yssS57O6OoHGyjhvK4Jf695xiBZApFbxrnYZrlDnIUnB1MLYPXhLrT1+6ZYwha8q2k
	lIkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=fEs69nLcRiVHemB0UPJVaUvKm+wU7puOgJz2SKfGi5w=;
	b=YiMNhSEYWuoSeUhS7U1AQQDK9hIDSlrMzVbAe6rJTFGyfh8pdacRqdea2qaTp1joXN
	/0kHTBqHq8YC0PAZD02Q8+RuWnVcM01SP2kcaRHZ8KNxBRK12tmjCeOp0NQGvnBmpTR+
	81jldaXSDMDVaA7vNTZIPzRV7ohu4eKPoZrd7yq4dxmQnd2SQjJKGj3vZca6QmozlD6R
	o3JnhON26N2T4MZyea60hat73xfq+CygQMDTmslBbcFooiEIjXwplW3f6UzgzwHNtEWi
	1+IdnJcSq0Z6D4JnYRg9n8/x1ESQv+kbjF7Q42ebNIK37Sfdb93WFpaposXllg28XHT/
	zyyQ==
X-Gm-Message-State: AMke39kYn4Qbwe78A0VBlVS37PZxS+TZWa9wLhbz+ZJTS41sPkCa1vCf2RhLFARY1GOiU9kjR+pjyr4mDEvWQg==
X-Received: by 10.55.88.195 with SMTP id m186mr7745381qkb.173.1488351631151;
	Tue, 28 Feb 2017 23:00:31 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.41.131 with HTTP; Tue, 28 Feb 2017 23:00:30 -0800 (PST)
In-Reply-To: <CAOifn+0ZbGJFgF916_kOLL-iRX5-Ca_49dR9hozPXoR5EBZWfw@mail.gmail.com>
References: <CAOifn+0hvLNJvPBW-XRwDKUGNVOpxHKKKYEp4EYjKAKxOYO6Kw@mail.gmail.com>
	<CAOifn+0ZbGJFgF916_kOLL-iRX5-Ca_49dR9hozPXoR5EBZWfw@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Wed, 1 Mar 2017 10:00:30 +0300
Message-ID: <CAA91j0UAK8ihK0hrHJsr8a+UQ78Ri6XgKHyvWu+6NrQgCF_zCA@mail.gmail.com>
Subject: Re: 8250 memory mapped UART
To: The development of GNU GRUB <grub-devel@gnu.org>, gailu96@gmail.com
Cc: matthias.lange@kernkonzept.com
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::241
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
X-List-Received-Date: Wed, 01 Mar 2017 07:00:34 -0000

please test patches from Matthias Lange

https://lists.gnu.org/archive/html/grub-devel/2017-02/msg00104.html


On Wed, Mar 1, 2017 at 9:15 AM, Gailu Singh <gailu96@gmail.com> wrote:
> Hi Experts,
>
> I am using GRUB2 on intel apollo lake board. This board does not have IO
> mapped uart instead it has 8250 memory mapped UART.
>
> GRUB2 does not recognize memory mapped uart and gives error ("serial port
> COM0 not found). There is a 8250 memory mapped driver available in coreboot.
> Is it possible to port that driver to Grub2?
>
> Thanks
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

