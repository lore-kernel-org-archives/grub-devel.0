Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gheHC-0002kX-Gw
	for mharc-grub-devel@gnu.org; Thu, 10 Jan 2019 12:37:54 -0500
Received: from eggs.gnu.org ([209.51.188.92]:60672)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1gheHA-0002kG-84
	for grub-devel@gnu.org; Thu, 10 Jan 2019 12:37:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1gheH9-00012n-98
	for grub-devel@gnu.org; Thu, 10 Jan 2019 12:37:52 -0500
Received: from mail-oi1-x22a.google.com ([2607:f8b0:4864:20::22a]:36662)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bruce.dubbs@gmail.com>)
	id 1gheH9-000127-3y
	for grub-devel@gnu.org; Thu, 10 Jan 2019 12:37:51 -0500
Received: by mail-oi1-x22a.google.com with SMTP id x23so9949213oix.3
	for <grub-devel@gnu.org>; Thu, 10 Jan 2019 09:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-language:content-transfer-encoding;
	bh=SQyxDzLpz5B+2by0cJ74Hp7mLPo0zDUP2vMkQq7ndwI=;
	b=Ay0ePPsjcslI468ccIqnFhNqULYdjIj/7O8HsPdtoPXrvdu+35msUR3OnPl2Jrct9w
	3FvS8vXbcWG05fnA4waS72j1pJMBkRY/ZrSiJ60beFDyUNzOTCFhAbea7qlBvt9Sg6nm
	EuqSSpQQmdXjZqZxgX8PIfMJsJpnRn6TiaeHzMpE0TYAbkth0VgdkrJR5P0uqmYW5Swi
	9rVMfk+uNDGiHK363k4/zSR7TfAKbHhn5EFrj69rw45PDX2ds60m2er5yxxRMYXk1HcJ
	PyDEn79Jr4wLI4WYRhvZnVMefuvGEx3KJp+BoOpBs8csmminSBzmK8uo68ywN8KcEJNM
	EUTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-language:content-transfer-encoding;
	bh=SQyxDzLpz5B+2by0cJ74Hp7mLPo0zDUP2vMkQq7ndwI=;
	b=d2WNScpAR84Wed27wAlQBinVv/2CE2jkGtoOfr9Y3C572F8pxfdF1LMyka5LFImkEM
	fPo4ZRxsrnwbV0FmhHaKMddREbEBXSGb8UFAUerbZyvTLOOZrWxjxCbT4awyJc8K4It4
	n3C5y17J9CBoRUOYUdmAz/9ui1E0Vt2/ebjswpU6Cai3W0KGxak85lOxLsl45AKaEt3t
	53FRiQGV7Y/hQ1jSgyWE6LiEZLCeHeSuBBemD2XfCbfHOuuOMouTbqczEVqUW1X+crr9
	n18TVwWEJ5ZZT5QzJI+1O6jwWK1ZdUMME7uKpbMJMlyqCQWEqxrGdN0lCH0B6AdQdQRG
	Sklw==
X-Gm-Message-State: AJcUukfuaBfNLlgk2ivJd0jMRlsF1vY5JooxbPTlLqDWcMiNtfZxOSAU
	EThHOjb/aNcHYdOqM5VjeS/7ma/j
X-Google-Smtp-Source: ALg8bN6W5AE1lFF0Humk0WYbTI0cAA6qHKmf/rZ+bfTe+gHQr7u4ExXkRDiaYp+4XaoMFJiz2Eoq9Q==
X-Received: by 2002:aca:49cb:: with SMTP id w194mr6782523oia.114.1547141869608;
	Thu, 10 Jan 2019 09:37:49 -0800 (PST)
Received: from [192.168.0.82] (cpe-70-123-227-116.satx.res.rr.com.
	[70.123.227.116]) by smtp.gmail.com with ESMTPSA id
	v20sm39971279otp.10.2019.01.10.09.37.48 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 10 Jan 2019 09:37:49 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Bruce Dubbs <bruce.dubbs@gmail.com>
Subject: bash completions in GRUB
Message-ID: <f402b84d-9d29-5170-e82d-661acc3d1017@gmail.com>
Date: Thu, 10 Jan 2019 11:37:48 -0600
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::22a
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
X-List-Received-Date: Thu, 10 Jan 2019 17:37:53 -0000

It appears that GRUB is not consistent with other applications when 
installing the bash completions script.  I suggest the following patch:

diff --git a/util/bash-completion.d/Makefile.am 
b/util/bash-completion.d/Makefile.am
index 136287cf1..a15bef9c9 100644
--- a/util/bash-completion.d/Makefile.am
+++ b/util/bash-completion.d/Makefile.am
@@ -6,7 +6,7 @@ EXTRA_DIST = $(bash_completion_source)

  CLEANFILES = $(bash_completion_script) config.log

-bashcompletiondir = $(sysconfdir)/bash_completion.d
+bashcompletiondir = /usr/share/bash-completion/completions
  bashcompletion_DATA = $(bash_completion_script)

  $(bash_completion_script): $(bash_completion_source) 
$(top_builddir)/config.status

------

We do have a simple workaround by just moving the file after 
installation, but that shouldn't be needed.

Also, is there a new stable release being planned?  If so is there a 
target date?  The last release was April 2017.


--  Bruce Dubbs
     linuxfromscratch.org


