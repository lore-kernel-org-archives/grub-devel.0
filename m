Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ff6Rt-0005xj-4w
	for mharc-grub-devel@gnu.org; Mon, 16 Jul 2018 12:34:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48868)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dpsmith.dev@gmail.com>) id 1ff6Rr-0005xd-3N
	for grub-devel@gnu.org; Mon, 16 Jul 2018 12:34:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dpsmith.dev@gmail.com>) id 1ff6Rn-0001h2-U4
	for grub-devel@gnu.org; Mon, 16 Jul 2018 12:34:07 -0400
Received: from mail-qk0-x244.google.com ([2607:f8b0:400d:c09::244]:37060)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <dpsmith.dev@gmail.com>)
	id 1ff6Rn-0001go-NK
	for grub-devel@gnu.org; Mon, 16 Jul 2018 12:34:03 -0400
Received: by mail-qk0-x244.google.com with SMTP id t79-v6so20788042qke.4
	for <grub-devel@gnu.org>; Mon, 16 Jul 2018 09:34:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:cc:references:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-language:content-transfer-encoding;
	bh=ODXBbWKwU/kWTYIjOjtesRqc3xMG3k0jbz8auWnDryE=;
	b=cYj1CfXKLrI75OYN5HhlMNiBD2Bp6aREHzx39G5vxrdqscIL3NuP/xK1catj9c6HP6
	ngesTN3VdKm5VuEeaO7HETmSFqziZHfpG9hyDMNbfwuogSkElMuHfVJ1e7kY8x5WVKnH
	DknREiRHOqCKqbqO4YokRBWSDUm/8UMQanFiMGkbgp5t3g1Z0ullqOcsbcpK/quN7v6O
	6HIP8CDDv/JTy4IcjGdHpzjM0K1O0NukALzfIfoLjmpZXFoibzdmhvUC/vuTrV9uU43f
	lzhgV3rghnE5DGR+aGYSEGrqUPo+OlQsH6TqjiRt1T87dzwL3fKeVrJo0xObeqPZd298
	bUag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=ODXBbWKwU/kWTYIjOjtesRqc3xMG3k0jbz8auWnDryE=;
	b=YYjsMV44N5DGHYROE4VKuYzTmculvKfpa2fQZLCQNF5VF0p2cYgbi8dvN43aPw83SS
	406NZsSWgyNRRBokZRw0kmQVoAd6j4/XfhcZSAg71+tpoB4z5ay4XLg1aagDom0exI6f
	T2JP8iR1pRLVuia6J6NN97TzdCHT1sqteSBU2Q+YwFdNscXaCj2etGmT450J2y5JyV7m
	CfhztpNyINZ+SGBlioGXFDAz1hiLYsFBKLRt8ZRlpD2WOvuuvhusxXUaQAXnmUALcE5N
	VwUJsZme0ecKnwLBGRqqp4dlmlpsNoqS0akg/BB8uGV3NLMuASIhRR8bzjkwQwwqZPjg
	JS3w==
X-Gm-Message-State: AOUpUlGZ4GtkePuZW1ySD7qare6nsp7wcNa8zSF/nAEBbNeIYBUFKptr
	KzpmELi8dfqNqiv9iZ1kUR51MDbJ
X-Google-Smtp-Source: AAOMgpfGWuXyDutcvM+M4y/zgFYZsMSDCfDuXyO+jqLZfGZe4L8ayH0zyA0Oms1saUeVd/nYwd7llg==
X-Received: by 2002:a37:cc8d:: with SMTP id
	n13-v6mr14856761qkl.223.1531758842593; 
	Mon, 16 Jul 2018 09:34:02 -0700 (PDT)
Received: from [10.10.1.4] (c-73-201-91-123.hsd1.md.comcast.net.
	[73.201.91.123]) by smtp.gmail.com with ESMTPSA id
	t1-v6sm10976599qkf.16.2018.07.16.09.34.01
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 16 Jul 2018 09:34:02 -0700 (PDT)
Subject: Re: TPM support within Grub2
To: Daniel Kiper <dkiper@net-space.pl>
Cc: daniel.kiper@oracle.com, eric.snowberg@oracle.com, javierm@redhat.com,
	jonmccune@google.com, kanth.ghatraju@oracle.com, keng-yu.lin@hpe.com,
	konrad.wilk@oracle.com, leif.lindholm@linaro.org, mjg59@srcf.ucam.org, 
	phcoder@gmail.com, philip.b.tricca@intel.com, ross.philipson@oracle.com,
	grub-devel@gnu.org
