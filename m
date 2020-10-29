Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kY1vZ-0005Er-Sf
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2020 03:00:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57282)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1kY1vW-0005Cf-Kl
 for grub-devel@gnu.org; Thu, 29 Oct 2020 03:00:51 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:36911 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1kY1vT-0000bI-CN
 for grub-devel@gnu.org; Thu, 29 Oct 2020 03:00:50 -0400
Received: from [192.168.0.2] (ip5f5af455.dynamic.kabel-deutschland.de
 [95.90.244.85])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 9852B20647133;
 Thu, 29 Oct 2020 08:00:33 +0100 (CET)
To: coreboot@coreboot.org, The development of GNU GRUB <grub-devel@gnu.org>,
 seabios@seabios.org
Cc: Guo Dong <guo.dong@intel.com>,
 Ravi Rangarajan <ravi.p.rangarajan@intel.com>,
 Zoltan Baldaszti <bztemail@gmail.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Universal Payload Project
Message-ID: <b4427afb-49b0-c63c-4d35-5a6e3fa4dbdb@molgen.mpg.de>
Date: Thu, 29 Oct 2020 08:00:33 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.4.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/29 03:00:34
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Thu, 29 Oct 2020 07:00:51 -0000

Dear coreboot, GRUB, and SeaBIOS folks,


In #coreboot@irc.freenode.net somebody mentioned the Universal Payload
Project [1].

> The goal of this project is to define an interface between a first
> stage platform initialization bootloader and a second stage payload.

As there also is a specification [2], I just wanted to make you aware of 
it, in case you have comments. Please keep in mind, that I do not know 
more details, so please do not jump to conclusions.


Kind regards,

Paul


[1]: https://github.com/universalpayload/Introduction
[2]: https://universalpayload.github.io/documentation/spec/spec.html

