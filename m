Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fAgS1-0001nc-5z
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2018 14:44:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50518)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1fAgRy-0001nW-VV
	for grub-devel@gnu.org; Mon, 23 Apr 2018 14:44:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1fAgRu-0001g9-8u
	for grub-devel@gnu.org; Mon, 23 Apr 2018 14:44:31 -0400
Received: from genode.genode-labs.com ([94.130.141.228]:32878)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <alexander.boettcher@genode-labs.com>)
	id 1fAgRt-0001fd-UH
	for grub-devel@gnu.org; Mon, 23 Apr 2018 14:44:26 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=genode-labs.com; s=2018-03; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:MIME-Version:Date:Message-ID:From:References:Cc:To:Subject:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=ubq0o51VqMmACuAz9Ikfjvnx0PagpqZlkLyw9SuQ544=;
	b=TSvQf13ujGsxzmGYe5cGpQXxb3
	EoTYqdH8+abJ+kltwvAopm4OBZxVU1WEzQQmtUAwCBH/buz3fs0qbPZb1J9aF+WbxaSgvIX+Y7afm
	r5GnZbYDvEX8ZYhAHW6DkgxcB/r0fxgPID/UjmofaO64WoxbDBxK40RaH9/idz+vc7s69tSUbU3/x
	SLDFEpjWIzyURSQHo5VHXYfcqavUprrdbiBrb55HGtyozxyfnGpBmYC1PmQF/k2NaKrzTbTLUoDpz
	jkulQSRV5GgpJNFVD2k1CeafTpzCqqeeV2F7iuRiMG4TEOV2wb9Qqvx6rqMqBg5m+iwoGnnPnw8nx
	nWWTaccg==;
Received: by genode.genode-labs.com (Exim 4.89) with esmtpsa
	(TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1fAgAi-0002ut-RW ; Mon, 23 Apr 2018 20:26:41 +0200
Subject: Re: Multiboot ELF segment handling patch
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <bff37177-f1b5-d1b2-aef4-622634d9d7fc@genode-labs.com>
	<20180406122809.GA22814@router-fw-old.local.net-space.pl>
	<a2b0cff0-df48-20cc-7349-16e579f798b8@genode-labs.com>
	<20180417194011.GI21283@router-fw-old.local.net-space.pl>
From: Alexander Boettcher <alexander.boettcher@genode-labs.com>
Message-ID: <ab777b5a-3c79-b08b-0b6b-a3692183ff2b@genode-labs.com>
Date: Mon, 23 Apr 2018 20:26:34 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180417194011.GI21283@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-Spam_score: 0.0
X-Spam_score_int: 0
X-Spam_bar: /
X-Spam_report: NO_RELAYS=-0.001,URIBL_BLOCKED=0.001
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 94.130.141.228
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
X-List-Received-Date: Mon, 23 Apr 2018 18:44:32 -0000

Hello,

On 17.04.2018 21:40, Daniel Kiper wrote
>> The overriden memory may contain device memory (vga text mode e.g.), which
>> leads to strange boot behaviour.
> 
> Have you been able to take a look at memory allocator/relocator code why
> this happened?

for me it looks like, that either already
grub_relocator_alloc_chunk_addr or at latest
grub_relocator_prepare_relocs should bail out with an error, if the
memory range of the VGA memory (0xa0000 ++) is covered.

What I don't know, respectively didn't found in the code, how and where
this information about this VGA text memory area is excluded/reserved
from the allocator/reallocator. Maybe you can give me a hint ?

Cheers,

-- 
Alexander Boettcher
Genode Labs

http://www.genode-labs.com - http://www.genode.org

Genode Labs GmbH - Amtsgericht Dresden - HRB 28424 - Sitz Dresden
Geschäftsführer: Dr.-Ing. Norman Feske, Christian Helmuth

