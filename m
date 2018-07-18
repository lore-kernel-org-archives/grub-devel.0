Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ffpIU-0002eR-N1
	for mharc-grub-devel@gnu.org; Wed, 18 Jul 2018 12:27:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35924)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <javierm@redhat.com>) id 1ffpIR-0002dy-VE
	for grub-devel@gnu.org; Wed, 18 Jul 2018 12:27:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <javierm@redhat.com>) id 1ffpIO-0007el-OK
	for grub-devel@gnu.org; Wed, 18 Jul 2018 12:27:23 -0400
Received: from mail-wr1-f54.google.com ([209.85.221.54]:37298)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <javierm@redhat.com>) id 1ffpIO-0007cv-Do
	for grub-devel@gnu.org; Wed, 18 Jul 2018 12:27:20 -0400
Received: by mail-wr1-f54.google.com with SMTP id q10-v6so5301528wrd.4
	for <grub-devel@gnu.org>; Wed, 18 Jul 2018 09:27:20 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=4AAMCOYKvEc4hFUAY2pTVIJmw0LfpVP0sDwajmKtvIU=;
	b=tkh93LS1yNs2ITMdK5H3UerHVzEg5Z09pcV6yiN2oHt6kkUja1JwmBw4puWusVat5D
	93ngMAG/fbn8mE69BlGPaC9fLhr4tiNJIPBbf9wwRIWyXSpyLnzHarqvI6Vz0XGp7Z7d
	TlUnhQdiEUm4bNB6rMYFXylKPnYY8AObuOgov+FdIi9VMH0lIPzZWZ6lmIgvg3QSiNMh
	1qAtzkbbsyj6N/wGuzDDiuko/qEHS7xFqYdVMA9aGQAXVFh0N2fJj/9gw39QnPNaw1wZ
	LfMB8VAiEW5fKEel6YBgWrXB0L+fyOV8OcHfYm1ng0/q6ptq88gYjOtTWrOEFJiSZDwl
	G5jQ==
X-Gm-Message-State: AOUpUlGOukSI98j7e9hOFiI8aeyifxUA92Kzy27AIBcMFIU7LeBZQr9t
	drMLdED/ZeIc7Bt31tlCu37jq0tB4ko=
X-Google-Smtp-Source: AAOMgpduX8KDbGkHKfwl9AJebVLwNMf/kEh9VOjwcXYqywSSrKBSSyqtj+uDK8TeUjT0ArZfJR0hQg==
X-Received: by 2002:adf:afd3:: with SMTP id
	y19-v6mr5389910wrd.176.1531931238945; 
	Wed, 18 Jul 2018 09:27:18 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
	by smtp.gmail.com with ESMTPSA id
	s12-v6sm5025085wrf.0.2018.07.18.09.27.17
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 18 Jul 2018 09:27:18 -0700 (PDT)
Subject: Re: TPM support within Grub2
To: Philip Tricca <philip.b.tricca@intel.com>,
	Daniel Kiper <dkiper@net-space.pl>
Cc: dpsmith.dev@gmail.com, daniel.kiper@oracle.com, eric.snowberg@oracle.com, 
	jonmccune@google.com, kanth.ghatraju@oracle.com, keng-yu.lin@hpe.com,
	konrad.wilk@oracle.com, leif.lindholm@linaro.org, mjg59@srcf.ucam.org, 
	phcoder@gmail.com, ross.philipson@oracle.com, grub-devel@gnu.org
References: <f359d274-d2a8-7706-4e4d-b4a1b536e4f6@gmail.com>
	<20180702163508.GC1111@router-fw-old.local.net-space.pl>
	<20180716120612.GA12081@router-fw-old.local.net-space.pl>
	<20180717165756.GA19516@intel.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <edafe04f-42c9-ed77-e819-f8d61c5883db@redhat.com>
Date: Wed, 18 Jul 2018 18:27:15 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <20180717165756.GA19516@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.221.54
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
X-List-Received-Date: Wed, 18 Jul 2018 16:27:25 -0000

