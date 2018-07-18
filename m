Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ffsyr-0002yM-0n
	for mharc-grub-devel@gnu.org; Wed, 18 Jul 2018 16:23:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54448)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dpsmith.dev@gmail.com>) id 1ffsyo-0002yG-5G
	for grub-devel@gnu.org; Wed, 18 Jul 2018 16:23:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dpsmith.dev@gmail.com>) id 1ffsyk-0003YM-1k
	for grub-devel@gnu.org; Wed, 18 Jul 2018 16:23:22 -0400
Received: from mail-qt0-x243.google.com ([2607:f8b0:400d:c0d::243]:38147)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <dpsmith.dev@gmail.com>)
	id 1ffsyj-0003XY-Qy
	for grub-devel@gnu.org; Wed, 18 Jul 2018 16:23:17 -0400
Received: by mail-qt0-x243.google.com with SMTP id y19-v6so5262314qto.5
	for <grub-devel@gnu.org>; Wed, 18 Jul 2018 13:23:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:cc:references:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-language:content-transfer-encoding;
	bh=79mrAHPkIdHu1bZ2RLXcN1vUx9svEOnkztayndD76Jc=;
	b=oVUmGcwCTs1erK4PTNEooDtUz+5PndzBiXOotqspdXfDF2Ouc0SrpyRXkiCGSQkIyJ
	lxWoXPrJy4U9/IsIPdGupU/+MicFflsetpAl7oKDVAZrTu4QUftMs+5F+zAoghNZE4Ym
	R2Ok331Hq2ULV+Ngnwu7/oquhWdPk4Nb+9ICnR3ILmdyINJEFjVdSSbl07JIT2y2JSfW
	jpEbabtqNRXQU/3HdFxtfPW+Dzeyxmbp5umLJjAp1bL4hpNhu43Z4yfZvDuzXfitCVbc
	aTVlpWe5RPBG7mYZLUli8CbTK5z90BOdH9NZksKJbnhh8ej1QFnLcjhBgG10KO8XfH4K
	tEkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=79mrAHPkIdHu1bZ2RLXcN1vUx9svEOnkztayndD76Jc=;
	b=aizEBSC5kblycOPdX9v8iU3kRbTvjLy8jYB6YO+khrWlXoS+Id7zUtgXK1E1FtXnhE
	36wLZLfyeFvoqHpAbeQRif/GGaNpX2h6JcW4Fdbi1DyP+ouHXnE19sIG28h2+r5qNcyZ
	JrQk1Eld9RIm0iN1oaFt2HaAc4Xo46zMdc5J2ieOiR/zzZAnFKwH21szVKwb1hGyn1C2
	DJVu/ZytxE/hD/VtkCXWCoHKeC5g0t0c6CsCIzht/QKvJsr8slwPb4H/1NTI2g7gq2iE
	iow4Xdd4YpMqOugIPswNkSUZRhtfagw3yNA1VGCpwY/4n8yxP7RJpr12LYJB5dum9Jk6
	Rgxw==
X-Gm-Message-State: AOUpUlEGm9Dv+Q39CQNtXOWlsrTpiHLDNq0j+uY2aQGyKA4VLCPd3cKl
	5Cyw6EWfmbCv8IG5VCcn/8fYaCI+
X-Google-Smtp-Source: AAOMgpddpX128mUA2V47LW1FdRoC7eReCbi118ef96kirfiy0GxZ446riw5UYsD++12TEzPeUpQdXA==
X-Received: by 2002:a0c:8b67:: with SMTP id
	d39-v6mr7996904qvc.180.1531945396867; 
	Wed, 18 Jul 2018 13:23:16 -0700 (PDT)
Received: from [10.10.1.4] (c-73-201-91-123.hsd1.md.comcast.net.
	[73.201.91.123]) by smtp.gmail.com with ESMTPSA id
	r23-v6sm2139380qtn.40.2018.07.18.13.23.15
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 18 Jul 2018 13:23:16 -0700 (PDT)
Subject: Re: TPM support within Grub2
To: Philip Tricca <philip.b.tricca@intel.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, daniel.kiper@oracle.com,
	eric.snowberg@oracle.com, javierm@redhat.com, jonmccune@google.com,
	kanth.ghatraju@oracle.com, keng-yu.lin@hpe.com, konrad.wilk@oracle.com, 
	leif.lindholm@linaro.org, mjg59@srcf.ucam.org, phcoder@gmail.com,
	ross.philipson@oracle.com, grub-devel@gnu.org
References: <f359d274-d2a8-7706-4e4d-b4a1b536e4f6@gmail.com>
	<20180702163508.GC1111@router-fw-old.local.net-space.pl>
	<20180716120612.GA12081@router-fw-old.local.net-space.pl>
	<671c05e8-b260-82a0-b54f-6da84f3d403b@gmail.com>
	<20180717172201.GB19516@intel.com>
