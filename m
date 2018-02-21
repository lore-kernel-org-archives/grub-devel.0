Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eoat4-0005jJ-6p
	for mharc-grub-devel@gnu.org; Wed, 21 Feb 2018 15:21:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50692)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pjones@redhat.com>) id 1eoaru-0005Gt-Oc
	for grub-devel@gnu.org; Wed, 21 Feb 2018 15:21:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pjones@redhat.com>) id 1eoar3-0001nr-JP
	for grub-devel@gnu.org; Wed, 21 Feb 2018 15:19:58 -0500
Received: from mx3-rdu2.redhat.com ([66.187.233.73]:34418 helo=mx1.redhat.com)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pjones@redhat.com>) id 1eoar3-0001m8-3v
	for grub-devel@gnu.org; Wed, 21 Feb 2018 15:19:05 -0500
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.rdu2.redhat.com
	[10.11.54.3])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx1.redhat.com (Postfix) with ESMTPS id 14A2F857A1;
	Wed, 21 Feb 2018 20:18:54 +0000 (UTC)
Received: from redhat.com (dhcp-10-20-1-221.bss.redhat.com [10.20.1.221])
	by smtp.corp.redhat.com (Postfix) with ESMTPS id EA54510A970C;
	Wed, 21 Feb 2018 20:18:53 +0000 (UTC)
Date: Wed, 21 Feb 2018 15:18:52 -0500
From: Peter Jones <pjones@redhat.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 1/3] mkimage: refactor a bunch of section data into a
	struct.
Message-ID: <20180221201833.prjf4yvfldjltptp@redhat.com>
References: <20180220144844.GA29532@router-fw-old.local.net-space.pl>
	<20180220232533.6896-1-pjones@redhat.com>
	<20180221110742.GB6557@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20180221110742.GB6557@router-fw-old.local.net-space.pl>
User-Agent: NeoMutt/20171215
X-Scanned-By: MIMEDefang 2.78 on 10.11.54.3
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.11.55.2]);
	Wed, 21 Feb 2018 20:18:54 +0000 (UTC)
X-Greylist: inspected by milter-greylist-4.5.16 (mx1.redhat.com [10.11.55.2]);
	Wed, 21 Feb 2018 20:18:54 +0000 (UTC) for IP:'10.11.54.3'
	DOMAIN:'int-mx03.intmail.prod.int.rdu2.redhat.com'
	HELO:'smtp.corp.redhat.com' FROM:'pjones@redhat.com' RCPT:''
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 66.187.233.73
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 21 Feb 2018 20:21:09 -0000

On Wed, Feb 21, 2018 at 12:07:42PM +0100, Daniel Kiper wrote:
> This change does not seem to be logical part of this patch.

Okay, I've rolled all these things up into my local tree, get ready for
another volley of patches.

This version starts with 2 patches that are only vaguely related, that
are just creature comforts really.  Do with them what you will ;)

-- 
  Peter

