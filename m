Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mD3v9-0004LF-Ih
	for mharc-grub-devel@gnu.org; Mon, 09 Aug 2021 07:58:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46618)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mD3v8-0004Kw-3q
 for grub-devel@gnu.org; Mon, 09 Aug 2021 07:58:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:45382)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mD3v6-0006Bj-KX
 for grub-devel@gnu.org; Mon, 09 Aug 2021 07:58:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60468 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2111710AbhHIL6J (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 9 Aug 2021 13:58:09 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 9 Aug 2021 13:58:04 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Movses Tovmasyan <movsestovmasyan10@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: Bug#991691: Possible CVE-2014-5461 in grub2
Message-ID: <20210809115804.tlfklhxgspkobrqo@tomti.i.net-space.pl>
References: <CAHgYUEkCe=xf1y6KaMwZa7bWP5DRevMEwLgf6icwk03O8kChUg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHgYUEkCe=xf1y6KaMwZa7bWP5DRevMEwLgf6icwk03O8kChUg@mail.gmail.com>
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
X-List-Received-Date: Mon, 09 Aug 2021 11:58:18 -0000

Hi,

On Fri, Jul 30, 2021 at 08:55:06PM +0400, Movses Tovmasyan wrote:
> Package: grub2
> Version: 2.02~beta3-5+deb9u2
> Tags: patch
>
> grub2 uses the obsolete version of minilua
> (single-file port of Lua) which has CVE-2014-5461
> Patch attached below.

Thanks for the report. This patch does not apply to the GRUB upstream
because it does not contain the Lua support.

Daniel

