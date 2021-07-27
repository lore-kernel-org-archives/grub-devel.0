Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m8Mr3-00018n-1J
	for mharc-grub-devel@gnu.org; Tue, 27 Jul 2021 09:10:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48690)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1m8Mqu-00017k-UZ
 for grub-devel@gnu.org; Tue, 27 Jul 2021 09:10:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38207)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1m8Mqs-0001o5-GV
 for grub-devel@gnu.org; Tue, 27 Jul 2021 09:10:32 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39550 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2110500AbhG0NKZ (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 27 Jul 2021 15:10:25 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 27 Jul 2021 15:10:22 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: jam_roma@yahoo.com
Cc: grub-devel@gnu.org, phcoder@gmail.com
Subject: Re: grub2 - get drive parameters
Message-ID: <20210727131022.sernpuqec2mh4tq5@tomti.i.net-space.pl>
References: <1997824.1141070.1627320257386.ref@mail.yahoo.com>
 <1997824.1141070.1627320257386@mail.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1997824.1141070.1627320257386@mail.yahoo.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 27 Jul 2021 13:10:36 -0000

CC-ing Vladimir.

On Mon, Jul 26, 2021 at 05:24:17PM +0000, Roma Jam via Grub-devel wrote:
> Dear Grub-devel Subscribers,
>
> Hi everyone!
>
> Is there any option to get information of disks in system from grub2? 
>
> I'm looking for disk parameters such as name, product and serial which is
> returned with INQUIRY scsi request. 
>
> Are there any other options but to use nativedisk with my own implementation of
> custom (extended) INQUIRY response parsing?
>
> Anyway, I'll be gratefull for any sugestions and thankfull for any reply to me
> via this emal.

I am afraid the GRUB does not have a such feature.

Daniel

