Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1klr8T-0007pD-Nj
	for mharc-grub-devel@gnu.org; Sun, 06 Dec 2020 05:19:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50484)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1klr8S-0007oT-AG
 for grub-devel@gnu.org; Sun, 06 Dec 2020 05:19:20 -0500
Received: from mx3.molgen.mpg.de ([141.14.17.11]:44511 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1klr8Q-0002Oj-DN
 for grub-devel@gnu.org; Sun, 06 Dec 2020 05:19:20 -0500
Received: from [192.168.0.3] (ip5f5af1fc.dynamic.kabel-deutschland.de
 [95.90.241.252])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id E88F320646219
 for <grub-devel@gnu.org>; Sun,  6 Dec 2020 11:19:04 +0100 (CET)
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Interrupt boot and display menu with `GRUB_TIMEOUT=0`?
Message-ID: <f34203be-75a9-0083-a910-cdf3c3b3aee8@molgen.mpg.de>
Date: Sun, 6 Dec 2020 11:19:04 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.5.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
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
X-List-Received-Date: Sun, 06 Dec 2020 10:19:20 -0000

Dear GRUB folks,


Setting the GRUB timeout to 0

     `GRUB_TIMEOUT=0`

is it possible to interrupt the boot somehow for example by holding a 
key done? There are some posts on the WWW claiming it was once possible 
using the shift key [1], but it didn’t work in my tests with Debian 
bullseye/testing.


Kind regards,

Paul


[1]: https://centosfaq.org/centos/display-boot-menu-with-grub_timeout0/

