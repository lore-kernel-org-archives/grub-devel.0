Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l0qHT-00017R-U8
	for mharc-grub-devel@gnu.org; Sat, 16 Jan 2021 13:26:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:49190)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1l0qHS-00017K-Kn
 for grub-devel@gnu.org; Sat, 16 Jan 2021 13:26:34 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:51309)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1l0qHQ-0003HC-BR
 for grub-devel@gnu.org; Sat, 16 Jan 2021 13:26:34 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94)
 for grub-devel@gnu.org with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1l0qHL-00211Q-Jf; Sat, 16 Jan 2021 19:26:27 +0100
Received: from pd9f74830.dip0.t-ipconnect.de ([217.247.72.48]
 helo=[192.168.178.23]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 for grub-devel@gnu.org with esmtpsa (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1l0qHK-0049RZ-Vx; Sat, 16 Jan 2021 19:26:27 +0100
Subject: Re: Collecting GRUB 2.06 test results
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <8e104d39-daca-9e8f-a47a-124ed7e47085@physik.fu-berlin.de>
Message-ID: <50631906-0e1a-7651-59db-f1c3c5b00cb2@physik.fu-berlin.de>
Date: Sat, 16 Jan 2021 19:26:26 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.6.0
MIME-Version: 1.0
In-Reply-To: <8e104d39-daca-9e8f-a47a-124ed7e47085@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 217.247.72.48
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.039,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Sat, 16 Jan 2021 18:26:34 -0000

Hello!

On 1/4/21 4:24 PM, John Paul Adrian Glaubitz wrote:
> I have started to collect test results for GRUB 2.06 here:
> 
>> https://people.debian.org/~glaubitz/grub2.06-test-results/

Just as a heads-up: I have collected test results for all architectures
supported by GRUB. I have also verified GRUB works correctly on sparc64,
I might perform full tests on other architectures later.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


