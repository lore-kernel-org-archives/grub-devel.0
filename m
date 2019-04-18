Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hH8kx-0005Ob-L2
	for mharc-grub-devel@gnu.org; Thu, 18 Apr 2019 11:15:19 -0400
Received: from eggs.gnu.org ([209.51.188.92]:40449)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <xypron.glpk@gmx.de>) id 1hH8ku-0005Mx-UQ
	for grub-devel@gnu.org; Thu, 18 Apr 2019 11:15:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <xypron.glpk@gmx.de>) id 1hH8ku-0003ss-5D
	for grub-devel@gnu.org; Thu, 18 Apr 2019 11:15:16 -0400
Received: from mout.gmx.net ([212.227.15.19]:44073)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <xypron.glpk@gmx.de>)
	id 1hH8kr-0003pw-U6; Thu, 18 Apr 2019 11:15:14 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
	s=badeba3b8450; t=1555600503;
	bh=Qr8y/AzS43zNOJ1Glo37ttTXOC7WaSujx4PDPzw8Tu8=;
	h=X-UI-Sender-Class:Subject:To:Cc:References:From:Date:In-Reply-To;
	b=EQnr7HMFkou2oA+HpJHiEdfDDcVB7MiJFaspevr5k81E0/P5008IPy/mqV95JkhJ3
	t6IuRrQmN4sI4aUwzHk1f78MWbCfRq0cRPuqSP9+kdFGveKKe+TKjf2mYzigbXMj8w
	T7WQefjiqzyLukUqvCa/G1IOenwQi0RH9AXFDU2Q=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.60] ([84.118.159.3]) by mail.gmx.com (mrgmx003
	[212.227.17.190]) with ESMTPSA (Nemesis) id 0MC4y8-1h8NJH2tou-008vG5;
	Thu, 18 Apr 2019 17:15:03 +0200
Subject: Re: [RFC 1/1] mkimage: revert "Align efi sections on 4k boundary"
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org,
	bug-grub@gnu.org, Julien ROBIN <julien.robin28@free.fr>,
	Alexander Graf <agraf@csgraf.de>
References: <20190417055009.3449-1-xypron.glpk@gmx.de>
	<20190418104118.nriveb7oyamizrby@tomti.i.net-space.pl>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
Message-ID: <83355d4f-efde-ba13-2480-22fbc4786940@gmx.de>
Date: Thu, 18 Apr 2019 17:14:58 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <20190418104118.nriveb7oyamizrby@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:94LgrNranB3/Yd1FraKZ2jfnTrrLoVwymr5qirtB8pRUGXThHwm
	VQyZRLekgKYPE/xN7GJGh2zA3EjUAwxLoAMlc1d7qWj6ppoIqmn2jcyYLm14QKIS1aEGvpN
	yC8hd7VrpezSd+hkfPVyx2WQCSHsK6qj8GeL/GssCzZ+RV/0sjqoV+AuuL23a4XFUgmVVkt
	5afMWl5itlnbETdt4K1mA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:FHBHNoENT8Y=:sBxvNH15xKTtf+NGkHes+C
	k9nOEwR6hKhZB67+AbNeCYqbRU1RCVlYWa73Q0kCDEA0VuODLvl89+5074TfE8UGXXQy6BEnI
	wGPPfLSI9traQUdRN9JxbbQRHrcHMqrDbwx4ZGKu87+QORnFHukp0YGFHs+3BX0HT6L62XoI1
	MyMHx03X1INMGR2U9UXhI8V1hpM/tOEN1FVpPbisH4HGe0PUaBEF59/ugzCdyizMBquBk8YIJ
	6zS688GVyiPm6OdnVSjMRvVqlz157mZnhP8ungXlUXDV6GmZ18ec1+jS5wu8YWT9Qhwh2Kqqt
	2PHe+92SApWUtdjkU9FpdpEJ/uEFQS/S9s6CkM/LECm3BjnyOsJlgbcD2VVy6b1j+KOzwcsdK
	GJmwz9wEnBql2ChA9GGyjDJPraflKn5QpqLfOW9s5CjbHf9iByDBDmYmMbruN7zvvGo6gldXR
	9Qdhey0hVYTIyC1LbY2QEkUhOWpxUj8lBvrL1ItskHtBOyAW60AJhPP3zmcZyDSaFg34ZNPuc
	qwAau6UIe3uTeNTc8rH08wFb+qgwcmJTd9zc+uN/OEBx2iF3H9y3Lt1V8jHhs6BX5/RLcD4vj
	BcfBdiThMRV4njZZOx860btOOk1fVeLugqYnqoTw/4ZkmZGsRIe94TiwZe/yrOX7w6fGh32NX
	ujYUUx1+pUyQCeiSFZ8e6yYzcgLzYyP/XWQj4Xv1SPnL9k6sCkBFf6iaUWQQ1l4jFXnmwE/PR
	hNZtzA7tGBJtJ4bSNIPTsof37FtqJUGmblRs6W1NUV3/Zove/1iO6RTzRDK+yjUG4LYJ5YrO0
	SF3HWzDNDqfiL/u9e3fuSxuDcECaG/ANKIiAZfT25mPPs7yH7qt6mmYRQN4zSMPVrEtvWQ7sT
	iblNqedPmJbtiaFA+i2NF6tNH02o2k/j+B5sDyCPKOfd69+of+E4nrnhPIyjcXXowpFoCZkSI
	V8zGFGw/9bg==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.15.19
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
X-List-Received-Date: Thu, 18 Apr 2019 15:15:17 -0000

On 4/18/19 12:41 PM, Daniel Kiper wrote:
> On Wed, Apr 17, 2019 at 07:50:09AM +0200, Heinrich Schuchardt wrote:
>> Since this commit a51f953f4ee8 ("mkimage: Align efi sections on 4k
>> boundary") grubarm.efi crashes. Let's revert it.
>
> Everywhere or on a specific machines?

I observed the issue on a TinkerBoard (Rockchip RK3288 CPU) and on
qemu-arm-system -machine virt with the current Debian Buster GRUB.

Best regards

Heinrich

>
> Daniel
>


