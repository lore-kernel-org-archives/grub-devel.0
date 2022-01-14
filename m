Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n8Uh3-0003RO-Nb
	for mharc-grub-devel@gnu.org; Fri, 14 Jan 2022 17:05:09 -0500
Received: from eggs.gnu.org ([209.51.188.92]:34208)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1n8Uh0-0003Nt-QB
 for grub-devel@gnu.org; Fri, 14 Jan 2022 17:05:07 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:37595)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1n8Ugy-0000Gx-6m
 for grub-devel@gnu.org; Fri, 14 Jan 2022 17:05:06 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1n8Ugw-002m0I-7Y; Fri, 14 Jan 2022 23:05:02 +0100
Received: from p57bd9aec.dip0.t-ipconnect.de ([87.189.154.236]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1n8Ugw-001cGj-12; Fri, 14 Jan 2022 23:05:02 +0100
Message-ID: <2b3d26be-2220-fd1c-ee42-2ab056f9bc8e@physik.fu-berlin.de>
Date: Fri, 14 Jan 2022 23:05:01 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Subject: Re: Powerpc grub_func_test never exits
Content-Language: en-US
To: development@efficientek.com
Cc: grub-devel@gnu.org, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <dkiper@net-space.pl>
References: <20220107183404.6f44d9ba@crass-HP-ZBook-15-G2>
 <4b8b0ee1-d953-ce0a-b60a-848f375b5298@physik.fu-berlin.de>
 <40540d53-56ea-b57a-f7c3-fdcffbebb5a1@physik.fu-berlin.de>
 <20220114155951.16569697@crass-HP-ZBook-15-G2>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
In-Reply-To: <20220114155951.16569697@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.154.236
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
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
X-List-Received-Date: Fri, 14 Jan 2022 22:05:07 -0000

Hi Glenn!

On 1/14/22 22:59, Glenn Washburn wrote:
> On Fri, 14 Jan 2022 09:48:56 +0100
>
> Hi Adrian, thanks for testing this for me.

You're welcome!
 
>> On 1/14/22 09:45, John Paul Adrian Glaubitz wrote:
>>> I have burnt the ISO to a CD-R now and booted my iBook G4 with it.
>>>
>>> It boots but gets stuck at "Welcome to GRUB!". I can hear CD-ROM access noises
>>> from time to time but no changes on the screen so far. I'll let it running
>>> for some time.
>>
>> OK, so the machine just shut itself off. There was no other output besides the
>> message "Welcome to GRUB!", but I assume that is as expected and the tests run
>> silently, then shut the machine off.
>>
>> So, it seems to work on real hardware.
> 
> I forgot the output gets sent to the serial port, so that's why you
> don't see anything. That's good that it works (ie shuts itself down).
> That leads me to believe there's a bug in PowerPC Open Firmware.

Ah, serial output indeed explains why I didn't see anything. The problem is that
this is an iBook G4 which doesn't have a serial output I could use, so output
to the framebuffer would be better.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


