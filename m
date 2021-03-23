Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOmX0-0002zF-KN
	for mharc-grub-devel@gnu.org; Tue, 23 Mar 2021 15:17:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55188)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lOmWk-0002kL-7A
 for grub-devel@gnu.org; Tue, 23 Mar 2021 15:17:21 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:34651)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lOmWe-0005Oy-Bm
 for grub-devel@gnu.org; Tue, 23 Mar 2021 15:17:16 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lOmWC-002MbD-9B; Tue, 23 Mar 2021 20:16:44 +0100
Received: from p57bd9564.dip0.t-ipconnect.de ([87.189.149.100]
 helo=[192.168.178.139]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1lOmWC-000Y10-2U; Tue, 23 Mar 2021 20:16:44 +0100
Subject: Re: [SECURITY PATCH 108/117] util/mkimage: Refactor section setup to
 use a helper
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Peter Jones <pjones@redhat.com>, debian-ia64 <debian-ia64@lists.debian.org>,
 Sergei Trofimovich <slyfox@gentoo.org>, Jessica Clarke <jrtc27@debian.org>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
 <20210302180204.23887-108-daniel.kiper@oracle.com>
 <ebc578e5-a679-db58-9e83-8a2da28918f8@physik.fu-berlin.de>
Message-ID: <7bd6a124-e1fc-515e-6e92-01b8b8de3ecc@physik.fu-berlin.de>
Date: Tue, 23 Mar 2021 20:16:43 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.1
MIME-Version: 1.0
In-Reply-To: <ebc578e5-a679-db58-9e83-8a2da28918f8@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.149.100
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
X-List-Received-Date: Tue, 23 Mar 2021 19:17:24 -0000

Hello!

On 3/18/21 9:38 AM, John Paul Adrian Glaubitz wrote:
> On 3/2/21 7:01 PM, Daniel Kiper wrote:
>> From: Peter Jones <pjones@redhat.com>
>>
>> Add a init_pe_section() helper function to setup PE sections. This makes
>> the code simpler and easier to read.
>>
>> Signed-off-by: Peter Jones <pjones@redhat.com>
>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> This change broke GRUB on ia64 for me. It now fails to perform any basic commands:

Any chance someone could have a look at this? As explained in the follow-up mails,
the problem is that the pointer pointing to the modules location in the core image
deviate from the actual modules location as the former was updated but the former
not.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


