Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npFYn-0003PJ-Hb
	for mharc-grub-devel@gnu.org; Thu, 12 May 2022 16:37:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51936)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1npFYh-0003O8-3D
 for grub-devel@gnu.org; Thu, 12 May 2022 16:37:16 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:44109 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1npFYd-0003Pv-4e
 for grub-devel@gnu.org; Thu, 12 May 2022 16:37:14 -0400
Received: from [192.168.0.2] (ip5f5aeb07.dynamic.kabel-deutschland.de
 [95.90.235.7])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 3366261EA1923;
 Thu, 12 May 2022 22:37:06 +0200 (CEST)
Message-ID: <6ec2f808-9b59-01db-d2d4-4e1c373148d1@molgen.mpg.de>
Date: Thu, 12 May 2022 22:37:05 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.8.1
Subject: Re: [PATCH 1/2] efi: Add efitextmode command for getting/setting the
 text mode resolution
Content-Language: en-US
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Daniel Kiper <dkiper@net-space.pl>
References: <cover.1652324591.git.development@efficientek.com>
 <5a8f63684863512d4604cf70fd8e846eae2b1e9b.1652324591.git.development@efficientek.com>
 <8c89240a-29d5-10f4-6b9c-0707c17dc0d4@molgen.mpg.de>
 <20220512132904.455ad02f@crass-HP-ZBook-15-G2>
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20220512132904.455ad02f@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 12 May 2022 20:37:16 -0000

Dear Glenn,


Am 12.05.22 um 20:29 schrieb Glenn Washburn:

> On Thu, 12 May 2022 08:10:56 +0200 Paul Menzel wrote:

>> Am 12.05.22 um 05:07 schrieb Glenn Washburn:
>>> This command is meant to behave similarly to the 'mode' command of the EFI
>>> Shell application. One difference is that to set the mode the mode number
>>> is given, not the rows and columns of the desired mode. Also supported are
>>> the arguments "min" and "max", which set the mode to the minimum and
>>> maximum mode respectively as calculated by the columns * rows of that mode.
>>
>> Did you test this also with QEMU and OVMF?
> 
> Yes, although with QEMU with -nographic and the output going through
> serial, though not using GRUB's serial terminal. So its still using the
> efi console. Is there a reason you're asking? Something not working as
> expected?

No, I haven’t tested the patch. I just wanted to know, how the patch was 
tested besides the HP device.

[…]


Kind regards,

Paul

