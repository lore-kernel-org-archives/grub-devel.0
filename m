Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1muice-0001hY-BH
	for mharc-grub-devel@gnu.org; Tue, 07 Dec 2021 17:07:40 -0500
Received: from eggs.gnu.org ([209.51.188.92]:60214)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <schierlm@gmx.de>) id 1muicd-0001hC-AO
 for grub-devel@gnu.org; Tue, 07 Dec 2021 17:07:39 -0500
Received: from mout.gmx.net ([212.227.15.18]:35887)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <schierlm@gmx.de>) id 1muicb-0001R5-FA
 for grub-devel@gnu.org; Tue, 07 Dec 2021 17:07:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1638914854;
 bh=kMGLcUN/KgwPN3B0vwDB4eZZQzhUviEQu0S14zOwez4=;
 h=X-UI-Sender-Class:Date:Subject:To:Cc:References:From:In-Reply-To;
 b=fkZN6zMoTkkS7bYekbtHMcnha4f/koxUEgsihbxPjjYB5AbsLfSRycquyPht479WA
 TVsjJNAmfomVwPZ+HQjqX7s+LW1ARI8G5V894Iq1ahhhSO/6BcqZFmQoV87qs/SIAh
 8fcxEVoMVCYvji/AouxjZsy10W5Kwr4mz/Wai9p4=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.178.23] ([79.195.95.75]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MRmfo-1n0iuV3d3i-00TARO; Tue, 07
 Dec 2021 23:07:33 +0100
Message-ID: <f7d1da23-b141-c9ae-a92d-ea5e44cc9518@gmx.de>
Date: Tue, 7 Dec 2021 23:07:32 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:91.0) Gecko/20100101
 Thunderbird/91.3.2
Subject: Re: [PATCH v2] misc: Allow selective disabling of debug facility names
Content-Language: de-DE
To: development@efficientek.com
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
References: <20211206170312.811318-1-development@efficientek.com>
 <9af6034e-e8f4-5fbf-babf-fa4cd9988695@gmx.de>
 <20211207031742.17bd0474@crass-HP-ZBook-15-G2>
 <22537d2d-ce09-2d01-400a-1f86f1debfac@gmx.de>
 <20211207155940.4a9627ea@crass-HP-ZBook-15-G2>
From: Michael Schierl <schierlm@gmx.de>
In-Reply-To: <20211207155940.4a9627ea@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:JeL4U7eU8YVWQYvYpKk40YhUGxS3GQmITN3EBjk77RUM2lCjWPH
 vyeyqxAXyRD4vXTX9VaIOs/rFf2mfQoFqy7XHNS0bWUMlbtL/xPTNE+ODY8RqfDIx0u6MKw
 ejZ5i8fYgLTtYvbPaK5xdXqIvDG5BHeUr8cbWWkUxfkTJDutPEBJxf1s0M6Thb08hnmceuQ
 Twu9g9RqoF+o12+UzCl8w==
X-UI-Out-Filterresults: notjunk:1;V03:K0:XKq3446f45U=:Y8RmVASEt8q96JKrbSGFD+
 N8NL7dphHghWqH6Tdyavd+1xsSJJmKdOrmtfeqNOBFcklOBF4fN8ZSZYWSpZVmsMFyU+dplop
 fcnaKNe+D2vuJHXiGLHzZ6O5wAV2otMU6Z0CPJd2IbJ2pF2JTGzwMXfNpa5XmqVa5+2bYANRC
 rbMNPr64RJizLCdVarpZqFYy1z+i2uqer8LOm9K3A7BnI5ap+9zHeb++27UjAEeIy2hNnDe9Q
 qAJIXBjQfEN1LLTE8c7hQer4Ez4i+cwhaNTDg3wESDlig+lYmOiT7CTiVN5HBBpm15jUgqRcZ
 pPTbpO/nio+LWT/SKWteUKeYEG+9X+qOKV9ZNho0MQy1OcYUaJ2E5yPns77444vkXZypACSBq
 L9wLrOgeLJ7XNN5E42u9A3ueRsRYbVzzZhi8QbnC/fj2bmrj/zgUET8RU+z66dpxy+2mbOp3u
 eY3KkRCaXHNVDfYHzlZMmSZqdi6EBq71GqIfuhyCsgoiz9Mequ8C188MCYc4LOyAS3w51DxCq
 D+Fyvl08KUggN7oTA91lMGZApEqDKduWxopm/lUlt9Dkw+gXBLe7B+KFKfdVfhVHH4ZjEwkYv
 LCH3/Wa2AOAcbQRApr4eBuMhUsRfoqKns9rSP5H8D42yuz4lOriObDoQNPZ5yv+aFxYs6bcJW
 ECER0+KfWFja+ZY6CDKdazVN6PdPRyVv2+O8kZxgfQRwork64e1/N2+0FHQZwre5KDyLbiMEf
 Cd1J+yAzIzCGDT+6Z7gQwXdQObjjpfPUMZ1uzaJNjEENTts/qXvDxmP/i22EQNFz4g9kt2Wow
 faaHfnZg9mXKHKRZLyzv+SgEKfAKfPYDiv4loNlur987Erc6VQQhu614xocvsG/EXeP9V2ygW
 HQlOXRy9jy1uGDAi5VzOszOtyRInIoFPx/ZKphOtJJHPDqVncCiQp+R2UZzRbUWN3VnS6qtG0
 zeQ4nzDH38HSFbQIFmTS0YWtClcR7khHakhznPoMwES5hoQA0/WsXDtqEuFrL+yo+C4J/GA97
 GSGvnwo0ozEP1nu1QUBPC+nQwL7yKGi1Yal0y3J0bl9OUX+stE8ARHUp87QYjKIsavCEJGcEr
 ZhjpLsx6PTJDRA=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=schierlm@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -49
X-Spam_score: -5.0
X-Spam_bar: -----
X-Spam_report: (-5.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-2.44,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 07 Dec 2021 22:07:39 -0000


Hello Glenn,


Am 07.12.2021 um 22:59 schrieb Glenn Washburn:
> Yes, but I didn't want to assume that "all" is the first item in the
> list.

More important, "all" does not have to be present at all.

DEBUG=3Dfat,btrfs,-fat

should be perfectly legal (and it is).

> I decided that it doesn't make as much sense to have the position of
> "all" matter, and effectively be a macro for all conditionals, because
> at that point why append ",all,...", just set debug to "all,..."
> erasing the previous contents.

That is a fair point. Same applies to "-all" (just erase everything in
the string before it).

Instead of

DEBUG=3Dbtrfs,all,fat,-all,ext2

probably the user just wanted to enter

DEBUG=3Dext2

> I'm open to suggestions on what the preferred way to handle this might
> be. We could say that "all" must appear at the beginning, but that
> seems unnecessary and overly restrictive. What's less clear to me is
> what situation I might want to put have "all" not at the beginning of
> the string. I'm thinking there might be one, which is why I'm leaving
> that as an option, but maybe I'm wrong.

I cannot think of any sensible one that would not confuse the user, like
your example with

DEBUG=3D-btrfs,all,-fat

But I don't think we have to put too much effort in it, especially since
the code should also work in case "all" is not present at all.


Regards,


Michael

