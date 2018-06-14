Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fTWdW-0001cM-2v
	for mharc-grub-devel@gnu.org; Thu, 14 Jun 2018 14:06:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56684)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fTWdU-0001ak-10
	for grub-devel@gnu.org; Thu, 14 Jun 2018 14:06:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fTWdP-0001wL-TQ
	for grub-devel@gnu.org; Thu, 14 Jun 2018 14:06:15 -0400
Received: from smtp-35-i6.italiaonline.it ([213.209.14.35]:48097
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@inwind.it>) id 1fTWdP-0001uq-Jk
	for grub-devel@gnu.org; Thu, 14 Jun 2018 14:06:11 -0400
Received: from venice.bhome ([84.223.211.60]) by smtp-35.iol.local with SMTP
	id TWdMfe5jH2mpRTWdMfcbcn; Thu, 14 Jun 2018 20:06:09 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inwind.it; s=s2014;
	t=1528999569; bh=01tA2OKVTamdM2mn+LqH+R5ivamhQDNTdEckPihCK/I=;
	h=Reply-To:Subject:To:Cc:References:From:Date:In-Reply-To;
	b=smNbDQpouPRXlf2omEjJb23Nrv8iw/4u4FFZYbdwMKVTP2v2zGcNV95h7/V2ojBUm
	tKH0MVRzNdBgpmOU0kgAf5rFnOZzUTYYbRufjNItYLYtzNQiVwY0wumZyuJnV/p7FA
	STXzNZ9f/5WJ7xjN9vK3tkBCfTAl7a7qnK15W0dRgnjYVTs3Nr8sX/Pmg3aubn0WYg
	e8TeaC+ek5mKgn6WsMB61sK19xvp7yafD7QoN/eH3hCx5SGpTgGdRI2BQVAV2kEbwi
	ta2enkFlJiFAsMUA50IBW/s2Ba/6+NoeDVW5cg0z1A85rim2FhAf6Xk96q0RBck+3I
	DF9Ve2+E8s/7Q==
X-CNFS-Analysis: v=2.2 cv=VrJTO6+n c=1 sm=1 tr=0
	a=5JOaWFEELyBLDWxawzcGaA==:117 a=5JOaWFEELyBLDWxawzcGaA==:17
	a=IkcTkHD0fZMA:10 a=sfcut-mI2AfvPpT-if8A:9 a=QEXdDO2ut3YA:10
Reply-To: kreijack@inwind.it
Subject: Re: [PATCH V5] Add support for BTRFS raid5/6 to GRUB
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <20180603185348.1780-1-kreijack@inwind.it>
	<20180614132148.GI6436@router-fw-old.local.net-space.pl>
From: Goffredo Baroncelli <kreijack@inwind.it>
Message-ID: <b920f8bf-2195-98ab-dbeb-ca21bd81d55a@inwind.it>
Date: Thu, 14 Jun 2018 20:06:08 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <20180614132148.GI6436@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4wfIUHVKxLZ0D5x8dXEvV//lD2zeTgOKolJhDjOfhve1k0ysVzXR6aIwTGuefYMTlvhXImP/PqaQqEXoIN0ayiZyreEZhA2SH07V5bS6Wj+exj4onb4+KS
	5WUUX5d2633ZonvKCE95vwdwNelq2qy2tVIP/jCsqjPj6HQajvHUMq7ShTYkflvTe+sZ4mTZNgcWn1rHOTAWMhhFAOqunLmH9vA=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 213.209.14.35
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
X-List-Received-Date: Thu, 14 Jun 2018 18:06:17 -0000

On 06/14/2018 03:21 PM, Daniel Kiper wrote:
> Hi Goffredo,
> 
> On Sun, Jun 03, 2018 at 08:53:39PM +0200, Goffredo Baroncelli wrote:
>>
>> Hi All,
>>
>> the aim of this patches set is to provide support for a BTRFS raid5/6
>> filesystem in GRUB.
>>
>> The first patch, implements the basic support for raid5/6. I.e this works when
>> all the disks are present.
>>
>> The next 5 patches, are preparatory ones.
>>
>> The 7th patch implements the raid5 recovery for btrfs (i.e. handling the
>> disappearing of 1 disk).
>> The 8th patch makes the code for handling the raid6 recovery more generic.
>> The last one implements the raid6 recovery for btrfs (i.e. handling the
>> disappearing up to two disks).
>>
>> I tested the code in grub-emu, and it works both with all the disks,
>> and with some disks missing. I checked the crc32 calculated from grub and
>> from linux and these matched. Finally I checked if the support for md raid6
>> still works properly, and it does (with all drives and with up to 2 drives
>> missing)
>>
>> Comments are welcome.
> 
> In general I am happy that you are doing this work. However, I have just
> realized that in some cases you are agreeing with my comments and then
> you do not incorporate the changes which I was asking for. So, I would
> be more happy if you instead of saying OK just do requested changes.

This is not good. I apologize,  If this happened it was a my mistake. 
When I put OK, this means that I agree with your reviews and I incorporate them. 
Now I am reviewing your old comments 

> Otherwise you lose your and my time. Hence, I would like ask you to
> check carefully all my comments for v4 and v5 (at least), apply all
> requested changes with which you agree and then post v6.
> 
> Sorry for being blunt.
> 
> Daniel
> 


-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

