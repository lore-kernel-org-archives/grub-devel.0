Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aapgb-0005eF-4D
	for mharc-grub-devel@gnu.org; Tue, 01 Mar 2016 14:10:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56387)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aapgY-0005di-Hl
	for grub-devel@gnu.org; Tue, 01 Mar 2016 14:10:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aapgU-0002d8-8m
	for grub-devel@gnu.org; Tue, 01 Mar 2016 14:10:18 -0500
Received: from mail-lb0-x236.google.com ([2a00:1450:4010:c04::236]:33662)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aapgT-0002d0-UD
	for grub-devel@gnu.org; Tue, 01 Mar 2016 14:10:14 -0500
Received: by mail-lb0-x236.google.com with SMTP id ed16so26990776lbb.0
	for <grub-devel@gnu.org>; Tue, 01 Mar 2016 11:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=fZtk+FhPSz5EXh6WXvfDGYbgSnzhdc2MDOmcbbXcxtM=;
	b=zKw8z1ZjAHHE96koWp6MRZhW8gqQlTnQ081lONnvInwdXOkc6oANeDzhoQvK/PArl9
	lDX4ER+4hoAvSRqx6LpmLDulqJmw+QkqLgJusvJJS8A3GO9uzK00pvYOFxGTUgrP1jxO
	dgbQchl50wQd6S/ssvWQtmOOe2J6ECDTeBbqLs8BduMIMJ6BraphhEC7Zj3111rIc95N
	i7z7KS9PgIOsI9WxrzE7dp3abKl0ZfeW3W7Re9MjobB6qSad8giPtVipFDU5Ad2J0NxR
	X/v6Qgb65XCYo8/VYk1cLGp74PRpeYpNTYmvQjW/Z7+BaVJ0EclVInCivVRkOmAQLZn+
	OX3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=fZtk+FhPSz5EXh6WXvfDGYbgSnzhdc2MDOmcbbXcxtM=;
	b=A1y0PxpKcUyG1DLj7xKV5j7pGIZ0JPriXGtSRik9L0zFvpre3n7AZT3QIqswW7lCZS
	/DR0h3O/u2di5bT32hGvhJFoeAAnj8CK9egzalOPU8Fps+QAEu2//X656pl2Q0/mntl4
	0Le0FM51QJyLZudMaNh3EEaZmsYGlYmMooyA/VMNy2onP070NLNaxDUnvaW+KRnh+Bro
	DTWegC5yB3wZ+IdEICuEAD5ibg4cidHKqjRAP2/2tXFySbOpuVEiWjwHKJIRCwJ3HL3B
	UHAQIqN41wfBNHvJ6sDO5296FVAJUCZzFjmZ7gBLnuhIV+xOBU6kxkuAvO6ClW9S8kBR
	spQA==
X-Gm-Message-State: AD7BkJL0/5/6vvfmZgMTawvIursyJoSB3mmvrabrx3UN+0P/r1Nziz8X0h6VyKJZH3XSuw==
X-Received: by 10.112.134.165 with SMTP id pl5mr8730326lbb.126.1456859413188; 
	Tue, 01 Mar 2016 11:10:13 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159]) by smtp.gmail.com with ESMTPSA id
	193sm5168385lfz.26.2016.03.01.11.10.12 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 01 Mar 2016 11:10:12 -0800 (PST)
Subject: Re: 2.02~beta3 release
To: grub-devel@gnu.org
References: <56D30278.1090204@gmail.com> <56D32316.5040806@gmail.com>
	<56D323D3.7040909@gmail.com>
	<CAEaD8JPE9tO6FFHn1UJQsotzfSg2BoXT3hRfoZNUd13PWNAYWw@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56D5E913.3090306@gmail.com>
Date: Tue, 1 Mar 2016 22:10:11 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
In-Reply-To: <CAEaD8JPE9tO6FFHn1UJQsotzfSg2BoXT3hRfoZNUd13PWNAYWw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::236
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 01 Mar 2016 19:10:19 -0000

29.02.2016 11:16, Vladimir 'phcoder' Serbinenko пишет:
> On Sunday, February 28, 2016, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> 
>> 28.02.2016 19:40, Andrei Borzenkov пишет:
>>> You forgot to tag GIT. I think we discussed that release tag should be
>>> signed, not sure if this is achievable.
>>
>> Oh, sorry, was confused that tag name pattern is different from beta2.
>> We should pick one rule and stick to it (I do not really care which).
>>
>> I added signed tag in both formats now. Thank you for reminder.
> 


Something is strange.

bor@bor-Latitude-E5450:~/src/grub$ git log -n2 grub-2.02-beta3
commit b4fc7bc2fdfbcb726e9094d8b1848b393364de77
Merge: c4748ea 8207874
Author: Vladimir Serbinenko <phcoder@gmail.com>
Date:   Sun Feb 28 15:22:52 2016 +0100

    Merge branch 'master' into next

commit 8207874e5d0d05159fd8c531c87f0f6e4653b8a6
Author: Vladimir Serbinenko <phcoder@gmail.com>
Date:   Sun Feb 28 03:07:41 2016 +0100

    Release 2.02~beta3

bor@bor-Latitude-E5450:~/src/grub$ git log -n2 master
commit d017ea8ede3f76aaf6b6c9dabe3e96af0eebd395
Author: Andrei Borzenkov <arvidjaar@gmail.com>
Date:   Sun Feb 28 21:52:08 2016 +0300

    NEWS update

commit 8207874e5d0d05159fd8c531c87f0f6e4653b8a6
Author: Vladimir Serbinenko <phcoder@gmail.com>
Date:   Sun Feb 28 03:07:41 2016 +0100

    Release 2.02~beta3


I expected tag to point to commit
8207874e5d0d05159fd8c531c87f0f6e4653b8a6 on master.


