Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ca4Va-0006OL-O4
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2017 12:52:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45753)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ca4VY-0006Ne-94
	for grub-devel@gnu.org; Sat, 04 Feb 2017 12:52:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ca4VV-0004aA-5d
	for grub-devel@gnu.org; Sat, 04 Feb 2017 12:52:20 -0500
Received: from mail-lf0-x243.google.com ([2a00:1450:4010:c07::243]:33074)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1ca4VU-0004ZD-Uc
	for grub-devel@gnu.org; Sat, 04 Feb 2017 12:52:17 -0500
Received: by mail-lf0-x243.google.com with SMTP id x1so646631lff.0
	for <grub-devel@gnu.org>; Sat, 04 Feb 2017 09:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=ujLgnL0ljxwDFlmG/Uv9OwGUY8TTS/1TyVvgKDUOeCo=;
	b=M90QI9vMarOcqZeBB70W+/HXM9VWFJefBrpT8xOp47wgrZyTMzx2Jp/ev5JOH+pev6
	PyZxN+U7q0FuiSjEg+Bc6+shuWABy3i+lQaCAeezVOqjJO5lMSLon9U7UcvR3Brquoj4
	Z4e+43b20V4CVUNmAnm0ouKILUCQKXdoeRSopvotn8Y1eutrdMXS6wekHdUY4P/pbmAT
	5HgSemjMm6BCkbsGtQDgRMIUIfW7iX+cNG/4nS03SBsFZSpi5+m/3b7RiUnNZLrOfYzs
	3rFjE9d6IFo8a6FsYR1UpkC1HjqiWQ4z5FaeQjJ/MeqXKkvNR737MhPAHLuSNPBGkMcq
	msFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=ujLgnL0ljxwDFlmG/Uv9OwGUY8TTS/1TyVvgKDUOeCo=;
	b=nHUXxb5b7xtK40wf13vr7SOwbcPdVjtx5hkZKeICoOlL0kOQ40f4cOZoAO0KT8AtNR
	zLxs840mCnXqIjy5x7lhlKRolNUCzEEl+c8PSBL4JGScevfhYe6GfB9DQBrc+dDI5VnH
	QKTZDOjioKuNVDMkzPj7zafEN077IOXG6SL7wv+FDEj87FEigEt34V1Wq2T86UCpjRs+
	obKWdULOFDQSgO5Z2WpQ258bs5q8YOhYOHn7FO1wcksuemQuIvzQ1ziiU6moiESKCji0
	7bni/0VLZyacQyROyo3f9zEGPvkdMmrql19gBFWGFhTCA/Pezd5TnFO1PuFwM6wPhS9A
	mlYQ==
X-Gm-Message-State: AIkVDXIn3mzqR4g4Rd9xlFvazdx6AClsOBF5HwFNidYWrLUBrbj/HpUTz2/9BbrJ169DGA==
X-Received: by 10.46.77.17 with SMTP id a17mr1106751ljb.2.1486230735064;
	Sat, 04 Feb 2017 09:52:15 -0800 (PST)
Received: from [192.168.1.5] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129])
	by smtp.gmail.com with ESMTPSA id p19sm8735769lfe.1.2017.02.04.09.52.14
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 04 Feb 2017 09:52:14 -0800 (PST)
Subject: Re: Booting a system in a specific language
To: grub-devel@gnu.org
References: <9d85e7be-6172-a3af-7646-bd3dd83256bd@gmail.com>
	<86618457-ded6-9139-8d24-f54e18b983a2@gmail.com>
	<5fb018ea-1c93-e7b9-1600-4998d881623a@gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <e44c68b5-0917-9802-8d76-782c9453f908@gmail.com>
Date: Sat, 4 Feb 2017 20:52:13 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <5fb018ea-1c93-e7b9-1600-4998d881623a@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::243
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
X-List-Received-Date: Sat, 04 Feb 2017 17:52:21 -0000

04.02.2017 20:47, scootergrisen пишет:
> Den 04-02-2017 kl. 18:26 skrev Andrei Borzenkov:
>> 04.02.2017 20:04, scootergrisen пишет:
>>> I test out different Linux distributions and some distributions offer to
>>> select language during boot and some does not.
>>>
>>> It helps when i can select language and keyboard layout etc. during boot
>>> so i dont have to change the language etc. from inside GNOME or what
>>> ever.
>>>
>>> But does GRUB have anything to do about booting a system in a specific
>>> language or does each distribution modify GRUB to be able to change
>>> language.
>>>
>>> Some distributions seem to be able to change the language of the GRUB
>>> boot menu and some does not.
>>>
>>
>> Internally GRUB supports l10n (reimplementation of gettext). Some
>> distributions install language catalogs; how they select them is
>> distribution-dependent. But grub-mkconfig and scripts that are shipped
>> with GRUB itself do not make use of this and emit strings in fixed
>> language, as set at the time grub-mkconfig runs so you cannot change
>> menu language without regenerating it. That would be something to
>> consider after 2.02 release.
>>
>> As for keyboard layout, unfortunately only at_keyboard supports run-time
>> switch and it apparently has problems on real hardware. Default BIOS
>> input driver has fixed layout. There was proposed patch to implement
>> layouts on top of extended keyboard BIOS interface.
> 
> For example if i try Ubuntu live image.
> I'm not sure if it uses GRUB but i think so.
> When the image starts and i press a button i can select language.
> 
> And i get something that looks a bit like
> https://help.ubuntu.com/community/Grub2?action=AttachFile&do=get&target=grub2.theme.bennett.png
> where you have F2 and F3 at the bottom to select language and keyboard
> layout.
> 
> If i select my language the menus changes to my language and also the
> keyboard layout changes. This i really nice i think but it seems most
> distribution dont offer this on boot... so i have to use GRUB in english
> and change language when i get into GNOME or what ever.
> 
> Where does this "F1 Help F2 Language F3 Keymap..." come from?
> 

Most likely syslinux

> In Debian for example i have to manually type what language to start in
> and keymap to use and this is not so nice because first i have to
> remember what to type (cant use webbrowser to search for it) and
> different distributions seems to use different codes and also the menu
> during boot is in english and the keyboard layout is incorrect so it
> makes it harder to type in the codes like "=" and "_" and "-" because
> they are not on the correct places during boot.
> 
> Basically i'm trying to help get Linux distributions better in my
> langauge so we can have danish translation from the beginning like the
> Ubuntu live image i tested.
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


