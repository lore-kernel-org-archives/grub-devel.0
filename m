Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fGVrB-0003HQ-Rk
	for mharc-grub-devel@gnu.org; Wed, 09 May 2018 16:38:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52724)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fGUtx-0006N0-7c
	for grub-devel@gnu.org; Wed, 09 May 2018 15:37:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fGUtu-0002E0-4g
	for grub-devel@gnu.org; Wed, 09 May 2018 15:37:25 -0400
Received: from smtp-36-i6.italiaonline.it ([213.209.14.36]:36883
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@inwind.it>) id 1fGUtt-00027H-Tw
	for grub-devel@gnu.org; Wed, 09 May 2018 15:37:22 -0400
Received: from venice.bhome ([84.223.216.156]) by smtp-36.iol.local with SMTP
	id GUttfOEzexK79GUttf6VMf; Wed, 09 May 2018 21:37:21 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inwind.it; s=s2014;
	t=1525894641; bh=ytaesgwHbzP7WxNFlwg5GIv4CD/TfZf6DksDlHArLyI=;
	h=Reply-To:Subject:To:References:From:Cc:Date:In-Reply-To;
	b=NZhNp5Wyd9USyIudZWsTV1ZfqJAwn7OlnAKCNNJ608ZjqHTeifQfw09FvWOo5lot/
	jjP1vziXI8NOAmx8Vz0LsN52DY5lY20tJXK4S2Qm1ZGRS4a7W0gLCkqvqOHhzzCtOA
	S+9cJiTWDrfGyiHXfWd1Z1m7pQY2+Zk2l6kaIH0G2gXjBVoIGKTEk/NxwnW0i43US+
	tfQV+TR/c4joeYz4Suu/Z2aA7YUidFPYbLP7HRSefCwJVE1HNgbHGsoyUtYOhPsz8J
	hoW1JZa7clmFRk3zYGRhkxlENxyNgcOfZQowm+UTNGWzflaTBJcVgr9/05CLrWDy/o
	TJYZHJT8gZpRA==
X-CNFS-Analysis: v=2.2 cv=WJIPZjkR c=1 sm=1 tr=0
	a=aJCR3EiSKf4gI6xYJITVbg==:117 a=aJCR3EiSKf4gI6xYJITVbg==:17
	a=IkcTkHD0fZMA:10 a=UZ1G41gz5IOPNkMH3jYA:9 a=QEXdDO2ut3YA:10
Reply-To: kreijack@inwind.it
Subject: Re: [PATCH 4/7] Avoiding scanning for an already not found device.
To: Daniel Kiper <dkiper@net-space.pl>
References: <20180424191316.11031-1-kreijack@inwind.it>
	<20180424191316.11031-5-kreijack@inwind.it>
	<20180509140747.GE25320@router-fw-old.local.net-space.pl>
From: Goffredo Baroncelli <kreijack@inwind.it>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <6e959451-fb72-e1cf-09cf-c1bf73f9b242@inwind.it>
Date: Wed, 9 May 2018 21:37:18 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180509140747.GE25320@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4wfB81WmEoYuKkWDclmZAAZsY7tb0kmYKrQtclaSkGPkBkpWCTmYV+BmHH9T9PHPKdtsReGAtXh4U1O+WPLPjv5igRwcscGXwanBt++BMU9eLQD9pQT64v
	ay/Wip2ycSf4NTIKlHkBoWAMVPwmOMnBnre2cAz8d7FLqVDOMuhRSARZML/aZK3J2Zud0STcckTX19tf6nspypnnQap1GhtBrbs=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 213.209.14.36
X-Mailman-Approved-At: Wed, 09 May 2018 16:38:30 -0400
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
X-List-Received-Date: Wed, 09 May 2018 19:37:26 -0000

On 05/09/2018 04:07 PM, Daniel Kiper wrote:
> On Tue, Apr 24, 2018 at 09:13:13PM +0200, Goffredo Baroncelli wrote:
>> If a device is missing, create the entry in data->devices_attached[] array.
> 
> What kind of entry? Invalid one? Please clarify this.
> 
>> This avoid un-necessary devices rescan.
>>
>> Signed-off-by: Goffredo Baroncelli <kreikack@inwind.it>
> 
> Otherwise LGTM.
> 
> Daniel
> 

Avoiding a rescan for a device which was already not founded.

If a device is not found, record this failure storing NULL in
data->devices_attached[]. This avoid un-necessary devices rescan, 
speeding the reading in case of a degraded array.

-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

