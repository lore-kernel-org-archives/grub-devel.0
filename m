Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lfjUm-0004zM-0n
	for mharc-grub-devel@gnu.org; Sun, 09 May 2021 09:29:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54962)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lfjUj-0004zB-Sm
 for grub-devel@gnu.org; Sun, 09 May 2021 09:29:17 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:56923)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lfjUi-0007w0-BP
 for grub-devel@gnu.org; Sun, 09 May 2021 09:29:17 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lfjUN-001pNM-3y; Sun, 09 May 2021 15:28:55 +0200
Received: from dynamic-078-055-030-038.78.55.pool.telefonica.de ([78.55.30.38]
 helo=[192.168.1.10]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1lfjUM-001KvW-Jm; Sun, 09 May 2021 15:28:55 +0200
Subject: Re: [PATCH v3] util/mkimage: Fix wrong PE32+ section sizes for some
 arches
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Javier Martinez Canillas <javierm@redhat.com>
References: <20210427102508.1721280-1-javierm@redhat.com>
 <570ea405-341d-11ed-c5e4-ac260e48a1ef@physik.fu-berlin.de>
 <20210427153521.yey6z4rmyejiqzww@tomti.i.net-space.pl>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <a87bf658-c93e-9e64-0688-a4dc55972c72@physik.fu-berlin.de>
Date: Sun, 9 May 2021 15:28:53 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.10.0
MIME-Version: 1.0
In-Reply-To: <20210427153521.yey6z4rmyejiqzww@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 78.55.30.38
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-List-Received-Date: Sun, 09 May 2021 13:29:18 -0000

Hi Daniel!

On 4/27/21 5:35 PM, Daniel Kiper wrote:
>> Works on my ia64 machine.
>>
>> Tested-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> Javier, Adrian, thank you for working patiently on this fix.

Sure, no problem :-). Since this fix unbreaks grub on potentially many systems,
could you merge the patch with higher priority?

Thanks,
Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

