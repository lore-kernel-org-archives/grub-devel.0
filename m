Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cEJ7C-0002Dm-7b
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2016 12:01:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60945)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cEJ79-0002Aw-CC
	for grub-devel@gnu.org; Tue, 06 Dec 2016 12:01:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cEJ75-0005qr-Dm
	for grub-devel@gnu.org; Tue, 06 Dec 2016 12:01:11 -0500
Received: from mail-oi0-f52.google.com ([209.85.218.52]:33682)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1cEJ75-0005hH-5r
	for grub-devel@gnu.org; Tue, 06 Dec 2016 12:01:07 -0500
Received: by mail-oi0-f52.google.com with SMTP id w63so385941497oiw.0
	for <grub-devel@gnu.org>; Tue, 06 Dec 2016 09:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=4BMF30H9XyDPXNv/Ft/45Oloe3KHNBvBxj74jOMQ4rs=;
	b=IwGDvKejxVoPMyUpyCUZJhvAh6fp7z/ldlOyLqq8uUaYvS4/0unj7L7aXZbeJn5rmo
	FcQkpYcwqPx/F3Wjb653GQpf3I0JEXKEttkaVDQjF7NIeu9rcNJbYCNjROGOwjP/WBwu
	MvxUyzUM00geHqDfvvLFtbSUvJ6qB6pZOTBiBX+3FsrKex3MkZglx8fJ/To74rmLaBIj
	1xcnUYCe84A2qT1d/K76UCvXHeLugNzS7eFYdOYUU3W1V2CdTq58apHCinSXRql9LCb4
	IQoMjbFg0sBUx4MvtSWURSftdzxqGtQWG/M4R0AzlL05ZYPSjduT+opzz+ubONE9UruI
	ouBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=4BMF30H9XyDPXNv/Ft/45Oloe3KHNBvBxj74jOMQ4rs=;
	b=DzJAwEg9Wn+ba80BxB9L8F8ldRHGdEb2r6CkZrAGXv57l/rU/97WTJqGGkUULIybLX
	hiLkxIWItcJ3p7TjldYP6Nvp/pzxf4X9tdrayQzBrVyzs+2b1PETO6jNQvqyIcy91eAt
	CXLEnZw6X2uD6Axi5jXymRMn1SyfrdGV2F0Q25AggLJQOe7rE33aJVP56i2mjZln7Y1E
	kxaztDjXTFE1CkPrKEelXQc6Dd7WAJai2nkHw1qjbcIrcfEgFXt4a5YvYe8vWeQ0Zzt+
	OrCEiAOcGiiPc4+wEJPQjYEQW1LZS/CgLJNdMZtiTtfY37ols/5MUuzZlye/qfrdJCYd
	eoRg==
X-Gm-Message-State: AKaTC02sjoiZG1Fn5zcLcWjL1F5GSmL4MtcggjF2y6P2k7eY0SIkuQTXa6HVJ0/lssuKg6Uxv2lOGeJb7CFIMA==
X-Received: by 10.202.59.138 with SMTP id i132mr29358313oia.182.1481043583272; 
	Tue, 06 Dec 2016 08:59:43 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.1.38 with HTTP; Tue, 6 Dec 2016 08:59:42 -0800 (PST)
