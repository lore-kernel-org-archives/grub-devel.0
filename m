Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cyPKC-0006oF-LG
	for mharc-grub-devel@gnu.org; Wed, 12 Apr 2017 16:57:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41649)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nicole.king464@gmail.com>) id 1cyPKA-0006o7-Hl
	for grub-devel@gnu.org; Wed, 12 Apr 2017 16:57:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nicole.king464@gmail.com>) id 1cyPK7-0004Lt-Hd
	for grub-devel@gnu.org; Wed, 12 Apr 2017 16:57:10 -0400
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:38260)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nicole.king464@gmail.com>)
	id 1cyPK7-0004Kc-BW
	for grub-devel@gnu.org; Wed, 12 Apr 2017 16:57:07 -0400
Received: by mail-wm0-x232.google.com with SMTP id t189so33269530wmt.1
	for <grub-devel@gnu.org>; Wed, 12 Apr 2017 13:57:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=RaFHjL24/EsxJMSVY6ojoezKkUeS5Yq+5KQpkKBRSA8=;
	b=N4w9p+XsqrUvT0TQti8D96emFEQ83CZ1sEf5rE9haq5CH37eQffT1VzRbyU5K6QNSt
	Ofuar7cZKuwco6HxV81As4q6z4iItGfS2BRW9ncl+CIBNDcmJOFwDdXYU/pvQFg52QUV
	lu49nriSSfD49kIuLNtyxXrM6iwX3xFAJt/Ea+ZuRlG3HqpEbn0+7ZVXnZQWy/zqOgzW
	3eZByZaB1jCttXBp0l4N72UAQx6RIjmJf8JQMqBESa0YrRhc6vWSR775LqV/14eiOAhG
	cofuIcE+buI7TQpSVfXNqvbyUCUAjhf+fEkdR7MHUZR1YIMWRkhp+2EKl95QdpUBIxms
	jZFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=RaFHjL24/EsxJMSVY6ojoezKkUeS5Yq+5KQpkKBRSA8=;
	b=s668FjYEdKXDO1O7cdgJ9RIjpsx1Y1hXLnDv+fnitmeir6UGWQH3fADWl6GtjbxiuY
	NGs1l5+27BTyO3mzdKyfWbE15TIcF8n3QWzl4oJF+YVgGXmxz9TYDWUT0JQ88/lNhvLC
	6DsZfh+DkZy0XhAqzUuCLqYSiAXu+Zuw3LJJGUovyxp0N4+ayu8Ph/ZfzjFExlsFOtis
	pYjlLeew36aUR1DjVE7sNN5yetI4e6kfq8D5AgHGwIcpG9Gz/sh5f3AsFMmpNOYQncw5
	rljSGbqMQ64ckKf/zvcFsyqmyV0DnDNH2U1a/WV/tWf0yJLMCUKIJDZxU3/e7GV412/k
	BfmA==
X-Gm-Message-State: AN3rC/7dy7RKzms2b0HNo+ZV0M/OL8HS1KxY3yp5uZdb3OpCmxYSJ5b4
	xVzVv55Z97Dmbudn
X-Received: by 10.28.98.66 with SMTP id w63mr144710wmb.33.1492030626081;
	Wed, 12 Apr 2017 13:57:06 -0700 (PDT)
Received: from [192.168.254.200] (82-69-89-171.dsl.in-addr.zen.co.uk.
	[82.69.89.171]) by smtp.googlemail.com with ESMTPSA id
	q31sm26424347wrb.3.2017.04.12.13.57.05 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 12 Apr 2017 13:57:05 -0700 (PDT)
Subject: Re: Contribution
To: grub-devel@gnu.org
References: <mailman.65479.1492027745.22739.grub-devel@gnu.org>
From: Nicole <nicole.king464@gmail.com>
Message-ID: <22396db5-b537-08b0-dd5a-30974afe1cf9@gmail.com>
Date: Wed, 12 Apr 2017 21:57:04 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <mailman.65479.1492027745.22739.grub-devel@gnu.org>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::232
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
X-List-Received-Date: Wed, 12 Apr 2017 20:57:11 -0000

Vladimir,

Thanks for your attention. The modules are there if you want them, if 
not, I'll use them locally, only.

Nicole



