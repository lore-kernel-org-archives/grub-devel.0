Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YRJXB-0003a7-Ki
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2015 06:56:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37673)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YRJX7-0003V4-T2
	for grub-devel@gnu.org; Fri, 27 Feb 2015 06:56:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YRJX3-0005YW-EK
	for grub-devel@gnu.org; Fri, 27 Feb 2015 06:56:41 -0500
Received: from mail-we0-x22b.google.com ([2a00:1450:400c:c03::22b]:41265)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YRJX3-0005YQ-90
	for grub-devel@gnu.org; Fri, 27 Feb 2015 06:56:37 -0500
Received: by wevm14 with SMTP id m14so19784536wev.8
	for <grub-devel@gnu.org>; Fri, 27 Feb 2015 03:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=WFTWI3WzXn1gNInVHYBAWMCR3FJtBQFz9Zw2o6xy8qg=;
	b=P5PfOK6LV+5mCPPsM4HdYoEprPVVNNX+goNG84a4RlUM1ibRilphg7NRvYFYR09Mid
	TeolS6y/gzaEO2aNW/AkaQTQg1ZQTo7Q6JaSM8AycQKeoB4HrsZB7mVSMXf3E0TFmddE
	Az+96uJ3cf1qIuy3Y+ALAR+fl0krFiDjPrgQRX3br0mICq4m8vhgEu47kDydjRivV5Cw
	Co2Xa1L5beA2x5MLMRVk4pVNIk1+CdNASfRQ7Q1PavHwl9ClNJlrCUmh5owbG7XAkhK2
	bFEeLOOke1+80Nw7sFEMILDV8hzCJFsDMGrRI+C+WkpbsZm8rJUA8mAxGpBcUYrxfKN4
	6emw==
X-Received: by 10.180.211.111 with SMTP id nb15mr5446810wic.37.1425038196529; 
	Fri, 27 Feb 2015 03:56:36 -0800 (PST)
Received: from ?IPv6:2620:0:105f:fd00:863a:4bff:fe50:abc4?
	([2620:0:105f:fd00:863a:4bff:fe50:abc4])
	by mx.google.com with ESMTPSA id u18sm5606572wjq.42.2015.02.27.03.56.35
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 27 Feb 2015 03:56:35 -0800 (PST)
Message-ID: <54F05B72.3060503@gmail.com>
Date: Fri, 27 Feb 2015 12:56:34 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.4.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] grub-extras/lua: add fs label to grub.enum_device
References: <CAG1y0sfR63XLP5dxoZjiBxFLEnoqv+-6HKAh-0G40TF21=y_qA@mail.gmail.com>
In-Reply-To: <CAG1y0sfR63XLP5dxoZjiBxFLEnoqv+-6HKAh-0G40TF21=y_qA@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22b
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
X-List-Received-Date: Fri, 27 Feb 2015 11:56:43 -0000

On 27.02.2015 12:47, Fajar A. Nugraha wrote:
> +  lua_pushstring (state, label);
What happens if label is NULL?

