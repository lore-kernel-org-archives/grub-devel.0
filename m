Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jT1xu-0006Wf-7q
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2020 07:30:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54878)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jT1xs-0006TG-E8
 for grub-devel@gnu.org; Mon, 27 Apr 2020 07:30:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jT1xf-0005Fg-IS
 for grub-devel@gnu.org; Mon, 27 Apr 2020 07:30:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38678)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jT1xf-0005FG-5f
 for grub-devel@gnu.org; Mon, 27 Apr 2020 07:30:07 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37402 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S999162AbgD0LaE (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 27 Apr 2020 13:30:04 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 27 Apr 2020 13:29:59 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans Ulrich Niedermann <hun@n-dimensional.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 3/5] gitignore: Consistent leading slash is easier to read
Message-ID: <20200427112959.nllsfhbkik7okvng@tomti.i.net-space.pl>
References: <20200423224351.413371-1-hun@n-dimensional.de>
 <20200423224351.413371-4-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200423224351.413371-4-hun@n-dimensional.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/27 07:01:20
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
X-List-Received-Date: Mon, 27 Apr 2020 11:30:20 -0000

On Fri, Apr 24, 2020 at 12:43:49AM +0200, Hans Ulrich Niedermann wrote:
> As all gitignore patterns containing a left or middle slash match
> only relative to the .gitignore file's directory, we write them
> all in the same manner with a leading slash.

Ehhh... And this commit message makes me think that I should withdrew my
comment for #1 patch... So, I do it... Sorry for the confusion...

Daniel

