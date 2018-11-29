Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gSPyI-0001iV-7b
	for mharc-grub-devel@gnu.org; Thu, 29 Nov 2018 12:19:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50624)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gSPyG-0001hI-0g
	for grub-devel@gnu.org; Thu, 29 Nov 2018 12:19:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gSPyA-0006be-VD
	for grub-devel@gnu.org; Thu, 29 Nov 2018 12:19:23 -0500
Received: from mx2.suse.de ([195.135.220.15]:51594 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1gSPyA-0006ao-N1
	for grub-devel@gnu.org; Thu, 29 Nov 2018 12:19:18 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay1.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 2CD48AFB5;
	Thu, 29 Nov 2018 17:19:15 +0000 (UTC)
Subject: Re: [PATCH 0/2] arm64: Support HP Envy X2
To: Jon Masters <jcm@redhat.com>, grub-devel@gnu.org
Cc: leif.lindholm@linaro.org, Peter Jones <pjones@redhat.com>,
	Ard Biesheuvel <ard.biesheuvel@linaro.org>,
	Nicolas Dechesne <nicolas.dechesne@linaro.org>
References: <20181128143107.37583-1-agraf@suse.de>
	<d23490c8-1a5d-b08d-e1f9-8661f33f9e3a@redhat.com>
From: Alexander Graf <agraf@suse.de>
Message-ID: <fad0e1c6-d70c-9151-c577-646b5b182d93@suse.de>
Date: Thu, 29 Nov 2018 18:19:14 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <d23490c8-1a5d-b08d-e1f9-8661f33f9e3a@redhat.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Thu, 29 Nov 2018 17:19:25 -0000

On 11/29/2018 11:01 AM, Jon Masters wrote:
> On 11/28/18 9:31 AM, Alexander Graf wrote:
>
>> I got a new toy this week: An HP Envy X2 system. This is one of those shiny
>> new Qualcomm Snapdragon based Windows tablet/notebook hybrid things.
> Cool! I've got one too, and hadn't poked since we looked a while back,
> so it'll be great to have a motivation to look at this again soon!
>
>> While running Windows on those is actually not a terribly bad experience now
>> that WSL is out, I would like to see Linux run on those as well in the future.
>>
>> Unfortunately as far as I'm aware so far nobody was able to run self built
>> binaries on the built-in UEFI version.
>>
>> Turns out, it's a problem with aligning the start of the header to 4k. Once
>> we do that, binaries can be loaded just fine and run.
>>
>> So to maintain compatibility with that device, this patch set just bumps the
>> header alignment to 4K always on arm64-efi. This shouldn't hurt too much for
>> not affected targets and allows us to have a single grub binary that can then
>> chain load Linux properly.
> This is awesome work. Obvious when you know it, but glad you did the
> hard work to figure that out. I'm thinking Leif is right, we should try
> to get HP to fix their firmware, especially since we know what is
> broken. If Leif ends up needing any help prodding HP, we can try to
> figure out who to talk to, or ask some other friends for assistance.

If you manage to convince them (and MS to roll it out automatically), 
that would obviously be the better alternative. They seem to have 
capsule updates on there, so I assume there are channels in place.

While you're at it, could you also poke them to up their FADT to 5.1? 
The fact they're on 5.0 is the main reason Linux doesn't boot.

> I owe you another tea ;)

Oh, memories :). I'll tell you what happened after that tea next time we 
bump into each other ;). Maybe for that I'll need something stronger though.


Cheers,

Alex


