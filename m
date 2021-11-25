Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mq9Zm-0006Lu-NX
	for mharc-grub-devel@gnu.org; Thu, 25 Nov 2021 02:53:51 -0500
Received: from eggs.gnu.org ([209.51.188.92]:33130)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1mq9Zb-0006HQ-2n
 for grub-devel@gnu.org; Thu, 25 Nov 2021 02:53:46 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:58975)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1mq9ZY-0006KY-Pp
 for grub-devel@gnu.org; Thu, 25 Nov 2021 02:53:38 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1mq9ZE-002bo7-0W; Thu, 25 Nov 2021 08:53:16 +0100
Received: from p57bd98e1.dip0.t-ipconnect.de ([87.189.152.225]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1mq9ZD-000NiL-QP; Thu, 25 Nov 2021 08:53:15 +0100
Message-ID: <c0167059-0b1e-b1a1-d698-998e433bb1b9@physik.fu-berlin.de>
Date: Thu, 25 Nov 2021 08:53:14 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.3.0
Subject: Re: [PATCH 0/2] powerpc-ieee1275: support larger core.elf images
Content-Language: en-US
To: Daniel Axtens <dja@axtens.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
References: <20211116034205.463101-1-dja@axtens.net>
 <645a4ced-d98f-06a8-32f5-5b309dd706b9@physik.fu-berlin.de>
 <87tug2cr4j.fsf@dja-thinkpad.axtens.net>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
In-Reply-To: <87tug2cr4j.fsf@dja-thinkpad.axtens.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.152.225
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -82
X-Spam_score: -8.3
X-Spam_bar: --------
X-Spam_report: (-8.3 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-4.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 25 Nov 2021 07:53:46 -0000

Hi Daniel!

On 11/24/21 01:51, Daniel Axtens wrote:
> Could you humour me and:
>  - check that your kernel.img in /usr is indeed up to date
>  - try grub-install ... -d ./grub-core?
> 
> Many thanks!

Apologies for the late reply. I will give it a try later today and report back.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


