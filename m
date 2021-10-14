Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mapYC-0003Ip-Be
	for mharc-grub-devel@gnu.org; Wed, 13 Oct 2021 21:28:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55930)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kees@outflux.net>) id 1mapRD-0002FH-DJ
 for grub-devel@gnu.org; Wed, 13 Oct 2021 21:21:39 -0400
Received: from mta.outflux.net ([2001:19d0:2:6:c0de:0:736d:7471]:50083
 helo=smtp.outflux.net)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kees@outflux.net>) id 1mapRB-0002eX-3N
 for grub-devel@gnu.org; Wed, 13 Oct 2021 21:21:38 -0400
Received: from auth (localhost [127.0.0.1]) (authenticated bits=0)
 by vinyl.outflux.net (8.15.2/8.15.2/Debian-10) with ESMTPSA id 19E1LQv2010186
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
 Wed, 13 Oct 2021 18:21:26 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=outflux.net;
 s=2016010; t=1634174487;
 bh=INQCmEb/vaEJGJjcKAeYVjGP1AzsT2jSPJkrg3+KUcI=;
 h=Date:From:To:CC:Subject:In-Reply-To:References:From;
 b=hMgPjl+xAip1R3i4XxHaILmjFaFnLvdLr1NJy5YX4jluiB7KPE+BB9Tvm4y5DMOKA
 yuNSpBhprrS5Cfz+e1equS6a8hzoBjqokhcnUCspgeapsK64lVSDD7+w+mdc0sahsP
 P8E/vRBqRHaZvFTCy0nMgZOBXdiFUqmWDdGlv+Oc=
Date: Wed, 13 Oct 2021 18:21:26 -0700
From: Kees Cook <kees@outflux.net>
To: Daniel Kiper <dkiper@net-space.pl>, Kees Cook <kees@ubuntu.com>
CC: Petr Vorel <pvorel@suse.cz>, grub-devel@gnu.org
Subject: Re: [PATCH v2] osdep/linux: Fix md array device enumeration
User-Agent: K-9 Mail for Android
In-Reply-To: <20211011150218.szbttrqnevxeulzu@tomti.i.net-space.pl>
References: <20211007233316.2320903-1-kees@ubuntu.com>
 <20211011150218.szbttrqnevxeulzu@tomti.i.net-space.pl>
Message-ID: <EE9CF214-2356-4B7A-87C4-5CC86887FDD9@outflux.net>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-MIMEDefang-Filter: outflux$Revision: 1.316 $
X-HELO: [127.0.0.1]
X-Scanned-By: MIMEDefang 2.83
Received-SPF: pass client-ip=2001:19d0:2:6:c0de:0:736d:7471;
 envelope-from=kees@outflux.net; helo=smtp.outflux.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 13 Oct 2021 21:28:50 -0400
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
X-List-Received-Date: Thu, 14 Oct 2021 01:21:39 -0000



On October 11, 2021 8:02:18 AM PDT, Daniel Kiper <dkiper@net-space=2Epl> w=
rote:
>On Thu, Oct 07, 2021 at 04:33:16PM -0700, Kees Cook wrote:
>> GET_ARRAY_INFO's info=2Enr_disks does not map to GET_DISK_INFO's
>> disk=2Enumber, which is an internal kernel index=2E If an array has had=
 drives
>> added, removed, etc, there may be gaps in GET_DISK_INFO's results=2E Bu=
t
>> since the consumer of devicelist cannot tolerate gaps (it expects to wa=
lk
>> a NULL-terminated list of device name strings), the devicelist index (j=
)
>> must be tracked separately from the disk=2Enumber index (i)=2E
>>
>> As part of this, since grub wants to only examine active (i=2Ee=2E pres=
ent
>> and non-failed) disks, the count of remaining disks (remaining) must be
>> tracked separately from the devicelist index (j)=2E
>>
>> Fixes: 49de079bbe1c ("=2E=2E=2E (grub_util_raid_getmembers): Handle "re=
moved" disks")
>> Fixes: 2b00217369ac ("=2E=2E=2E Added support for RAID and LVM")
>> Fixes: https://bugs=2Elaunchpad=2Enet/ubuntu/+source/grub2/+bug/1912043
>> Fixes: https://savannah=2Egnu=2Eorg/bugs/index=2Ephp?59887
>>
>> Signed-off-by: Kees Cook <kees@ubuntu=2Ecom>
>> Reviewed-by: Petr Vorel <pvorel@suse=2Ecz>
>
>You forgot to add a word about empty line change=2E I will do it for you=
=2E

Ah! Sorry, I had misunderstood what you'd asked for there=2E

>So, Reviewed-by: Daniel Kiper <daniel=2Ekiper@oracle=2Ecom>=2E=2E=2E

Thanks!

>Thanks for fixing this=2E

You're welcome=2E :) Who can commit this? (I don't have access=2E)

-Kees

--=20
Kees Cook

