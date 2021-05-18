Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1litl1-000237-OG
	for mharc-grub-devel@gnu.org; Tue, 18 May 2021 03:03:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56458)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1litl0-00022w-1N
 for grub-devel@gnu.org; Tue, 18 May 2021 03:03:10 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:42303)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1litkx-0001Xx-NW; Tue, 18 May 2021 03:03:09 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1litkZ-001tle-MA; Tue, 18 May 2021 09:02:43 +0200
Received: from p5b13a0fe.dip0.t-ipconnect.de ([91.19.160.254]
 helo=[192.168.178.139]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1litkZ-000z7F-Fg; Tue, 18 May 2021 09:02:43 +0200
Subject: Re: boot/grub2: grub-core-build-fixes-for-i386 (grub-2.04 +
 binutils-2.35.2 + pseudo-op .code64)
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Jan Nieuwenhuizen <janneke@gnu.org>, Daniel Kiper <dkiper@net-space.pl>
Cc: "Mikhail B. WproxyM" <w.proxy.m@gmail.com>
References: <CANTg=Qj3vMern005jEMmUs2dWvi0oJ9Y3aoS4ocsrD91KoXW5Q@mail.gmail.com>
 <CANTg=QgWdsyQJqA43txuS_wsrYcJt0UVQsfS-d_1Q59oKkWL9w@mail.gmail.com>
 <CANTg=QhoFGK-0BGzyLAh_Ev+=HypGy_xWsepKEX+mSgSZsYonw@mail.gmail.com>
 <20210505163302.hkkti2ewr3iebht6@tomti.i.net-space.pl>
 <87eeeaor9u.fsf@gnu.org>
 <20210517164923.6vhjpgp4o5g3offq@tomti.i.net-space.pl>
 <878s4clji3.fsf@gnu.org>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <515aeba9-0d36-7ca1-e0c4-07d46c653c54@physik.fu-berlin.de>
Date: Tue, 18 May 2021 09:02:42 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.10.1
MIME-Version: 1.0
In-Reply-To: <878s4clji3.fsf@gnu.org>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 91.19.160.254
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
X-List-Received-Date: Tue, 18 May 2021 07:03:10 -0000

Hello Jan!

On 5/18/21 7:05 AM, Jan Nieuwenhuizen wrote:
>>> Sure, sent separately to bug-grub.
>>
>> I cannot find your updated patch.
> 
> It's here:
> 
>     https://lists.gnu.org/archive/html/bug-grub/2021-05/msg00009.html
> 
>> May I ask you to send it using "git-send-email" to grub-devel@gnu.org?
> 
> (waiting with this for a bit, please ping if needed :)

I think you should post the patch to this mailing list so it can be reviewed
here. Reviewing the patch when it's located in the archives of a different
mailing list is a bit awkward.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

