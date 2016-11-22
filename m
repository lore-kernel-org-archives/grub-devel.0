Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c9GIe-0000vv-Mt
	for mharc-grub-devel@gnu.org; Tue, 22 Nov 2016 14:00:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53769)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1c9GIc-0000se-FQ
	for grub-devel@gnu.org; Tue, 22 Nov 2016 14:00:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1c9GIb-0003hx-L6
	for grub-devel@gnu.org; Tue, 22 Nov 2016 14:00:10 -0500
Received: from mail-oi0-x231.google.com ([2607:f8b0:4003:c06::231]:32851)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1c9GIb-0003er-Ft
	for grub-devel@gnu.org; Tue, 22 Nov 2016 14:00:09 -0500
Received: by mail-oi0-x231.google.com with SMTP id w63so28457232oiw.0
	for <grub-devel@gnu.org>; Tue, 22 Nov 2016 11:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=fgvbf8pRlrdnO+pL52KAHgONWKpIwHhGgWe6+qL1x3A=;
	b=HniXBb4zEQVqvLV3mhfWjtot2fjvUbLrHy3pXsQL81EW0hI2KWA7QFrJxXiNKwSQzA
	pX0VTDhigQJeLnWkQo7HVdfW7jefRsbRM7oH9qm82IJd7fg7bTm1GiZlTt+/vOgneEgy
	US20g/MJFneWt3OVDUSXvmI5L84EEkejtqb9BkHYABFPHFoNx3lQk6pB3JDAw+iCxEdJ
	Ya/7SZsTnO8b2jeUjZz15V+yuPzWDdiLpWlIOa09KZZbz3W4890OQYq1hlNAfRi+5UeN
	TSs2QKib/qx+vsyBJCDMkk7RdyRIGqXJ7kQjdTBILZq93kcUnpyKI3RsS8MoJ+V/O9HA
	eT+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=fgvbf8pRlrdnO+pL52KAHgONWKpIwHhGgWe6+qL1x3A=;
	b=Xj4oVtiGwGxw2FqWsNNiSqbacek+mt1UF3z7v/DyMXrsKrVWzK49QEe+QQS7J8Asdk
	6LmDDHQHbM3ZxAWNC4Nex/wr8EX1AKzC0y1Kbl9FsmrGpvQnWWVfaw/CW0jwAXO8SaJE
	iIaWp7zqU+gycckytx6R6CJk2gmN6U5iNOndjxDJX6AsHBCAjUYD5DQEeoD9MRY4fvoa
	K5QnSNvHRnZwqPKNETjikVFV8idRFRpLNdaL7ZeD4TGmIMqq/KdLxjR7foPmacA8tYJD
	sLvfPxbUFCQ/e1YVH0uPPMhM3iF6UKPQPDB85Q8XvbSyBvdUO6oOdGeYHlr3cdd8YXhR
	xY4w==
X-Gm-Message-State: AKaTC035+0EYfV4R77mkITs0U9MNcn24fQIvvGvfU6CDucrENrjUCIX24C1FCMYJiYNhA1CzYGNwdP5scO/2Zw==
X-Received: by 10.157.41.155 with SMTP id n27mr13361179otb.158.1479841206835; 
	Tue, 22 Nov 2016 11:00:06 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.135.163 with HTTP; Tue, 22 Nov 2016 11:00:06 -0800 (PST)
X-Originating-IP: [2604:ba00:2:1:7858:692e:8a11:9f50]
In-Reply-To: <7de9ac4b-1c27-632e-3fb2-04255ca8af7a@gmail.com>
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
From: Robert LeBlanc <robert@leblancnet.us>
Date: Tue, 22 Nov 2016 12:00:06 -0700
Message-ID: <CAANLjFoR+oTOQopRY=8kR_ebvTuBkMBtUNmkWdN3o3f4s=c47w@mail.gmail.com>
Subject: Re: [PATCH] disk/mdraid1x: Fix >2TB RAID detection with BIOS
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::231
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
X-List-Received-Date: Tue, 22 Nov 2016 19:00:11 -0000

Andrei,

I sent a VM that displays the problem. It bounced from the listserv (I
kind of expected that), but should have been sent to your email
directly as well.

For my own curiosity are you against the patch I submitted? I
understand that you are trying to figure out why the sectors can't be
accessed as a larger issue. Is there something I can do to help get
this resolved?

Some more details on the hardware:
SuperMicro SYS-6028TP-HTFR
BIOS 1.1 American Megatrends Inc 08/03/2015
Intel I350 NIC firmware 1.63 (iSCSI boot)

For KVM I'm running Debian stretch with
ii  qemu-kvm
1:2.7+dfsg-3+b1                      amd64        QEMU Full
virtualization on x86 hardware



----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1


On Sat, Nov 19, 2016 at 11:53 PM, Andrei Borzenkov <arvidjaar@gmail.com> wr=
ote:
> 20.11.2016 05:47, Robert LeBlanc =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> This is on super micro and KVM. You can replicate it on a VM.
>>
>
> I can't without more details. 5TB drive is correctly shown as 5TB in
> QEMU KVM 2.5 here.
>
>> Sent from a mobile device, please excuse any typos.
>>
>> On Nov 19, 2016 11:40 AM, "Andrei Borzenkov" <arvidjaar@gmail.com> wrote=
:
>>
>>> 19.11.2016 20:57, Robert LeBlanc =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>> On Sat, Nov 19, 2016 at 1:59 AM, Andrei Borzenkov <arvidjaar@gmail.com=
>
>>> wrote:
>>>>> biosdisk mdraid1x
>>>>
>>>> Here is the screenshot of the output.
>>>>
>>>
>>>
>>> So it does not even mask LBA to 32 bit, it really returns 2TB. What
>>> system (motherboard) is it? What is disk controller? How drives are
>>> connected (directly to motherboard or some external adapter)?
>>>
>>
>

