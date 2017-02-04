Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ca4Qd-0005iJ-K1
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2017 12:47:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44998)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scootergrisen@gmail.com>) id 1ca4Qb-0005iA-0p
	for grub-devel@gnu.org; Sat, 04 Feb 2017 12:47:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scootergrisen@gmail.com>) id 1ca4QV-0001gM-La
	for grub-devel@gnu.org; Sat, 04 Feb 2017 12:47:13 -0500
Received: from mail-lf0-x244.google.com ([2a00:1450:4010:c07::244]:32917)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <scootergrisen@gmail.com>)
	id 1ca4QV-0001g5-D5
	for grub-devel@gnu.org; Sat, 04 Feb 2017 12:47:07 -0500
Received: by mail-lf0-x244.google.com with SMTP id x1so639689lff.0
	for <grub-devel@gnu.org>; Sat, 04 Feb 2017 09:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=x/RinKlZS4ZwPvd0QP8C3xzbmysENSumedfY3qFT49Y=;
	b=XMXyLW5q8XRC4r6eeeRHlzXBRgMBKAqhZj+rW+iSM6Vjc9rxBrURerKRTmVRi4mkwb
	Qfhm6gOnYx7Tkn3oTR9KuKyoa2Fz0dwy7mLTtCjikQf9C9L9uMgZRkua9u/s5Jb/bo6+
	Xf9QMFQxhKU1fjNneF5MLc287Wsk2UbYyI7eNpwf7BvLzSoHi+J6CVuYHpf/vdbz0gCO
	Xfcl7zVqKv6RiB2D2v6THymELJnGJT7p84hCjuJyDoNtqe4mDz0drsXny9rfHqHrfF/J
	dXMBMAjLnyqmHsbZXr430gjyTQDcyMZCVzqW2WfG3NWYwUsgwW+wd/9/pHAtb71D/Wx+
	lkJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=x/RinKlZS4ZwPvd0QP8C3xzbmysENSumedfY3qFT49Y=;
	b=GuHFb9f1+cjX3qhgrdly9HD+kshMfJxhIYQMuJTPVsHxqkuZ+tnlIZvU/eHNCMSlmx
	viIdCzNxEW2QH+ToVzUHmEtq4FHiQCpnhXQJHp26udYHyskoSqMneZBjzgsQ4iCGUptz
	9QLTyu5f1ob3XawaLEG41Oxwg2OImmnGcQKx0w4/MPIXl9QOUT5LNRJGNlWG3CTuXDkQ
	hhSLsRfoTOFYWjxfKQnM1o6cq2gvCqeIeW1snu0hNezSQlPJAmjgOZ0K2+zTWaFOXy7B
	mroG8Ee2vgXABmS59/pTlCXgdm8A3yHBpQ62sirZ5OVYWgYC+eZn2oMQ5kbTHzqAlHf9
	5cwg==
X-Gm-Message-State: AIkVDXJCfONsmwVSAZy7149qDr/BWj7m1L6urLxTL98CJ1oM4ZuuJRPCZUhGlaJVkO6dcg==
X-Received: by 10.25.136.8 with SMTP id k8mr827994lfd.47.1486230425398;
	Sat, 04 Feb 2017 09:47:05 -0800 (PST)
Received: from [10.0.0.3] (0x4dd584bb.adsl.cybercity.dk. [77.213.132.187])
	by smtp.gmail.com with ESMTPSA id
	f133sm8855856lfg.32.2017.02.04.09.47.04 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 04 Feb 2017 09:47:04 -0800 (PST)
Subject: Re: Booting a system in a specific language
To: grub-devel@gnu.org
References: <9d85e7be-6172-a3af-7646-bd3dd83256bd@gmail.com>
	<86618457-ded6-9139-8d24-f54e18b983a2@gmail.com>
From: scootergrisen <scootergrisen@gmail.com>
Message-ID: <5fb018ea-1c93-e7b9-1600-4998d881623a@gmail.com>
Date: Sat, 4 Feb 2017 18:47:06 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Icedove/45.6.0
MIME-Version: 1.0
In-Reply-To: <86618457-ded6-9139-8d24-f54e18b983a2@gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::244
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
X-List-Received-Date: Sat, 04 Feb 2017 17:47:14 -0000

Den 04-02-2017 kl. 18:26 skrev Andrei Borzenkov:
> 04.02.2017 20:04, scootergrisen пишет:
>> I test out different Linux distributions and some distributions offer to
>> select language during boot and some does not.
>>
>> It helps when i can select language and keyboard layout etc. during boot
>> so i dont have to change the language etc. from inside GNOME or what ever.
>>
>> But does GRUB have anything to do about booting a system in a specific
>> language or does each distribution modify GRUB to be able to change
>> language.
>>
>> Some distributions seem to be able to change the language of the GRUB
>> boot menu and some does not.
>>
>
> Internally GRUB supports l10n (reimplementation of gettext). Some
> distributions install language catalogs; how they select them is
> distribution-dependent. But grub-mkconfig and scripts that are shipped
> with GRUB itself do not make use of this and emit strings in fixed
> language, as set at the time grub-mkconfig runs so you cannot change
> menu language without regenerating it. That would be something to
> consider after 2.02 release.
>
> As for keyboard layout, unfortunately only at_keyboard supports run-time
> switch and it apparently has problems on real hardware. Default BIOS
> input driver has fixed layout. There was proposed patch to implement
> layouts on top of extended keyboard BIOS interface.

For example if i try Ubuntu live image.
I'm not sure if it uses GRUB but i think so.
When the image starts and i press a button i can select language.

And i get something that looks a bit like 
https://help.ubuntu.com/community/Grub2?action=AttachFile&do=get&target=grub2.theme.bennett.png 
where you have F2 and F3 at the bottom to select language and keyboard 
layout.

If i select my language the menus changes to my language and also the 
keyboard layout changes. This i really nice i think but it seems most 
distribution dont offer this on boot... so i have to use GRUB in english 
and change language when i get into GNOME or what ever.

Where does this "F1 Help F2 Language F3 Keymap..." come from?

In Debian for example i have to manually type what language to start in 
and keymap to use and this is not so nice because first i have to 
remember what to type (cant use webbrowser to search for it) and 
different distributions seems to use different codes and also the menu 
during boot is in english and the keyboard layout is incorrect so it 
makes it harder to type in the codes like "=" and "_" and "-" because 
they are not on the correct places during boot.

Basically i'm trying to help get Linux distributions better in my 
langauge so we can have danish translation from the beginning like the 
Ubuntu live image i tested.