References: <f359d274-d2a8-7706-4e4d-b4a1b536e4f6@gmail.com>
	<20180702163508.GC1111@router-fw-old.local.net-space.pl>
	<20180716120612.GA12081@router-fw-old.local.net-space.pl>
From: "Daniel P. Smith" <dpsmith.dev@gmail.com>
Message-ID: <671c05e8-b260-82a0-b54f-6da84f3d403b@gmail.com>
Date: Mon, 16 Jul 2018 12:33:42 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180716120612.GA12081@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c09::244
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
X-List-Received-Date: Mon, 16 Jul 2018 16:34:08 -0000

On 07/16/2018 08:06 AM, Daniel Kiper wrote:
> On Mon, Jul 02, 2018 at 06:35:08PM +0200, Daniel Kiper wrote:
>> Hi Daniel,
>>
>> On Sun, Jul 01, 2018 at 07:09:30PM -0400, Daniel P. Smith wrote:
>>> Greetings,
>>>
>>> I have a measured boot implementation I have been working on that
>>> introduces a DRTM relocator that I would like to eventually upstream.
>>> This work does rely on the ability to access a TPM 1.2 chip from within
>>> Grub2. I am aware of Matthew Garrett's pending patch to add core TPM
>>> support[1] but that is limited to UEFI environments. My target
>>> environment uses Coreboot with the TCG BIOS payload to launch the
>>> environment. For TPM support I am using code picked out of the
>>> TrustedGRUB2 fork[2]. As a precursor to upstreaming my DRTM relocator, I
>>> would like to see if I could find a way to generically introduce TPM
>>> support into Grub2 that support's Matthew's UEFI backend, TrustedGrub2's
>>> TPM 1.2 raw I/O, as well as leave a path for TPM2 raw I/O. In both
>>> implementations TPM support is include as an x86 device when in fact
>>> they can also be found in ARM devices, which is on my wish list of
>>> future devices I would like to support. With all of this in mind, I
>>> wanted to open a discussion on the best way to implement generic TPM
>>> support. In Matthew's approach TPM is implemented under
>>> grub-core/commands while TrustedGRUB2 is split between grub-core/kern
>>> and grub-core/tpm. IMHO TPM functionality should be divided into HW
>>> interfaces, TPM command processing, and higher order TPM operations. If
>>> the logic was segmented in this manner, what are other's opinions on
>>> where segments of logic should reside within the Grub2 source tree?
>>>
>>>
>>> [1] http://lists.gnu.org/archive/html/grub-devel/2017-07/msg00005.html
>>> [2] https://github.com/Rohde-Schwarz-Cybersecurity/TrustedGRUB2
> 
> In general I am not against reorganization you are mentioning above.
> Though I think that then you should rearange Matthew code and repost
> it. Of course if Matthew does not object.

I can align Matthew's code or if he would like, he is more than welcome
to collaborate on the solution.

> Another thing is the verifiers framework. It would be nice if you could
> hook your work there. Though you have to remember about other users like
> UEFI secure boot (https://lists.xen.org/archives/html/xen-devel/2017-07/msg00985.html;
> I am going to revive work on this patch) or GPG signatures. So, please
> take a look at that code at git://git.savannah.gnu.org/grub.git,
> phcoder/verifiers branch. If it works for you I will post the patches,
> with minor fixes and improvements which are worth doing, for review (of
> course if Vladimir does not object). If you discover any issues with the
> verifiers framework just drop me a line and then we will try to fix them.

Yes, I figured I would be using the verifier framework. The only
suggestion I would have based on my work is that I am going to have to
establish a TPM event log since I will be doing raw IO with the TPM. I
think it would be useful if the verifier framework had an event log
component that verifier modules could log events that they want to have
passed to the OS kernel being booted. For an example of how to pass the
log along to the OS kernel, for TrenchBoot the plan is to pass via the
setup data boot protocol field of Linux. For mutliboot kernels, the log
could easily be passed as a mb module. Let me know what you think.

> And another thing... Could not we reuse Philip TPM 2.0 work in GRUB2 somehow?

Phil's work is dealing with the TSS/TIS software layers which provide
higher abstractions over the TPM. For TPM2 in the absence of or distrust
in the EFI firmware, it is possible to do a raw IO interface directly
with the TPM. An example of doing that can be seen in tboot, which if
you look is a bit more complex than the TPM 1.2 interface.

> Daniel
> 

v/r,
dps

