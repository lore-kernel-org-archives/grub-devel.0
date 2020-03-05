Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9svJ-0002jk-B6
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2020 11:00:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54053)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pushbx@ulukai.org>) id 1j9svG-0002jV-Uq
 for grub-devel@gnu.org; Thu, 05 Mar 2020 11:00:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pushbx@ulukai.org>) id 1j9svB-0001RT-LD
 for grub-devel@gnu.org; Thu, 05 Mar 2020 11:00:30 -0500
Received: from ulukai.org ([2a01:488:66:1000:5c33:9606:0:1]:55166)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <pushbx@ulukai.org>) id 1j9svB-0001Fe-3g
 for grub-devel@gnu.org; Thu, 05 Mar 2020 11:00:25 -0500
Received: from [192.168.1.3] (unknown [46.114.109.173])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (Client did not present a certificate)
 by ulukai.org (Postfix) with ESMTPSA id 48YFnn3lRXzZdMk;
 Thu,  5 Mar 2020 17:00:13 +0100 (CET)
X-Virus-Status: Clean
X-Virus-Scanned: clamav-milter 0.102.2 at ulukai.org
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=ulukai.org; s=ulukai;
 t=1583424013; bh=chxBPeJQpUX6j+LGr2T6jFvTuyPn8Qepd6P6AnKwnwI=;
 h=Subject:To:References:From:Date:In-Reply-To:From;
 b=mQSWTC1fVcnVirvyEo+8pvm5g14yRtMO/avUBij2HzpCfvkou8erfo9Fg0bLBH8L3
 HZsja/xqg5Bl7jfdXdl6s+HXTodZSEy5XdNQHpQFid7MieYi9RriuG7zpDTswZUXoN
 96ya5APRS6CaPWh1lYqrc4oEUOU5dlZuMefhAXSg=
Subject: Re: [PATCH] docs: Update for stopping small mbr gap support
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>, Michael Chang <mchang@suse.com>
References: <20200305104001.GA32361@mercury>
 <20200305143820.qikcgpl3iabn4h6j@tomti.i.net-space.pl>
From: "C. Masloch" <pushbx@ulukai.org>
Message-ID: <22e38978-29cf-e902-2a7f-c3a92c5d6426@ulukai.org>
Date: Thu, 5 Mar 2020 17:00:11 +0100
MIME-Version: 1.0
In-Reply-To: <20200305143820.qikcgpl3iabn4h6j@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:488:66:1000:5c33:9606:0:1
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 05 Mar 2020 16:00:32 -0000

Two small suggestions inlined in the quoted part.

Regards,
ecm


On at 2020-03-05 15:38 +0100, Daniel Kiper wrote:
> On Thu, Mar 05, 2020 at 06:40:01PM +0800, Michael Chang wrote:
>> Further to the discussion about disabling btrfs zstd support for
>> i386-pc[1], this paragraph in manual about mbr gap size doesn't seem to
>> hold true any longer.
>>
>> "You must ensure that the first partition starts at least 31 KiB (63
>> sectors) from the start of the disk"
>>
>> As in many occasions we inevitablely have to provide core image size
>> that goes beyond 31 KiB, this statement becomes a true liability as
>> people would be misguided and think it is still fine to use small MBR
>> gap, that has always been a headache in distribution's upgrade path as
>> growing new feature would render the size requirement bigger but no way
>> for the user to relocate their partitions.
> 
> Could you split this paragraph into a few sentences? Now it does not
> read very well...
> 
>> The patch tries to correct the paragraph with a more practical size that
>> works for grub and also for modern computer systems in general.
>>
>> [1] https://lists.gnu.org/archive/html/grub-devel/2019-11/msg00025.html
>>
>> Signed-off-by: Michael Chang <mchang@suse.com>
>> ---
>>  docs/grub.texi | 20 ++++++++++++++------
>>  1 file changed, 14 insertions(+), 6 deletions(-)
>>
>> diff --git a/docs/grub.texi b/docs/grub.texi
>> index 83979af38..651468268 100644
>> --- a/docs/grub.texi
>> +++ b/docs/grub.texi
>> @@ -845,12 +845,20 @@ only be used if the @file{/boot} filesystem is on the same disk that the
>>  BIOS boots from, so that GRUB does not have to rely on guessing BIOS drive
>>  numbers.
>>
>> -The GRUB development team generally recommends embedding GRUB before the
>> -first partition, unless you have special requirements.  You must ensure that
>> -the first partition starts at least 31 KiB (63 sectors) from the start of
>> -the disk; on modern disks, it is often a performance advantage to align
>> -partitions on larger boundaries anyway, so the first partition might start 1
>> -MiB from the start of the disk.
>> +The GRUB development team generally recommends embedding GRUB before the first
>> +partition, unless you have special requirements. You must ensure that the first
>> +partition starts at least 1 MiB from the start of the disk; on modern disks, it
> 
> s/; on modern disks, it/. Additionally, on modern disks it/
> 
>> +is often a performance advantage to align partitions on larger boundaries and 1
>> +MiB is the least common multiple of many used alignment sizes. For SSD, it
> 
> s/For SSD, it/E.g. SSD, it/
> 
>> +became crucial to have the partition correctly aligned to avoid excessive
>> +read-modify-write cycles and thus modern tools set to use 1 MiB as a stardard
>> +practice.

s/stardard/standard

>> +
>> +In case legacy systems that cannot boot if first partition not on the cylinder
> 
> s/In case legacy/In case of legacy/
> s/partition not/partition is not/
> 
>> +boundary, the fallback blocklist install method should remain working for them
>> +if the core image growing too much someday. Here we just can't advertise that

s/growing/grows/

>> +31 KiB (63 sectors) is a sensible size any longer as that would pose great
>> +constraint to include new features as time goes by.
> 
> Daniel

