Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fVKT6-000381-Qa
	for mharc-grub-devel@gnu.org; Tue, 19 Jun 2018 13:31:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44838)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fVKT5-00037H-Df
	for grub-devel@gnu.org; Tue, 19 Jun 2018 13:31:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fVKT1-0002v5-Cx
	for grub-devel@gnu.org; Tue, 19 Jun 2018 13:30:59 -0400
Received: from smtp-18-i6.italiaonline.it ([213.209.14.18]:34838
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@inwind.it>) id 1fVKT1-0002td-0X
	for grub-devel@gnu.org; Tue, 19 Jun 2018 13:30:55 -0400
Received: from venice.bhome ([84.223.210.152]) by smtp-18.iol.local with SMTP
	id VKSyflJ4QZymYVKSyf7Tih; Tue, 19 Jun 2018 19:30:53 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inwind.it; s=s2014;
	t=1529429453; bh=R7ZmjU2Eaqn/oXGvXUnPj0z2vVqnWHJq7bR1CgLZF64=;
	h=Reply-To:Subject:To:References:From:Date:In-Reply-To;
	b=B7iP6vuZBDMKdrflqUsBT7xwcEj0P7GzgVy/AtgIm+eZCq1B5XdEROzc7LZzVpdjm
	dXOBIV9AOjqfNZejB4hP2Ps6mO2SF5X7NIhl9v5DzqoiNJ9No+ObAOs/4/b0aah5Fg
	3/bML18Hu4xsZiX/n9jqRebbcY441YjVlCAdsNhrQMLJ52kqD81PxaskS6D6annN6s
	qHl6Aa+cg4Fd0MGRXm0W9ljPs3mhZGcSNwbH/5b/GQqI2Ab/fOH7fRv8ICj9r1lK8t
	NQg1OftAFlYW0K/7Qsf1gljQwe6zFZUXu6vYCbJmwmyo6/S7M2w8qzCKQlM6zMbE/z
	TGjUC6znMwzeA==
X-CNFS-Analysis: v=2.2 cv=Y82IilWN c=1 sm=1 tr=0
	a=p1t8FCKInPb0sxTYc854Ig==:117 a=p1t8FCKInPb0sxTYc854Ig==:17
	a=IkcTkHD0fZMA:10 a=-pcKOjY2c1cuC-_gSU0A:9 a=0F0Oxdngq25R1dq4:21
	a=tm7a4XPha_waXyEO:21 a=QEXdDO2ut3YA:10
Reply-To: kreijack@inwind.it
Subject: Re: [PATCH 1/9] btrfs: Add support for reading a filesystem with a
	RAID 5 or RAID 6 profile.
To: grub-devel@gnu.org
References: <20180603185348.1780-1-kreijack@inwind.it>
	<20180603185348.1780-2-kreijack@inwind.it>
	<20180614111753.GA6436@router-fw-old.local.net-space.pl>
	<680f897a-c0d1-f61e-65a3-78e1483e15a8@gmail.com>
From: Goffredo Baroncelli <kreijack@inwind.it>
Openpgp: preference=signencrypt
Autocrypt: addr=kreijack@inwind.it; prefer-encrypt=mutual; keydata=
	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
Message-ID: <5bd3feee-5969-3c4e-5d00-220c9a4cd790@inwind.it>
Date: Tue, 19 Jun 2018 19:30:52 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <680f897a-c0d1-f61e-65a3-78e1483e15a8@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4wfK3ER9EXZ0XA9oQBqyAzsMX5QaeGdmI1yKZ9chngMZwGiOfnVhm/lljYx++R8mjuRxbY9pew3/s8cJxlQwnnQTwYQCi8pNepfqz2PRrCLh7lFUSt5jIg
	6dhxihLkzHqt5qYQCn+CLPpA4DamTAF/gTqBJwd9CW3/2tlUXOGT54M3
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 213.209.14.18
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
X-List-Received-Date: Tue, 19 Jun 2018 17:31:00 -0000

On 06/14/2018 08:55 PM, Goffredo Baroncelli wrote:
>>> +	       *  - stripe_offset is the offset from the beginning of the chunk
>>> +	       *    disks physical address,
>> I am not sure that I understand. Could clarify this?
> - stripe_offset is the offset (in bytes) from the beginning of the chunk portion 
>   stored on disk.
> 
> You can think "stripe_offset" as the "row" in the drawing, but measured in bytes.
> 

After some thoughts, I will update this description as:

-              *  - stripe_offset is the offset from the beginning of the chunk
-              *    disks physical address,
+              *  - stripe_offset is the disk offset from the beginning
+              *    of the disk chunk mapping start,

-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