X-Originating-IP: [2604:ba00:2:1:8c50:b78a:518d:562c]
In-Reply-To: <CAANLjFoR+oTOQopRY=8kR_ebvTuBkMBtUNmkWdN3o3f4s=c47w@mail.gmail.com>
References: <20161117200907.18342-1-robert@leblancnet.us>
	<d84c54f4-0199-37d9-15c2-4442aac9c89d@gmail.com>
	<CAANLjFp2L+8sHS5cDWT-wMb9wfqqit_qdEr82xvZHZaTiVoHRA@mail.gmail.com>
	<3d20e6ef-8c14-fea3-84a7-96b28c648fef@gmail.com>
	<CAANLjFpLuJVttcK+ZYr_6NS3KvH2=Vd1zbw06JBe_Z=TPc6DGQ@mail.gmail.com>
	<d76994da-21f3-c2cb-b824-1041a1153e73@gmail.com>
	<CAANLjFq9LTUDNU+cHofAgRmMovKg1bWusoXTogoatzXmW9JqDg@mail.gmail.com>
	<a12638d9-965b-76d8-9b48-9e5f985ddbb4@gmail.com>
	<CAANLjFqpNO2o4uKQyRq2R=XV5s=9r_iXyruXi3-9+3tHv99qWA@mail.gmail.com>
	<2473dccf-4466-3cab-3fef-76f6366fe28a@gmail.com>
	<CAANLjFovjy5-JEjM6SLKgLvn5hDJQHaxVWwoQTXi8FM12w=6GQ@mail.gmail.com>
	<6805a023-9bd3-3e09-fddb-dd7095e73295@gmail.com>
	<CAANLjFoSp-7-eSVUSgZ-xd=MzyQNNDtw+F+zjNh4AOrjezd9rQ@mail.gmail.com>
	<7de9ac4b-1c27-632e-3fb2-04255ca8af7a@gmail.com>
	<CAANLjFoR+oTOQopRY=8kR_ebvTuBkMBtUNmkWdN3o3f4s=c47w@mail.gmail.com>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Tue, 6 Dec 2016 09:59:42 -0700
Message-ID: <CAANLjFoOT-t9finRgz02o5+iqZG062NABZmr-kA_8N8KJjkxNw@mail.gmail.com>
Subject: Re: [PATCH] disk/mdraid1x: Fix >2TB RAID detection with BIOS
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.218.52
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
X-List-Received-Date: Tue, 06 Dec 2016 17:01:12 -0000

What is the verdict on getting the RAID detection fixed?

Thanks,
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1


On Tue, Nov 22, 2016 at 12:00 PM, Robert LeBlanc <robert@leblancnet.us> wro=
te:
> Andrei,
>
> I sent a VM that displays the problem. It bounced from the listserv (I
> kind of expected that), but should have been sent to your email
> directly as well.
>
> For my own curiosity are you against the patch I submitted? I
> understand that you are trying to figure out why the sectors can't be
> accessed as a larger issue. Is there something I can do to help get
> this resolved?
>
> Some more details on the hardware:
> SuperMicro SYS-6028TP-HTFR
> BIOS 1.1 American Megatrends Inc 08/03/2015
> Intel I350 NIC firmware 1.63 (iSCSI boot)
>
> For KVM I'm running Debian stretch with
> ii  qemu-kvm
> 1:2.7+dfsg-3+b1                      amd64        QEMU Full
> virtualization on x86 hardware
>
>
>
> ----------------
> Robert LeBlanc
> PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1
>
>
> On Sat, Nov 19, 2016 at 11:53 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>> 20.11.2016 05:47, Robert LeBlanc =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>> This is on super micro and KVM. You can replicate it on a VM.
>>>
>>
>> I can't without more details. 5TB drive is correctly shown as 5TB in
>> QEMU KVM 2.5 here.
>>
>>> Sent from a mobile device, please excuse any typos.
>>>
>>> On Nov 19, 2016 11:40 AM, "Andrei Borzenkov" <arvidjaar@gmail.com> wrot=
e:
>>>
>>>> 19.11.2016 20:57, Robert LeBlanc =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>>> On Sat, Nov 19, 2016 at 1:59 AM, Andrei Borzenkov <arvidjaar@gmail.co=
m>
>>>> wrote:
>>>>>> biosdisk mdraid1x
>>>>>
>>>>> Here is the screenshot of the output.
>>>>>
>>>>
>>>>
>>>> So it does not even mask LBA to 32 bit, it really returns 2TB. What
>>>> system (motherboard) is it? What is disk controller? How drives are
>>>> connected (directly to motherboard or some external adapter)?
>>>>
>>>
>>

