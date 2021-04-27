Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lbIZH-0004sw-6x
	for mharc-grub-devel@gnu.org; Tue, 27 Apr 2021 03:55:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34230)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lbIZF-0004pD-63
 for grub-devel@gnu.org; Tue, 27 Apr 2021 03:55:37 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:33923)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lbIZD-0006Nv-4S
 for grub-devel@gnu.org; Tue, 27 Apr 2021 03:55:36 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lbIYk-001o8f-IE; Tue, 27 Apr 2021 09:55:06 +0200
Received: from p5b13a1ac.dip0.t-ipconnect.de ([91.19.161.172]
 helo=[192.168.178.139]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1lbIYk-000GVY-7r; Tue, 27 Apr 2021 09:55:06 +0200
Subject: Re: [RFC PATCH v2] util/mkimage: Fix wrong PE32+ section sizes for
 some arches
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>,
 Javier Martinez Canillas <javierm@redhat.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>
References: <20210426072102.1531425-1-javierm@redhat.com>
 <20210426171831.dkct5xzu7jahlgde@tomti.i.net-space.pl>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <c05ad725-b21d-aae1-f597-850d3614a2d2@physik.fu-berlin.de>
Date: Tue, 27 Apr 2021 09:55:05 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.10.0
MIME-Version: 1.0
In-Reply-To: <20210426171831.dkct5xzu7jahlgde@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 91.19.161.172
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
X-List-Received-Date: Tue, 27 Apr 2021 07:55:37 -0000

Hi Javier!

On 4/26/21 7:18 PM, Daniel Kiper wrote:
> (...)
> I think this should be:
>   layout->kernel_size = ALIGN_UP (layout->kernel_size, GRUB_PE32_FILE_ALIGNMENT);
> 
> Here we care about alignment in the PE file not in the memory. So,
> I think we have to use GRUB_PE32_FILE_ALIGNMENT instead. Though
> the result is the same...

Let me know once you have a new version of the patch ready, I'll test it as quickly
as possible.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

