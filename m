Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fUydl-0003mp-IM
	for mharc-grub-devel@gnu.org; Mon, 18 Jun 2018 14:12:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52177)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fUydj-0003mg-GN
	for grub-devel@gnu.org; Mon, 18 Jun 2018 14:12:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fUyde-0003q5-IE
	for grub-devel@gnu.org; Mon, 18 Jun 2018 14:12:31 -0400
Received: from smtp-36-i6.italiaonline.it ([213.209.14.36]:45298
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@inwind.it>) id 1fUyde-0003pg-9U
	for grub-devel@gnu.org; Mon, 18 Jun 2018 14:12:26 -0400
Received: from venice.bhome ([84.223.211.165]) by smtp-36.iol.local with SMTP
	id UydbfAqAKkPeDUydbfVERW; Mon, 18 Jun 2018 20:12:23 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inwind.it; s=s2014;
	t=1529345543; bh=EWeOWbcIIm0/pFN6A4IzjaFp3AaKs/mN9HVSdDayzNs=;
	h=Reply-To:Subject:To:References:From:Date:In-Reply-To;
	b=pe2WSuHv4jLRNUmgVCSqUmeUHq/lZPCeWXTVnaPwPgQ4zpdb/rJwJHSOD8PT7M1T6
	6yCTqIn2o2Sro8i76ipOntpiYNJRbzU+RpGul7mThUS6QWFl2LnSAOxWPqyqa2XNbv
	2JqIMRH8T6SyTz7PekCLdb3Jhf0yGqcPffGkeY9L7TuFmrREzvgdYpIWbdmeST1Yao
	f8pUlaJYUWzla6GzuYhqt+fxcSsW8hzkEgmiKn/B3uTLIZu3xiIBJ1ntq97kxDzQf1
	kpPixSyEP1dHGTZ/kTLuPIusraz8sgiwt/5tLLq1pnGSg1bprmhbDNjSDSq4C22pKK
	NXPX80sfyevpQ==
X-CNFS-Analysis: v=2.2 cv=RezgMxlv c=1 sm=1 tr=0
	a=TnkkWr9BYdUHu58usp/+Lg==:117 a=TnkkWr9BYdUHu58usp/+Lg==:17
	a=IkcTkHD0fZMA:10 a=hnWozPIyGbwnqbP88JkA:9 a=QEXdDO2ut3YA:10
Reply-To: kreijack@inwind.it
Subject: Re: [PATCH 7/9] btrfs: Add support for recovery for a RAID 5 btrfs
	profiles.
To: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <20180603185348.1780-1-kreijack@inwind.it>
	<20180603185348.1780-8-kreijack@inwind.it>
	<20180614130353.GG6436@router-fw-old.local.net-space.pl>
	<3fe621c5-b200-3d8d-dcaf-1699e3f405e6@inwind.it>
From: Goffredo Baroncelli <kreijack@inwind.it>
Message-ID: <a710b1c8-560a-3a08-2ae0-5c0f076b14c1@inwind.it>
Date: Mon, 18 Jun 2018 20:12:22 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <3fe621c5-b200-3d8d-dcaf-1699e3f405e6@inwind.it>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4wfNQT0oeFRVuxY5+khovmitUiMfrWm9eafjBso/Yr7k7TJggKF59f2AzQ66YuFtMpuAksOBtgQHRoSIB+IEnztMA1i5q87Dp0+jIvU6e09dfiLdmzBp8t
	3H39eGPh8lQwWw/Cf2Lg6R5/uwNAeyzundN3l2qBG8FSXg46JKs0dAjovDY+Gk9KEo3imJfzwkKH6kWUfx5Sdu1C9JFIGp8qG4I=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 213.209.14.36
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
X-List-Received-Date: Mon, 18 Jun 2018 18:12:32 -0000

On 06/14/2018 09:05 PM, Goffredo Baroncelli wrote:
>>> +
>>> +cleanup:
>> Space before the label please.
>> I have asked about earlier.
> The line before the label is already a space; Am I missing something 

I think that now I understand: are you requiring a space before the label *on the same line* ?
I found this style in some grub code, but this is not used everywhere (ntfs.c and nilfs dont have the space, but xfs has it ).

-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

