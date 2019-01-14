Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gizR8-000831-8e
	for mharc-grub-devel@gnu.org; Mon, 14 Jan 2019 05:25:42 -0500
Received: from eggs.gnu.org ([209.51.188.92]:49714)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gizR5-00080U-HD
	for grub-devel@gnu.org; Mon, 14 Jan 2019 05:25:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gizR4-00081B-M0
	for grub-devel@gnu.org; Mon, 14 Jan 2019 05:25:39 -0500
Received: from mx2.suse.de ([195.135.220.15]:35570 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1gizR2-0007uG-Ly
	for grub-devel@gnu.org; Mon, 14 Jan 2019 05:25:38 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id E001FAD48;
	Mon, 14 Jan 2019 10:25:33 +0000 (UTC)
Subject: Re: Discuss support for the linux kernel's EFI Handover Protocol on
	x86 and ARM
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org,
	Ard Biesheuvel <ard.biesheuvel@linaro.org>,
	Peter Jones <pjones@redhat.com>, 
	Matthew Garrett <mjg59@google.com>, Benjamin Brunner <bbrunner@suse.de>
References: <20190110081208.GA5021@mazu>
	<1CE00885-C88C-4D0C-B41C-3BBDDB65F716@suse.de>
	<20190111105854.4byy3hjcft6oeziy@bivouac.eciton.net>
From: Alexander Graf <agraf@suse.de>
Message-ID: <bab0e92e-2c00-678b-6b67-b831e6e467d7@suse.de>
Date: Mon, 14 Jan 2019 11:25:33 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <20190111105854.4byy3hjcft6oeziy@bivouac.eciton.net>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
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
X-List-Received-Date: Mon, 14 Jan 2019 10:25:40 -0000

On 01/11/2019 11:58 AM, Leif Lindholm wrote:
> On Thu, Jan 10, 2019 at 09:59:38AM +0100, Alexander Graf wrote:
>>> Am 10.01.2019 um 09:12 schrieb Michael Chang <mchang@suse.com>:
>>>
>>> Hi,
>>>
>>> With the advent of new verifier framework and shim lock protocol support
>>> to the grub's community, we are driving to the world of UEFI Secure
>>> Boot, well, almost ..
>>>
>>> There is a missing piece in the puzzle remaining, that is booting linux
>>> kernel via it's own EFI Handover Protocol's entry. Strictly speaking,
>>> the interface is not part of the UEFI Secure Boot, but we have to use it
>>> to avoid problem of using UEFI LoadImage Protocol, which will not work
>>> with shim and it's Machine Owner Key (MOK) as they are not part of
>>> firmware's KEK and db.
>> So really dumb question here: What if we didn't use the MS key? What
>> if instead, we just provide a SUSE/openSUSE key and give customers
>> the ability to sign their own grub+Linux binaries?
>>
>> Then we would only need to lobby with platform vendors to include
>> our public key in the delivered Keystore in parallel and everything
>> would "just work".
>>
>> The only reason shim needs to provide its own key management is that
>> on most x86 systems, we (and customers) don't have control over the
>> keystore, right? We can just push to not have that problem on ARM.
> Sure. That's a valid (and I think Ard would say preferable) decision,
> and should "just work" with upstream GRUB. But that's for each distro
> to decide.
>
>> Am I missing anything?
> As I understand it, there was a concern with the wording in UEFI
> 2.(3?, 4?) that made it possible to interpret it such that only one key
> had to be supported.
>
> It all comes down to who wants to make sure the key is already in
> shipped systems..

On ARM, I don't see us in a world (yet) where you buy systems 
off-the-shelf and a MS key is installed and no other key can be 
installed. In fact, for attestation, I would claim that disabling secure 
boot carries about as much attesting into the system as using a MS 
signed boot loader.

So if say SBBR just mandates that secure boot is disabled by default and 
that custom keys have to be installable in the system, I think we're 
mostly good, no?


Alex


