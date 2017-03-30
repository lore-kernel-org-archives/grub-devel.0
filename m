Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ctRIv-0005GF-5q
	for mharc-grub-devel@gnu.org; Thu, 30 Mar 2017 00:03:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36291)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ctRIs-0005G4-I2
	for grub-devel@gnu.org; Thu, 30 Mar 2017 00:03:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ctRIp-0001Ss-H6
	for grub-devel@gnu.org; Thu, 30 Mar 2017 00:03:18 -0400
Received: from mail-lf0-x232.google.com ([2a00:1450:4010:c07::232]:36728)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1ctRIp-0001RB-9l
	for grub-devel@gnu.org; Thu, 30 Mar 2017 00:03:15 -0400
Received: by mail-lf0-x232.google.com with SMTP id x137so18879235lff.3
	for <grub-devel@gnu.org>; Wed, 29 Mar 2017 21:03:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=BaRDugbwjUOEEHlt/L7vvhRsO4VzqRVU7M7zanqRrAs=;
	b=ozmP2Gy+g6+L9TojtGRFUFBBkTvEV+VcTEtvsUvyCtir++XTu7JtFNx+TKc3Qa1aYo
	0i5sXQ9p9c4CmL5bUIG6g65HrBaenRjQ8Pr3xdZhXRYKNLhGWk839Wax8lJ6vGydJSwA
	pU1luOYZQRNqEc7reOOvJzDmZbYEE8RZiAbkQ07sG714VsmUvnT3S7ukxZv+lqNo6l4A
	ny+K2qj+U1EGvIHlSyVyC/XVCIexYjJL7Vp/LUuYR5tTYX7WeSw76mVa3RuVGCeBlAgH
	s9/rPmX/U9DRW7yPX0+eQ6w26+QndTMBVj/mhib7xbgH7peqyt6zq8VhwBrZLvRBNKb3
	oTXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=BaRDugbwjUOEEHlt/L7vvhRsO4VzqRVU7M7zanqRrAs=;
	b=nlBwBZXoXohQtZXunYMPn+z43YGoJcOyREl0h8XQAyogd3YqazMQHWl42pjoqgpMY2
	MJw7mvdBxJRzvi5bCkK2eXNIDQ41NnsTqGXXxKAj8qBzjtoXUwsW0qZaNUsOSF0vc18I
	EzcRFYsXcmpLO6j/YmleS4NQUb7N3CXmXhkMRs5XLYFlbONwMKv4cLGHng31vSDqlS+g
	gT12aCb9cazYXSExePE2EHLApw8DLrD8xtLNAhU/Hc3a+Xuvt165u7qgmaCRrng5Yu4O
	GB+7opVOkcewiZUrg56hw0H8DCgsE/3GkBvdIgjM3JBFpNdhcBAtu81n6oHvgTUo7OtB
	zpIg==
X-Gm-Message-State: AFeK/H30VXLC4/ejv7Sc0MsmO+Q2+dS/4ltx7RXvjJoc1/Mb3hoie8GLY0266orjeHyDRA==
X-Received: by 10.25.74.146 with SMTP id x140mr1126337lfa.67.1490846593607;
	Wed, 29 Mar 2017 21:03:13 -0700 (PDT)
Received: from [192.168.1.6] (ppp109-252-90-38.pppoe.spdop.ru. [109.252.90.38])
	by smtp.gmail.com with ESMTPSA id g70sm147319lfg.3.2017.03.29.21.03.12
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 29 Mar 2017 21:03:13 -0700 (PDT)
Subject: Re: Loading DSDT table using 'acpi' or some memory write command?
To: grub-devel@gnu.org
References: <1736729449.4676062.1487865639993.ref@mail.yahoo.com>
	<1736729449.4676062.1487865639993@mail.yahoo.com>
	<229125734.2281203.1488194973248@mail.yahoo.com>
	<144480689.2460565.1488208393781@mail.yahoo.com>
	<1893359760.2685777.1488219706759@mail.yahoo.com>
	<967677258.4693596.1490623960099@mail.yahoo.com>
	<1390664917.8322220.1490809510437@mail.yahoo.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <bbb28792-7142-2d01-6963-dd28e1f252f2@gmail.com>
Date: Thu, 30 Mar 2017 07:03:12 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <1390664917.8322220.1490809510437@mail.yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::232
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
X-List-Received-Date: Thu, 30 Mar 2017 04:03:19 -0000

29.03.2017 20:45, Nando Eva пишет:
>> How exactly do you find RSDP? On EFI RSDP should be retrieved from EFI
>> Configuration Table, which grub tries to update. Please give as much
>> details as possible.
> 
> Good point. I can get the RSDP from tools like 'ru.efi' or even with 'r-w everything'.
> However, 'lsacpi' won't tell me the new RSDP address after doing a 'acpi dsdt.aml'.
> 
> Is there anyway of finding it out using the grub shell, or chainloading EFI shell (or chainload grubx64.efi from EFI shell and exiting in case grub's chainloading is restoring the ACPI tables)?
> 

Add printing of RSDP address to lsacpi.

