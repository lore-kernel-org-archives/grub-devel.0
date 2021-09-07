Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mNfPs-0004mn-Vn
	for mharc-grub-devel@gnu.org; Tue, 07 Sep 2021 14:01:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51386)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mNfPq-0004k1-Ul
 for grub-devel@gnu.org; Tue, 07 Sep 2021 14:01:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33672)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mNfPp-0006mT-54
 for grub-devel@gnu.org; Tue, 07 Sep 2021 14:01:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55986 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2114601AbhIGSBm (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 7 Sep 2021 20:01:42 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 7 Sep 2021 20:01:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Erwan Velu <erwanaliasr1@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Michael Chang <mchang@suse.com>,
 alexander.burmashev@oracle.com, phcoder@gmail.com,
 Arthur Mesh <amesh@juniper.net>
Subject: Re: [PATCH v2] kern/efi: Adding efi-watchdog command
Message-ID: <20210907180138.fk545wdojmzhpppk@tomti.i.net-space.pl>
References: <20210902165035.1986540-1-e.velu@criteo.com>
 <20210903020920.GA10996@mazu>
 <430b82c2-cda3-07ad-4050-f6f5456027ef@criteo.com>
 <CAL2JzuzbSSW6dkrRx1EF0-ZofCpBdrV9XZiRth-_8b3u2xff7Q@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAL2JzuzbSSW6dkrRx1EF0-ZofCpBdrV9XZiRth-_8b3u2xff7Q@mail.gmail.com>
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
X-List-Received-Date: Tue, 07 Sep 2021 18:01:51 -0000

On Tue, Sep 07, 2021 at 01:20:05PM +0200, Erwan Velu wrote:
> Daniel, anything more about this V2 before I prepare the V3 ?

I will be looking at it this week.

Daniel

