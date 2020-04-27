Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jT23i-0004Gd-Ew
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2020 07:36:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55800)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jT23g-0004GU-47
 for grub-devel@gnu.org; Mon, 27 Apr 2020 07:36:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jT23f-0001L6-K3
 for grub-devel@gnu.org; Mon, 27 Apr 2020 07:36:19 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38694)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jT23f-000166-85
 for grub-devel@gnu.org; Mon, 27 Apr 2020 07:36:19 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37412 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S999162AbgD0LgQ (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 27 Apr 2020 13:36:16 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 27 Apr 2020 13:36:13 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans Ulrich Niedermann <hun@n-dimensional.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/5] gitignore: Clean up most of the gitignore mess
Message-ID: <20200427113613.py27glx7jumze4nb@tomti.i.net-space.pl>
References: <20200423224351.413371-1-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200423224351.413371-1-hun@n-dimensional.de>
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
X-List-Received-Date: Mon, 27 Apr 2020 11:36:20 -0000

On Fri, Apr 24, 2020 at 12:43:46AM +0200, Hans Ulrich Niedermann wrote:
> Daniel Kiper has asked me to provide the following set of four patches:
>
>   1. Split patterns into two groups.
>   2. Alphabetically sort the patterns within each group.
>   3. Add / to patterns which should have one.
>   4. Add missing patterns.
>
> However, I found that there was one step missing on the way to an
> easily readable .gitignore file, so I have added that additional
> step:
>
>   1. Split patterns into two groups.
>   2. Alphabetically sort the patterns within each group.
>   2a. Add leading / to all existing slash patterns.
>   3. Add / to patterns which should have one.
>   4. Add missing patterns.
>
> Some of the remaining no-slash patterns (i.e. those matching anywhere
> in the directory tree) might work with a leading slash, but I could
> not research all of them (especially for old code and optionally built
> files), so I have left those for now.

Except one nit which I fix before push,
  "Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>" for all...

Daniel

