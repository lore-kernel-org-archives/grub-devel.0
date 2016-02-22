Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aXlWZ-0003xe-6Q
	for mharc-grub-devel@gnu.org; Mon, 22 Feb 2016 03:07:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37183)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aXlWW-0003tO-NP
	for grub-devel@gnu.org; Mon, 22 Feb 2016 03:07:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aXlWS-0008Su-U7
	for grub-devel@gnu.org; Mon, 22 Feb 2016 03:07:16 -0500
Received: from mail-lb0-x22a.google.com ([2a00:1450:4010:c04::22a]:34011)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aXlWS-0008SU-KP
	for grub-devel@gnu.org; Mon, 22 Feb 2016 03:07:12 -0500
Received: by mail-lb0-x22a.google.com with SMTP id of3so77335265lbc.1
	for <grub-devel@gnu.org>; Mon, 22 Feb 2016 00:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type:content-transfer-encoding;
	bh=uZzZ6Lj91sVH2XldjSgH+MjUURL+wZZQAplaXGVFADw=;
	b=0rtb+KaZJ74GPswO5rCNE2Dh07C+Au/TlmF0d7K20aQ2KAdjnhO5c8r2RKPNCS7crZ
	fOtjAMP2bSrxmcbb8bkhfk5p2vc8HD/Vu8u5Chego3TYnOIHHoZWi62v2eM7xT5ESEPe
	ekhyYjsr75R1WiPbDqqLysTgwV27EtzBmaW1RAjsWL2RI3GUGPE/w5kg4Xy9Hj8uRXcI
	BQVlZ8rS/hQe5M1g7R9wbetQ1CcyFDKM7XYmZRcPzvZAFShS2RHDo9MnCxoZ+NfAuLZm
	tZ7pYU8E8evgfVrF7vrvas0oPAr8fmq4F8PvkMKx2ys6KtI88Gnc/v4O4Jx33ExANcVj
	z+yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-type
	:content-transfer-encoding;
	bh=uZzZ6Lj91sVH2XldjSgH+MjUURL+wZZQAplaXGVFADw=;
	b=Rcu9Xmi8ZIf0iET6OvZANh/MsZC+/eZeF1lQt4XkVtKhKLLkrEo7wX0IjR2AXHaEe5
	a79ZlW9u9/MEeVlkAmg3hn9lCRs+FkyLOJ/YCj9k8JRIsN7R7nWn4w7OJFlA1bucyXwv
	1z99Ds4bZNZ454RU4iyulKFU/HlezosYfJGy0KMRQ1B0aSVp90hizSRpGn2CjaOzhVmj
	YQNA4Upiu8z5kjQP72Pp0bcsZkqB3t1F320xYw2czucb6mhoWO92bCvIetTXSa92H5HM
	iQqKY7uu3Eyp1XpxWdmPCEekB4vu7uv1WUBY3ylJ5jTixEjcMQQYBKLzI+IfeHtPqXCY
	Tvhw==
X-Gm-Message-State: AG10YOSXv0JA0m4MLaY6z63eKy6eyFoxNOj4A7RKSqRysgtxFTV78oQ6b5rwrlubjdiT/g==
X-Received: by 10.112.151.134 with SMTP id uq6mr7862604lbb.18.1456128431903;
	Mon, 22 Feb 2016 00:07:11 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159])
	by smtp.gmail.com with ESMTPSA id h8sm3111133lbd.48.2016.02.22.00.07.10
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 22 Feb 2016 00:07:11 -0800 (PST)
Subject: Re: [PATCH V2] net: fix ipv6 routing
To: The development of GNU GRUB <grub-devel@gnu.org>,
	=?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>, kernel-team@fb.com
References: <1440775489-21046-1-git-send-email-jbacik@fb.com>
	<55FE817B.2020307@gmail.com> <56A22839.5030503@gmail.com>
	<56A23AC5.8040404@fb.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56CAC1AE.1080408@gmail.com>
Date: Mon, 22 Feb 2016 11:07:10 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
In-Reply-To: <56A23AC5.8040404@fb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::22a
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
X-List-Received-Date: Mon, 22 Feb 2016 08:07:17 -0000

22.01.2016 17:20, Josef Bacik пишет:
> On 01/22/2016 08:01 AM, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
>> Were Andrey's comments ever adressed? Other than his comments the patch
>> looks good.
> 
> I haven't addressed them yet, had other issues come up and this is
> working for us fine in production.  I'm getting a test environment set
> up so I can make his changes and then verify nothing broke and then I'll
> send a V3.  Thanks,
> 

I am confused - does patch series you sent later include updated version
or not?

