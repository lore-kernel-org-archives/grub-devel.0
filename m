Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jRCgD-000221-Ur
	for mharc-grub-devel@gnu.org; Wed, 22 Apr 2020 06:32:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57996)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jRCgB-0001zK-J8
 for grub-devel@gnu.org; Wed, 22 Apr 2020 06:32:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jRCgA-0002SS-6H
 for grub-devel@gnu.org; Wed, 22 Apr 2020 06:32:31 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:54655)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jRCg9-0001rZ-OZ
 for grub-devel@gnu.org; Wed, 22 Apr 2020 06:32:29 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48442 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1931483AbgDVJuj (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 22 Apr 2020 11:50:39 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 22 Apr 2020 11:50:36 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: "9." <1907533164@qq.com>
Cc: grub-devel <grub-devel@gnu.org>
Subject: Re: GRUB2,ECC
Message-ID: <20200422095036.cvu2wdsfc3ripq2f@tomti.i.net-space.pl>
References: <tencent_9274D92F340A5756848174BF6D7ED7DC8107@qq.com>
 <20200417143327.vkwjz5twkq4rn3jt@tomti.i.net-space.pl>
 <tencent_B6850AEBDD8092DF0E7F65EE49FAC5970106@qq.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <tencent_B6850AEBDD8092DF0E7F65EE49FAC5970106@qq.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/22 06:32:24
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 22 Apr 2020 10:32:32 -0000

On Sun, Apr 19, 2020 at 08:47:08PM +0800, 9. wrote:
> Hi, have you considered making grub2 support ecc, and if so, when?
> Thanks for reading and looking forward to your reply.
>
> I would like to add a few words to my question
> ECC is an algorithm for encryption——Elliptic curve encryption algorithm

All crypto in the GRUB comes from libgcrypt. I am not sure that current
version supports ECC. If it does not it should be quite easy to merge
newer version of libgcrypt with ECC into the GRUB.

Daniel

