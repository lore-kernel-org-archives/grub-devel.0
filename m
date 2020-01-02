Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1in87p-000765-08
	for mharc-grub-devel@gnu.org; Thu, 02 Jan 2020 16:35:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45532)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <techweaverhere@gmail.com>) id 1in7sQ-0003uD-KC
 for grub-devel@gnu.org; Thu, 02 Jan 2020 16:19:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <techweaverhere@gmail.com>) id 1in7sP-00077a-Ko
 for grub-devel@gnu.org; Thu, 02 Jan 2020 16:19:30 -0500
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230]:43238)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <techweaverhere@gmail.com>)
 id 1in7sP-00073x-31
 for grub-devel@gnu.org; Thu, 02 Jan 2020 16:19:29 -0500
Received: by mail-lj1-x230.google.com with SMTP id a13so42010542ljm.10
 for <grub-devel@gnu.org>; Thu, 02 Jan 2020 13:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=to:from:subject:message-id:date:user-agent:mime-version
 :content-transfer-encoding:content-language;
 bh=uHX6pcDrTFbjOP2dIiDvA8wsfkqZe/9dwFZrPL4eZb4=;
 b=GqXNQV65fGiECkTgRe0WFm37Du0MU5XaYeHE+ls0djV1CsS0xzkVTN/3dR8DThGHum
 o36PuLh5On/gDODjCouQjq5U9skPTD3fHUvvyn+PhSuxQo2ARU1GNcHeSQbFp4A52tPg
 9W4B+sEfIm9Wh86yZCxB21rX8Zc5vcl9Vqci7InBMWnPe+MprOQtp8B4qMkiMYeLMD98
 4rfqAC8IHHjFHeInABNh0W9fi7ODqWLBnQvoY993HEbIRBxyYeQWwTlFJJKHafIbneOg
 ehQGeAwxla1zhmLbmFdA+Qk095/OveFJNiOO9qTQ62dHWz7N2Qwp3lwY+q8AbzDgwE3P
 DQBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:to:from:subject:message-id:date:user-agent
 :mime-version:content-transfer-encoding:content-language;
 bh=uHX6pcDrTFbjOP2dIiDvA8wsfkqZe/9dwFZrPL4eZb4=;
 b=nM+t7ZhiDYel9qQXvAQAAyncx2jvKQfsDKNeSD+8hTcTScjJofD38UIE3wNmW121cG
 U420HmZxuc8dxo5LuqJSH+II1uLtDSTKO1yoZMHYNU975+JPmTGLbpotwL6YCeiE44A1
 RWYPvAftjJqRWSkbqahd8MhRz3zon+UXDAy3LRsCi8vE2r6AuHTDLBQNf2KQpEOePl9s
 ee+6D95386nlgnIFgiRizHropHOKTsiidi9qKu4kHNobw/Gn8QJ/MDHZWKmuDvq11ohL
 3NoPg9gMcXOQyN6c0GbJ35HfQsJveoa0ftg+rwutRFu0aW1Nh1bdJAzlhJ/NWpomgGoW
 DmcA==
X-Gm-Message-State: APjAAAWAYgGwP6KPtozqKV8I0nG8lAlxpdQUc4EEQVEg7AmQ+QVaMxvF
 8ITRDNw0TVeABKKX0G9rmwTUPVkP
X-Google-Smtp-Source: APXvYqwkwoG1vEDANCNFvaxyqMOm+98d8VeErigll1uFiWm9QPspJPHMovapZ7MOQzaP/2zQye13Vw==
X-Received: by 2002:a2e:9b05:: with SMTP id u5mr49495905lji.59.1577999966573; 
 Thu, 02 Jan 2020 13:19:26 -0800 (PST)
Received: from localhost.localdomain (c83-255-23-7.bredband.comhem.se.
 [83.255.23.7])
 by smtp.gmail.com with ESMTPSA id j19sm28073667lfb.90.2020.01.02.13.19.25
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 02 Jan 2020 13:19:25 -0800 (PST)
To: grub-devel@gnu.org
From: Teach weaver <techweaverhere@gmail.com>
Subject: Contributing to GRUB
Message-ID: <db4eed3c-98ad-ad9e-53e9-4a7d4ae5ca5d@gmail.com>
Date: Thu, 2 Jan 2020 22:19:26 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.3.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::230
X-Mailman-Approved-At: Thu, 02 Jan 2020 16:35:17 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 02 Jan 2020 21:19:31 -0000

Hello,

I am from Sweden and eager to contribute to GRUB.

I have 5 years of programming experience in Embedded software.

Would like to hear from you.


Best regards

Tech Weaver


