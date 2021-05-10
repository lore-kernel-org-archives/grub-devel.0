Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lg7Qu-0003Se-9q
	for mharc-grub-devel@gnu.org; Mon, 10 May 2021 11:02:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44924)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lg7Qs-0003QX-Uv
 for grub-devel@gnu.org; Mon, 10 May 2021 11:02:54 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:49658)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lg7Qn-0006UQ-OZ
 for grub-devel@gnu.org; Mon, 10 May 2021 11:02:54 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58304 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2102229AbhEJPCr (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 10 May 2021 17:02:47 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 10 May 2021 17:02:42 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org
Cc: javierm@redhat.com, xnox@ubuntu.com
Subject: GRUB 2.06 release is nearing
Message-ID: <20210510150242.zxw7kdndgmuc43om@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
X-List-Received-Date: Mon, 10 May 2021 15:02:55 -0000

Hi all,

The GRUB 2.06 release is nearing. I have just pushed all the fixes
targeted to the release. I am waiting for final versions of XFS and
grub-install fixes. If you think we are still missing important fixes,
beside mentioned above, please drop me a line immediately...

Daniel

