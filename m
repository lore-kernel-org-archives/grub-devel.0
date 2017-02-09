Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cbv8z-00087U-0u
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2017 15:16:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60269)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cbv8x-00087O-1s
	for grub-devel@gnu.org; Thu, 09 Feb 2017 15:16:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cbv8u-000521-An
	for grub-devel@gnu.org; Thu, 09 Feb 2017 15:16:38 -0500
Received: from mail-lf0-x243.google.com ([2a00:1450:4010:c07::243]:34734)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cbv8u-00051q-3B
	for grub-devel@gnu.org; Thu, 09 Feb 2017 15:16:36 -0500
Received: by mail-lf0-x243.google.com with SMTP id q89so1290399lfi.1
	for <grub-devel@gnu.org>; Thu, 09 Feb 2017 12:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=Ox0kh8Mk+aHyOqmE6qqGiDfB8lk77z+sWkc8sXReMVE=;
	b=FI/AsOud6oIkkMV+zHcuuk9l5jc2ddP9g8BoSK3+bioalWjEV/xVcG1bPM2eY6RMQL
	SzTQZ2ZH0UGZQcNQw+FX20ScwLI3J4Ks1IR9qoBidjERHVnxsq99xIVqes1fY7NkNlpf
	JaSMN7ibdjAACJ/2VQH33rIS8gqHlwc0RxRWcirp39DJbXMrwzH5/o6o1LnsxNCzVyQs
	ARslc/nHJDdgfCwAzQULfO0vRfMrqM0A+su8/Aab7wIkyGQMYjTTDZMsq1GyDVBx7zjY
	dd/mo6bqF8M8CjeaAHcoyi0TFXA0woQI/sn520ZfTkZ/Hz33R/zF6O7C6JNXVq9Hcth/
	C58g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=Ox0kh8Mk+aHyOqmE6qqGiDfB8lk77z+sWkc8sXReMVE=;
	b=YkJPDMDhp/VuTaxLWgBs1DTc3gID6iIDALSjwTnxhRP7dlp+vgfbbb6sp3PLS0xVgL
	rY1hxBSSfL79M9Wj5mClVzIa2wjksApBt219N9DtFKpwa93Anju5dH5rXQXdCjG911Vw
	sFqXf3/buTkjAfmVmPdDh5uLQDDk0T5DbRmmFMpP69WeR+Z58YflotVkpGHHH8uVwkKQ
	q8PKi8054MqT1uHtK2r/k5HYAR+dO41yeRB7+qIZKaSXQxLezRBfJEf1FxFTBAoUa3Mb
	TWrap2GJd81jDFnF1MutLW0Q6ubm1JmnnUm2XND7O3qNeot1BFtI7hh1v+aWs26DO0lK
	Q88A==
X-Gm-Message-State: AMke39lJBn45MIFD079uHJLrnMtEBmZZbnu5NQPeCT0R+xsEmMaYJg3BjafkZD0xjXP0hg==
X-Received: by 10.25.21.96 with SMTP id l93mr1801107lfi.136.1486671394547;
	Thu, 09 Feb 2017 12:16:34 -0800 (PST)
Received: from [192.168.1.6] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129]) by smtp.gmail.com with ESMTPSA id
	h76sm3816280lfg.39.2017.02.09.12.16.33 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 09 Feb 2017 12:16:33 -0800 (PST)
Subject: Re: Quation about build grub source code
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <CAGjSRkgreqa+ao2ySFaVXNT1pg5AbzTFWVJYgLP_Y7mFxb4Tiw@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <21259129-1044-dc22-cf6a-254254313796@gmail.com>
Date: Thu, 9 Feb 2017 23:16:33 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <CAGjSRkgreqa+ao2ySFaVXNT1pg5AbzTFWVJYgLP_Y7mFxb4Tiw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Thu, 09 Feb 2017 20:16:39 -0000

09.02.2017 19:46, Andre Bigijani пишет:
> hi,
> I'm develop my own simple os and for boot it i wants to use grub
> how can i compile grub source code with cygwin64 in windows for get
> loader.o file?
> 

INSTALL lists prerequisite packages and how to build from snaoshot. If
you follow INSTALL and get errors during build, post them here.

