Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mn27p-0006KY-1b
	for mharc-grub-devel@gnu.org; Tue, 16 Nov 2021 12:20:05 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39178)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1mn27n-0006KQ-A0
 for grub-devel@gnu.org; Tue, 16 Nov 2021 12:20:03 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:56183)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1mn27l-0003iD-6P
 for grub-devel@gnu.org; Tue, 16 Nov 2021 12:20:02 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1mn27f-004BuE-C1; Tue, 16 Nov 2021 18:19:55 +0100
Received: from x4dbf85c1.dyn.telefonica.de ([77.191.133.193]
 helo=[192.168.1.7]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1mn27f-0007Pa-5V; Tue, 16 Nov 2021 18:19:55 +0100
Message-ID: <c4ea61c1-9791-1b75-5149-6436d3311cac@physik.fu-berlin.de>
Date: Tue, 16 Nov 2021 18:19:54 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.3.0
Subject: Re: [PATCH 1/2] powerpc-ieee1275: load grub at 8MB, not 2MB
Content-Language: en-US
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Robbie Harwood <rharwood@redhat.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20211116034205.463101-1-dja@axtens.net>
 <20211116034205.463101-2-dja@axtens.net>
 <CAEaD8JPpwPZXU=S+b43_FVpFcWv5Rk-4bg0OZXe8Jc5EgY1nDg@mail.gmail.com>
 <jlg4k8chx9u.fsf@redhat.com>
 <9bb4780b-4d69-8db5-4b8d-70cfe886c9ca@physik.fu-berlin.de>
In-Reply-To: <9bb4780b-4d69-8db5-4b8d-70cfe886c9ca@physik.fu-berlin.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 77.191.133.193
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -55
X-Spam_score: -5.6
X-Spam_bar: -----
X-Spam_report: (-5.6 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-1.446,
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
X-List-Received-Date: Tue, 16 Nov 2021 17:20:03 -0000

On 11/16/21 17:48, John Paul Adrian Glaubitz wrote:
>> But generally, I don't think this is a reasonable requirement.
> 
> I do.

And, FWIW, we have quite an active user base for Debian on PowerMacs and
I would eventually get all these user reports if something breaks.

I work a commercial Linux vendor myself, but I find it a bit frustrating
when some people think Linux development should care about commercial use
cases only.

The charm of Linux and free software is that it works well on old hardware
and hacking on these old machines is still very valuable for educational
purposes and as a hobby.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


