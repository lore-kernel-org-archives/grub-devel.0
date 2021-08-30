Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mKd2S-0003hY-Hf
	for mharc-grub-devel@gnu.org; Mon, 30 Aug 2021 04:53:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40724)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1mKd2Q-0003hQ-Im
 for grub-devel@gnu.org; Mon, 30 Aug 2021 04:53:06 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:39383 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1mKd2O-0004XD-BW
 for grub-devel@gnu.org; Mon, 30 Aug 2021 04:53:06 -0400
Received: from [192.168.0.4] (unknown [95.90.237.148])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 2E82E61E64761;
 Mon, 30 Aug 2021 10:52:50 +0200 (CEST)
Subject: Re: Resurrecting the UEFI Watchdog
To: Erwan Velu <erwanaliasr1@gmail.com>
References: <CAL2Jzuz5UBn5CN3F+wBQ6p1LnooY_VUYC-xgULe+4KkNpmt12w@mail.gmail.com>
Cc: grub-devel@gnu.org
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <73329a50-905a-ee27-834f-8a43bfb71c67@molgen.mpg.de>
Date: Mon, 30 Aug 2021 10:52:49 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.13.0
MIME-Version: 1.0
In-Reply-To: <CAL2Jzuz5UBn5CN3F+wBQ6p1LnooY_VUYC-xgULe+4KkNpmt12w@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -47
X-Spam_score: -4.8
X-Spam_bar: ----
X-Spam_report: (-4.8 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.58,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 30 Aug 2021 08:53:06 -0000

Dear Erwan,


Am 27.08.21 um 17:23 schrieb Erwan Velu:

> I'd like to share again a patch that got posted a long while ago here and
> never seen to get attention on it:
> https://lists.gnu.org/archive/html/grub-devel/2015-09/msg00065.html
> 
> I found this patch useful as it allows my servers to reboot automatically
> if grub is unable to boots within a defined time. Yes, some of my servers
> don't have the hardware bios watchdog.
> 
> I can share here the patch is working fine on the infra I'm working on,
> using it for 8 months in production. 50K servers are using it with success.
> 
> I get the patch downstream but think it would have its place upstream too.
> 
> If anyone wants to get a look at it, I'd be happy to help.

Please repost it to the mailing list with the maintainers in Cc.


Kind regards,

Paul

