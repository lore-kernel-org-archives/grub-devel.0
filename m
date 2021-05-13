Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lh5ma-0008Dv-Sv
	for mharc-grub-devel@gnu.org; Thu, 13 May 2021 03:29:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52242)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lh5mY-0008Dj-Ra
 for grub-devel@gnu.org; Thu, 13 May 2021 03:29:18 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:40687)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lh5mW-0002GN-4p; Thu, 13 May 2021 03:29:18 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lh5m9-001xXq-Ra; Thu, 13 May 2021 09:28:53 +0200
Received: from p5b13a0fe.dip0.t-ipconnect.de ([91.19.160.254]
 helo=[192.168.178.139]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1lh5m9-0049pZ-L6; Thu, 13 May 2021 09:28:53 +0200
Subject: Re: [Buildroot] boot/grub2: grub-core-build-fixes-for-i386 (grub-2.04
 + binutils-2.35.2 + pseudo-op .code64)
To: The development of GNU GRUB <grub-devel@gnu.org>,
 "Mikhail B. WproxyM" <w.proxy.m@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@busybox.net, janneke@gnu.org
References: <CANTg=Qj3vMern005jEMmUs2dWvi0oJ9Y3aoS4ocsrD91KoXW5Q@mail.gmail.com>
 <20210426225630.113ee3d7@windsurf>
 <CANTg=Qig12wrSU2WUBPmXFkjSpmmTo1gfEn1x6rgDR8vTM-82g@mail.gmail.com>
 <20210428134409.24999483@windsurf>
 <CANTg=QhD4HgGRwiBf7YgSojeyV3ZgFQbiKVeih5zXYUbFC-ryw@mail.gmail.com>
 <CANTg=QgM+1Q7p+npOMEe=w9dyfUoN0-zVOvSke2eBGmcay743w@mail.gmail.com>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <169c2a39-402f-4121-fa99-772c2118f4e9@physik.fu-berlin.de>
Date: Thu, 13 May 2021 09:28:53 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.10.1
MIME-Version: 1.0
In-Reply-To: <CANTg=QgM+1Q7p+npOMEe=w9dyfUoN0-zVOvSke2eBGmcay743w@mail.gmail.com>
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
X-List-Received-Date: Thu, 13 May 2021 07:29:19 -0000

Hello Mikhail!

On 5/13/21 9:19 AM, Mikhail B. WproxyM wrote:
> As expected, they do not want to include fix patch, because "The GRUB 2.04
> release is a few years old."

Since GRUB 2.06 will hopefully be released within the next weeks, you should
be able to upgrade to the new upstream release, aren't you?

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