On 07/17/2018 06:57 PM, Philip Tricca wrote:
> On Mon, Jul 16, 2018 at 02:06:12PM +0200, Daniel Kiper wrote:
>> On Mon, Jul 02, 2018 at 06:35:08PM +0200, Daniel Kiper wrote:
>>> Hi Daniel,
>>>
>>> On Sun, Jul 01, 2018 at 07:09:30PM -0400, Daniel P. Smith wrote:
>>>> Greetings,
>>>>
>>>> I have a measured boot implementation I have been working on that
>>>> introduces a DRTM relocator that I would like to eventually upstream.
>>>> This work does rely on the ability to access a TPM 1.2 chip from within
>>>> Grub2. I am aware of Matthew Garrett's pending patch to add core TPM
>>>> support[1] but that is limited to UEFI environments. My target
>>>> environment uses Coreboot with the TCG BIOS payload to launch the
>>>> environment. For TPM support I am using code picked out of the
>>>> TrustedGRUB2 fork[2]. As a precursor to upstreaming my DRTM relocator, I
>>>> would like to see if I could find a way to generically introduce TPM
>>>> support into Grub2 that support's Matthew's UEFI backend, TrustedGrub2's
>>>> TPM 1.2 raw I/O, as well as leave a path for TPM2 raw I/O. In both
>>>> implementations TPM support is include as an x86 device when in fact
>>>> they can also be found in ARM devices, which is on my wish list of
>>>> future devices I would like to support. With all of this in mind, I
>>>> wanted to open a discussion on the best way to implement generic TPM
>>>> support. In Matthew's approach TPM is implemented under
>>>> grub-core/commands while TrustedGRUB2 is split between grub-core/kern
>>>> and grub-core/tpm. IMHO TPM functionality should be divided into HW
>>>> interfaces, TPM command processing, and higher order TPM operations. If
>>>> the logic was segmented in this manner, what are other's opinions on
>>>> where segments of logic should reside within the Grub2 source tree?
>>>>
>>>>
>>>> [1] http://lists.gnu.org/archive/html/grub-devel/2017-07/msg00005.html
>>>> [2] https://github.com/Rohde-Schwarz-Cybersecurity/TrustedGRUB2
>>
>> In general I am not against reorganization you are mentioning above.
>> Though I think that then you should rearange Matthew code and repost
>> it. Of course if Matthew does not object.
>>
>> Another thing is the verifiers framework. It would be nice if you could
>> hook your work there. Though you have to remember about other users like
>> UEFI secure boot (https://lists.xen.org/archives/html/xen-devel/2017-07/msg00985.html;
>> I am going to revive work on this patch) or GPG signatures. So, please
>> take a look at that code at git://git.savannah.gnu.org/grub.git,
>> phcoder/verifiers branch. If it works for you I will post the patches,
>> with minor fixes and improvements which are worth doing, for review (of
>> course if Vladimir does not object). If you discover any issues with the
>> verifiers framework just drop me a line and then we will try to fix them.
>>
>> And another thing... Could not we reuse Philip TPM 2.0 work in GRUB2 somehow?
> 
> It's possible to use at least one of the APIs we've been developing in
> Grub2 but I'm not sure the patches under review require this. It's been
> a year now since I've reviewed these patches but AFAIK they don't
> require any TPM2 functions beyond what the UEFI TrEE protocol exposes.
>

That's correct.
 
> I have had a few people ask about combining Grub2s support for LUKS
> volumes with the key usage policy from the TPM2 as a way to ensure the
> integrity of the firmware before releasing a key used to decrypt the
> LUKS volume. In this case using some of the APIs / libraries we've been
> developing (https://github.com/tpm2-software/tpm2-tss) would make sense
> since the TrEE protocol doesn't expose any of the interfaces we would
> require: key creation & loading, policy sessions etc.
> 
> There would be a small amout of development work to implement an adapter
> to sit between the tss2-sys library and the TrEE 'SubmitCommand'
> function though. We have a standard API for this and have used it as the
> basis for our support on Linux and Windows so I don't expect a UEFI
> implementation to be much work if it becomes necessary. I do not however
> believe this is required for the work under review.
>

I wonder if we want something like the System API in GRUB2 or just a set of
TPM2 commands implemented using the EFI_TCG2_SUBMIT_COMMAND as you said. Is
what Microsoft is doing in its lsvmload [0] to implement its Shielded VM [1].

The lsvmload is an EFI binary that's executed before the boot-loader and it
is used just to unseal a key to unlock an encrypted partition where the real
boot-loader is stored.

[0]: https://github.com/Microsoft/lsvmtools/blob/master/lsvmutils/tpm2.c
[1]: https://events.static.linuxfound.org/sites/events/files/slides/LinuxCon%20Mike%20Brasher.pdf

Something like this can also be built on top of Matthew's current patch-set.

> Regards,
> Philip
> 

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat

