Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1msVEC-0000Tv-Eh
	for mharc-grub-devel@gnu.org; Wed, 01 Dec 2021 14:25:16 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37294)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shaun.reitan@ndchost.com>)
 id 1msVEB-0000Q9-28
 for grub-devel@gnu.org; Wed, 01 Dec 2021 14:25:15 -0500
Received: from jade.ndchost.com ([204.10.36.36]:40954)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shaun.reitan@ndchost.com>)
 id 1msVE8-0007Sj-VB
 for grub-devel@gnu.org; Wed, 01 Dec 2021 14:25:14 -0500
Received: from staff.ndchost.com ([204.10.36.76]:64433 helo=[10.1.0.100])
 by jade.ndchost.com with esmtpsa (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.94.2)
 (envelope-from <shaun.reitan@ndchost.com>)
 id 1msVDU-0008AG-8M; Wed, 01 Dec 2021 11:24:30 -0800
From: "Shaun Reitan" <shaun.reitan@ndchost.com>
To: "Daniel Kiper" <dkiper@net-space.pl>
Subject: Re[2]: grub2 + xen + lz4 kernels
Cc: "Juergen Gross" <jgross@suse.com>, grub-devel@gnu.org
Date: Wed, 01 Dec 2021 19:24:29 +0000
Message-Id: <em90850003-6371-49be-8be1-49863602fbbd@desktop-19ukaum>
In-Reply-To: <20211130173320.jkbw4dmkzxv4r7jv@tomti.i.net-space.pl>
References: <em3db5f780-c842-4b06-9999-dadf523ef054@desktop-19ukaum>
 <7cc0acc4-34e3-7666-5e39-9470b0f34b4a@suse.com>
 <20211130173320.jkbw4dmkzxv4r7jv@tomti.i.net-space.pl>
Reply-To: "Shaun Reitan" <shaun.reitan@ndchost.com>
User-Agent: eM_Client/8.2.1659.0
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - jade.ndchost.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - ndchost.com
X-Get-Message-Sender-Via: jade.ndchost.com: authenticated_id:
 shaun.reitan@ndchost.com
X-Authenticated-Sender: jade.ndchost.com: shaun.reitan@ndchost.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
Received-SPF: pass client-ip=204.10.36.36;
 envelope-from=shaun.reitan@ndchost.com; helo=jade.ndchost.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 01 Dec 2021 19:25:15 -0000

Hi Daniel thanks for your reply!  You mentioned finding a new LZ4=20
library but grub2 already looks to support lz4 compressed kernels. The=20
issue is that they don't look to be supported under the Xen platform=20
with a target of x86_64.

I'm going to poke around on this today and see what I can figure out.  I=20
was able to get this working by converting the domU to pvh but that has=20
introduced a few new issues that will require changes to our back-end.

--
Shaun Reitan
NDCHost.com

------ Original Message ------
From: "Daniel Kiper" <dkiper@net-space.pl>
To: "Shaun Reitan" <shaun.reitan@ndchost.com>
Cc: "Juergen Gross" <jgross@suse.com>; grub-devel@gnu.org
Sent: 11/30/2021 9:33:20 AM
Subject: Re: grub2 + xen + lz4 kernels

>On Tue, Nov 30, 2021 at 07:21:42AM +0100, Juergen Gross via Grub-devel wro=
te:
>>  On 30.11.21 00:25, Shaun Reitan wrote:
>>  > I currently use XEN to boot PV (paravirt) virtual server instances fo=
r
>>  > our customers. Grub2 introduced support for booting a xen kernel
>>  > directly from a guests disk image which has worked great for years. W=
e
>>  > use the following command to build our image
>>  >
>>  > grub-mkstandalone -O x86_64-xen -o grub2-x86_64.gz boot/grub/grub.cfg
>>  >
>>  > What we have been seeing more and more is newer distros like Ubuntu
>>  > 20.04 using lz4 compressed kernel images which will not boot and
>>  > displays the error "not xen image."
>>  >
>>  > If i use the https://raw.githubusercontent.com/torvalds/linux/master/=
scripts/extract-vmlinux <https://raw.githubusercontent.com/torvalds/linux/m=
aster/scripts/extract-vmlinux> utility
>>  > to decompress the kernel image I am able to boot it without any issue=
s
>>  > using our current grub2 xen loader.
>>  >
>>  > My question is how can I get lz4 support added into grub2 for xen? We
>>  > are willing to pay for a dev to add this support if needed as I have
>>  > limited time to really dig into this.
>>  >
>>  > There are a few workarounds out their, most involve a hook that
>>  > decompresses the kernel after an update but I'm not wanting to add
>>  > complexity to the kernel update process. It leaves too much room for
>>  > error and the possibility of a clients server failing to boot after w=
hat
>>  > should of been a simple kernel upgrade.
>>  >
>>  > Any help, even if just pointing me in the right direction would be
>>  > appreciated!
>>
>>  Hmm, Grub2 already supports some compression methods, so adding LZ4
>>  shouldn't be that hard. Especially as there already is some LZ4
>>  support hidden in the ZFS handling.
>>
>>  I guess this LZ4 support wants to be put into a grub module of its
>>  own and then be added to the filter list.
>>
>>  You should have a look at:
>>
>>  - GRUB_FILE_FILTER_GZIO for an example how a compression filter is
>>    added via grub_file_filter_register()
>>
>>  - the file grub-core/fs/zfs/zfs_lz4.c for current LZ4 support in
>>    Grub2
>>
>>  This should basically do the job.
>>
>>  I've added Daniel to Cc: as he might have some more thoughts.
>
>Yeah, in general I agree. However, I would look for an LZ4 library which
>could be merged with the GRUB code, licensing compatibility is important
>here, and is under active development/maintenance. If there is no such
>we can reuse ZFS LZ4 code.
>
>Daniel


