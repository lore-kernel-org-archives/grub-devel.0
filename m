Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVXIu-0005Lp-Pe
	for mharc-grub-devel@gnu.org; Mon, 23 Jan 2017 00:36:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46648)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mm7.4forums@gmail.com>) id 1cVXIs-0005LN-SN
	for grub-devel@gnu.org; Mon, 23 Jan 2017 00:36:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mm7.4forums@gmail.com>) id 1cVXIo-0000jj-0N
	for grub-devel@gnu.org; Mon, 23 Jan 2017 00:36:30 -0500
Received: from mail-it0-x242.google.com ([2607:f8b0:4001:c0b::242]:35869)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <mm7.4forums@gmail.com>)
	id 1cVXIn-0000jU-RH
	for grub-devel@gnu.org; Mon, 23 Jan 2017 00:36:25 -0500
Received: by mail-it0-x242.google.com with SMTP id o138so9106197ito.3
	for <grub-devel@gnu.org>; Sun, 22 Jan 2017 21:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-transfer-encoding;
	bh=sZfAJ/u8fZMgfek5BHU4mFRfuub/eCY+aZ8EqDr324w=;
	b=Xeky9pLjYBP7amGI+hJzxVF8VQjdPA4JRWW9OMqtXh70GekDAI2BOQsMfXdIgBJont
	ZcTWGTvdfRrfEG2E0YYtMu/9EtVV6QE7063IMBRs30awet2fQwZMQ0kUBM64Nl+O+KK1
	Pcf6hMCpgySZ0gt1a7zDNLf/ZN4Tjfvlow1Dyr20MHZe12SL6jMzzaWMHyofGjxTLx7m
	2QjixjFcvHk+y/33c97TyRUl0JiMhH7sXuWlqpRsSoluE7Ed+2oC/Wr9Iyyi7AKjnu0B
	z+pTtXUAHOor8m9EnLtM32R7JXolYTB/ltlY7oDZ6DY8vMdLpXGD350qAPJHrBy3O5/s
	48Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-transfer-encoding;
	bh=sZfAJ/u8fZMgfek5BHU4mFRfuub/eCY+aZ8EqDr324w=;
	b=cAhmRiJ1KqROa06+rd4Q3J8K4IkeZrbCVqQp568tFR1MXUQBC6Nwn3L6wP3MZ7opfn
	WW48tdmt1b8iKfZAoqkm0UKzqWZSdPxPULC+GzG/biOn68XX5ZRg15NmJX5Mh05bOgG+
	5CtgcBiTkRQRUF7VW0ZZiIRkZAtnTfexHsL0iYeB41+IdNQSiQluULfJGMbnj2RNg609
	eIpZjW9FSg5ft+wjrconiYCfG0akHzpld1Kbq9WYjFpk3VNZK7X8rSG5PPqfClDQ+COW
	QhZATppGfJ5XHn1faDfKdhwMcs0lrt1lxVxBlLBzJ8URTdBMJJkPsNKuKweVsJDbDdT+
	6M2Q==
X-Gm-Message-State: AIkVDXLtX5lAJOUSEW/IjfFywdsi+rSdEztQnWrO8N3eh6oSdcmX8XmaE7mUnz+++HU99A==
X-Received: by 10.36.245.5 with SMTP id k5mr13730080ith.100.1485149783461;
	Sun, 22 Jan 2017 21:36:23 -0800 (PST)
Received: from [192.168.0.4] ([104.158.245.61])
	by smtp.gmail.com with ESMTPSA id u63sm5917992ita.1.2017.01.22.21.36.22
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 22 Jan 2017 21:36:22 -0800 (PST)
To: grub-devel@gnu.org
From: "mm7.4forums" <mm7.4forums@gmail.com>
Subject: network access to menu
Message-ID: <e62b4fe9-46aa-351a-7e69-883c40b5264b@gmail.com>
Date: Mon, 23 Jan 2017 00:36:21 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.5.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c0b::242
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
X-List-Received-Date: Mon, 23 Jan 2017 05:36:31 -0000

Hi,

I've took a look into docs and code and have found that user can only 
interact with boot menu via scree/keyboard or console.

Unfortunately neither of these are available in some virtual 
environments. For example in Amazon AWS WC2 user can only look at 
(virtual) screen screenshot,

or system console log. No interactions available even via console.


Are there any plans to make access to Grub menu via network, something 
like a telnet service?


Thanks,

Mark