From: "Daniel P. Smith" <dpsmith.dev@gmail.com>
Message-ID: <1477ec80-3e77-793d-cca6-f9b318b77fdc@gmail.com>
Date: Wed, 18 Jul 2018 16:22:54 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180717172201.GB19516@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c0d::243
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
X-List-Received-Date: Wed, 18 Jul 2018 20:23:23 -0000

On 07/17/2018 01:22 PM, Philip Tricca wrote:
> On Mon, Jul 16, 2018 at 12:33:42PM -0400, Daniel P. Smith wrote:
>> On 07/16/2018 08:06 AM, Daniel Kiper wrote:
>>> On Mon, Jul 02, 2018 at 06:35:08PM +0200, Daniel Kiper wrote:
>>>> Hi Daniel,
>>>>
>>>> On Sun, Jul 01, 2018 at 07:09:30PM -0400, Daniel P. Smith wrote:
>>>>> Greetings,
>>>>>
>>>>> I have a measured boot implementation I have been working on that
>>>>> introduces a DRTM relocator that I would like to eventually upstream.
>>>>> This work does rely on the ability to access a TPM 1.2 chip from within
>>>>> Grub2. I am aware of Matthew Garrett's pending patch to add core TPM
>>>>> support[1] but that is limited to UEFI environments. My target
>>>>> environment uses Coreboot with the TCG BIOS payload to launch the
>>>>> environment. For TPM support I am using code picked out of the
>>>>> TrustedGRUB2 fork[2]. As a precursor to upstreaming my DRTM relocator, I
>>>>> would like to see if I could find a way to generically introduce TPM
>>>>> support into Grub2 that support's Matthew's UEFI backend, TrustedGrub2's
>>>>> TPM 1.2 raw I/O, as well as leave a path for TPM2 raw I/O. In both
>>>>> implementations TPM support is include as an x86 device when in fact
>>>>> they can also be found in ARM devices, which is on my wish list of
>>>>> future devices I would like to support. With all of this in mind, I
>>>>> wanted to open a discussion on the best way to implement generic TPM
>>>>> support. In Matthew's approach TPM is implemented under
>>>>> grub-core/commands while TrustedGRUB2 is split between grub-core/kern
>>>>> and grub-core/tpm. IMHO TPM functionality should be divided into HW
>>>>> interfaces, TPM command processing, and higher order TPM operations. If
>>>>> the logic was segmented in this manner, what are other's opinions on
>>>>> where segments of logic should reside within the Grub2 source tree?
>>>>>
>>>>>
>>>>> [1] http://lists.gnu.org/archive/html/grub-devel/2017-07/msg00005.html
>>>>> [2] https://github.com/Rohde-Schwarz-Cybersecurity/TrustedGRUB2
>>>
>>> In general I am not against reorganization you are mentioning above.
>>> Though I think that then you should rearange Matthew code and repost
>>> it. Of course if Matthew does not object.
>>
>> I can align Matthew's code or if he would like, he is more than welcome
>> to collaborate on the solution.
>>
>>> Another thing is the verifiers framework. It would be nice if you could
>>> hook your work there. Though you have to remember about other users like
>>> UEFI secure boot (https://lists.xen.org/archives/html/xen-devel/2017-07/msg00985.html;
>>> I am going to revive work on this patch) or GPG signatures. So, please
>>> take a look at that code at git://git.savannah.gnu.org/grub.git,
>>> phcoder/verifiers branch. If it works for you I will post the patches,
>>> with minor fixes and improvements which are worth doing, for review (of
>>> course if Vladimir does not object). If you discover any issues with the
>>> verifiers framework just drop me a line and then we will try to fix them.
>>
>> Yes, I figured I would be using the verifier framework. The only
>> suggestion I would have based on my work is that I am going to have to
>> establish a TPM event log since I will be doing raw IO with the TPM. I
>> think it would be useful if the verifier framework had an event log
>> component that verifier modules could log events that they want to have
>> passed to the OS kernel being booted. For an example of how to pass the
>> log along to the OS kernel, for TrenchBoot the plan is to pass via the
>> setup data boot protocol field of Linux. For mutliboot kernels, the log
>> could easily be passed as a mb module. Let me know what you think.
>>
>>> And another thing... Could not we reuse Philip TPM 2.0 work in GRUB2 somehow?
>>
>> Phil's work is dealing with the TSS/TIS software layers which provide
>> higher abstractions over the TPM.
> 
> This is false. The APIs from the TSS are ignorant of and unrelated to
> the TIS. Further, the "System API" has a 1:1 correspondence with
> TPM2 commands effectively providing no abstraction beyond the
> serialization of C types to / from the TPM2 command / response byte
> stream. This is why we recommend that only firmware and "expert"
> applications use it directly.

It was a misnomer to throw TIS in that statement since TSS is really the
software part, bad habit on my part to refer to them collectively. I was
just making a short collective statement that TSS as a whole provides a
set of layers to provide higher abstractions and yes one of those layers
is the one is the C code that implements the hardware interface. My
apologies for the vague statement.

> Philip
> 

v/r,
dps


