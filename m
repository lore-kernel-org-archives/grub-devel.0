Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bYp8B-0003Q9-0O
	for mharc-grub-devel@gnu.org; Sun, 14 Aug 2016 02:42:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37945)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bYp88-0003Q0-8Z
	for grub-devel@gnu.org; Sun, 14 Aug 2016 02:42:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bYp84-0003NG-4P
	for grub-devel@gnu.org; Sun, 14 Aug 2016 02:42:43 -0400
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:34816)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bYp83-0003NB-T0
	for grub-devel@gnu.org; Sun, 14 Aug 2016 02:42:40 -0400
Received: by mail-wm0-x234.google.com with SMTP id f65so42279010wmi.0
	for <grub-devel@gnu.org>; Sat, 13 Aug 2016 23:42:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=eITM1stGXiyyI0+BIUQR2RWzQLFcua5VbkMm8EhoBzQ=;
	b=lvr6G8JlI5tJOjLOCR7shKMQ511qRwz52IbXmkm9Jy42c808lkUUxG9QUUm9VtUJA7
	IaC25RpfHF6RCLSg/uESdfonioSh6WXqsvnMHkhWGc53SCuCY4vozCDpwfP/TMS+fRJ8
	f8Wwow1kfz/UCVWQD/QkqUpMsleHHkV/d8wuHTN5GcJ3f+zQO2txoEF4ibSOsoc4oK8Y
	COT0vjKgcGf420jWnKjiNiZUiLA7y3ARn9828A1EtMbkTZlFeRuSyoBTAIw6/laRjjkr
	OKvs+SvoZ4VoTEY/kR91yPCgdUJqrhSsfFo1uRswDTTN8TjLl54smpqBIxbyZdHsHJD3
	5Pkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=eITM1stGXiyyI0+BIUQR2RWzQLFcua5VbkMm8EhoBzQ=;
	b=KfW4MyxLtndZnJ471Muq8rYrtXhe9fQoD1lH3HJq+JQgm6R4tSayeg0WARt64NrVOL
	sgzyMTTKfMrFTTcx9QRZUr8rql/fI2QlR8ymOH3W8SJjRALgr9SeSvvSZPDCVHQ0kfn2
	xzn479AojmbZHxvt4covLINhXxxd91fbpDIeGn4kt/rmeN59PSWQbG6tzf7XvfSeo22l
	a7aehWzDNJ9zEaEAta94+aNKUu749JexyHnxhLB9/EsmYyVmJ6d8Hd6b4wrOg3Zd0C/A
	T+y/51/aX8Tw6m1+paqOP/kQHAfome/ULgOZtLBfq1hLYHtaGZDo55cYjY3ZVvjoTl/i
	zP7A==
X-Gm-Message-State: AEkoouus9KCX86WubOdxLYOVTuguIvoaTu6RT2L9CBo8acmDPVVpRk4FrsXRdqejcBAjVA==
X-Received: by 10.25.161.76 with SMTP id k73mr3734844lfe.26.1471156958652;
	Sat, 13 Aug 2016 23:42:38 -0700 (PDT)
Received: from [192.168.1.43] (ppp109-252-91-231.pppoe.spdop.ru.
	[109.252.91.231]) by smtp.gmail.com with ESMTPSA id
	h30sm2720559lji.39.2016.08.13.23.42.37 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 13 Aug 2016 23:42:38 -0700 (PDT)
Subject: Re: Grub module to return partuuid of a device such as (hd0, gpt1) at
	boot time
To: grub-devel@gnu.org
References: <cfd1e050-0f8d-839b-c8ba-41da915d2cb6@ou.edu>
	<57AF593D.4090608@gmail.com>
	<d638a911-0114-2155-dbf0-2b94ff1d581b@gmail.com>
	<CAN9vWD+W02T_ePYA1a4C607EdF2rdaZFZRYJWDdvN6m4CVVsLg@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Enigmail-Draft-Status: N1110
Message-ID: <bb95abc1-887c-43ea-20c7-6a4080fc5793@gmail.com>
Date: Sun, 14 Aug 2016 09:42:37 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <CAN9vWD+W02T_ePYA1a4C607EdF2rdaZFZRYJWDdvN6m4CVVsLg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::234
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
X-List-Received-Date: Sun, 14 Aug 2016 06:42:46 -0000

14.08.2016 07:12, Michael Zimmermann пишет:
>> Not sure why, but whatever reply I chose Thunderbird and Gmail only
> reply to list.
> no idea about thunderbird but in GMail you have the small arrow beneath the
> reply buttons, click it and select "Reply to all".
> 

Should I repeat - "Whatever reply [option] I chose"?

Actually list apparently sets

Reply-To: The development of GNU GRUB <grub-devel@gnu.org>

(TB helpfully does not show it in full headers ...).

Assuming that "Reply to all" is defined as "sender and all other
recipients" this behavior is also correct, as sender in Reply-To should
have precedence over sender in From.

Oh, and Gmail does not even offer "Reply to all" if message does not
have other recipients. Did you actually try it on any mail to this list?
This is different for other lists (e.g. help-grub), where Reply-To is
not set. BTW I have "Reply to all" as default in Gmail as I just found :)

This changed relatively recently. I wonder who did it and for what
reasons (I can of course imagine reasons).

