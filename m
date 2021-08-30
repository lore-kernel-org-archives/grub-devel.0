Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mKe8A-0001lF-7J
	for mharc-grub-devel@gnu.org; Mon, 30 Aug 2021 06:03:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54046)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1mKe84-0001jg-Vj
 for grub-devel@gnu.org; Mon, 30 Aug 2021 06:03:00 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:53927 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1mKe81-0005Hv-9R
 for grub-devel@gnu.org; Mon, 30 Aug 2021 06:03:00 -0400
Received: from [192.168.0.4] (ip5f5aed94.dynamic.kabel-deutschland.de
 [95.90.237.148])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id CD82F61E64761;
 Mon, 30 Aug 2021 12:02:52 +0200 (CEST)
Subject: Re: Resurrecting the UEFI Watchdog
To: Erwan Velu <erwanaliasr1@gmail.com>
Cc: dkiper@net-space.pl, daniel.kiper@oracle.com,
 alexander.burmashev@oracle.com, phcoder@gmail.com, grub-devel@gnu.org
References: <CAL2Jzuz5UBn5CN3F+wBQ6p1LnooY_VUYC-xgULe+4KkNpmt12w@mail.gmail.com>
 <CAL2Jzuxp30E3ireXhVsYqehnx_5mR4J-tqYSwiX11RmebE10tg@mail.gmail.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <6276585f-4731-73ed-8487-ad7dd327e16a@molgen.mpg.de>
Date: Mon, 30 Aug 2021 12:02:52 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.13.0
MIME-Version: 1.0
In-Reply-To: <CAL2Jzuxp30E3ireXhVsYqehnx_5mR4J-tqYSwiX11RmebE10tg@mail.gmail.com>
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
X-List-Received-Date: Mon, 30 Aug 2021 10:03:01 -0000

Dear Erwan,


Am 30.08.21 um 11:14 schrieb Erwan Velu:
> As per Paul Menzel email, I'm adding the 4 maintainers in CC of this
> original email.

I am sorry for the misunderstanding. *it* referred to the patch.

> I can offer to refresh & resent this patch to the mailing list if this
> helps its adoption.

Yes, that is what I meant and would be preferred.


Kind regards,

Paul

