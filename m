Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cIiGp-0000GP-EA
	for mharc-grub-devel@gnu.org; Sun, 18 Dec 2016 15:41:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54032)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cIiGn-0000F7-7K
	for grub-devel@gnu.org; Sun, 18 Dec 2016 15:41:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cIiGk-0007li-7P
	for grub-devel@gnu.org; Sun, 18 Dec 2016 15:41:21 -0500
Received: from mail-lf0-x229.google.com ([2a00:1450:4010:c07::229]:33656)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cIiGj-0007kW-W3
	for grub-devel@gnu.org; Sun, 18 Dec 2016 15:41:18 -0500
Received: by mail-lf0-x229.google.com with SMTP id c13so41762579lfg.0
	for <grub-devel@gnu.org>; Sun, 18 Dec 2016 12:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=l+wcsU5lrw6k3h+w5o+VRiPoApfTXbsGzFo1JQYmwz8=;
	b=ffzv6T5bc82tLUfXiW4NeK1Z9vyFcp6enBDGdI4NxRGDm4jfuzrjXseHGzpLsBOjGG
	l4VtTMljRmWbLfqbuD5aYyG8miaeyzNX69W/H1tJO7HnRrAIdtwK07YIOrgmptf9Q8fv
	78oWDl6zuUHNvDGNIoIzZAZaZhggcqtD2WopoWOJetzuAVK0461PxbNJ238JO75nLTtx
	QW3Q+Eb85QKhbRasrh9qTt6+Vae/UnE02R7Gk3/7tVN8IjWhRO9wwdNawtErSbm2//h2
	wVEFkcLdiEhH4HOnXFwRvR9u3OZLd4JLpw7K69QfvrCmpOyH0Lm/JRgzfOtkiDC1PEhP
	4ANg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=l+wcsU5lrw6k3h+w5o+VRiPoApfTXbsGzFo1JQYmwz8=;
	b=qZQmKUwTpdAX7w9a467PLslKO5BfM/mJ0aKJBNa/HWn2KqgsBkhvOce5gkto2pKwz7
	+OCqp9SfkyOwnpbLA6DNJztsUgxHCJ1cH6Yq59wxfl3aRF5vRVHXY+0mQSyF1SrwvzjL
	XptwbsSlFN8TmCEdXl+HWnMUsjJ+rL+nZQKDSkXSQo8TN7Dc5sXd2X89AfsV4F/FVDN9
	Fme/VhHewiuY2my97k0Ci/nJcx34c3WZmQpFueb9sKZoF3yITn1HGaRBN546G3w+13ra
	c6YRy04w8xUF2newFcZ11DMxqNzs18aruzafWMruVXKMIAvTEUxhMK3Ksc5jW0cc/bW8
	laeA==
X-Gm-Message-State: AKaTC00q6lBXGKwbsES+WRa/buA/Hkq11cJIQmwD2KALDG9yqNq2BQtgzin4BC2G1BOoeQ==
X-Received: by 10.25.10.6 with SMTP id 6mr3587682lfk.63.1482093676515;
	Sun, 18 Dec 2016 12:41:16 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-110.pppoe.spdop.ru.
	[109.252.90.110]) by smtp.gmail.com with ESMTPSA id
	x142sm3168913lfa.32.2016.12.18.12.41.15
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 18 Dec 2016 12:41:16 -0800 (PST)
Subject: Re: [PATCH] include sys/sysmacros.h for getting major() definition
To: Khem Raj <raj.khem@gmail.com>
References: <1482090557-15453-1-git-send-email-raj.khem@gmail.com>
	<7403132d-12f4-a41f-7259-d2004c01350f@gmail.com>
	<9DE3275F-0D26-4757-A74B-9FA574376DBE@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <e7397ee7-4b73-db17-fde0-fb88b4a4cbcd@gmail.com>
Date: Sun, 18 Dec 2016 23:41:15 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.5.1
MIME-Version: 1.0
In-Reply-To: <9DE3275F-0D26-4757-A74B-9FA574376DBE@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::229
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
X-List-Received-Date: Sun, 18 Dec 2016 20:41:22 -0000

18.12.2016 23:38, Khem Raj пишет:
> 
> Thanks for your review. On further investigation the issue seems to be autoconf related
> with commit
> http://git.savannah.gnu.org/cgit/grub.git/commit/?id=7a5b301e3adb8e054288518a325135a1883c1c6c <http://git.savannah.gnu.org/cgit/grub.git/commit/?id=7a5b301e3adb8e054288518a325135a1883c1c6c>
> 
> grub is using AC_HEADER_MAJOR to find this out, however the check is failing

Please attach config.log.



