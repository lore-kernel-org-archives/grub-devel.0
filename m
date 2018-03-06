Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1etKy9-0002R2-2K
	for mharc-grub-devel@gnu.org; Tue, 06 Mar 2018 17:22:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57769)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pjones@redhat.com>) id 1etKy7-0002Ou-Cr
	for grub-devel@gnu.org; Tue, 06 Mar 2018 17:22:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pjones@redhat.com>) id 1etKy3-0005eU-8z
	for grub-devel@gnu.org; Tue, 06 Mar 2018 17:21:59 -0500
Received: from mx3-rdu2.redhat.com ([66.187.233.73]:50282 helo=mx1.redhat.com)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pjones@redhat.com>) id 1etKy3-0005eD-48
	for grub-devel@gnu.org; Tue, 06 Mar 2018 17:21:55 -0500
Received: from smtp.corp.redhat.com (int-mx05.intmail.prod.int.rdu2.redhat.com
	[10.11.54.5])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx1.redhat.com (Postfix) with ESMTPS id CD7D1EAEAA;
	Tue,  6 Mar 2018 22:21:48 +0000 (UTC)
Received: from redhat.com (dhcp-10-20-1-221.bss.redhat.com [10.20.1.221])
	by smtp.corp.redhat.com (Postfix) with ESMTPS id A9B981C718;
	Tue,  6 Mar 2018 22:21:48 +0000 (UTC)
Date: Tue, 6 Mar 2018 17:22:00 -0500
From: Peter Jones <pjones@redhat.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: Re: [PATCH] mkimage: fix build regression in grub_mkimage_load_image
Message-ID: <20180306222142.tena3hefmzjvmxh5@redhat.com>
References: <1520372338-120508-1-git-send-email-eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1520372338-120508-1-git-send-email-eric.snowberg@oracle.com>
User-Agent: NeoMutt/20171215
X-Scanned-By: MIMEDefang 2.79 on 10.11.54.5
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.11.55.1]);
	Tue, 06 Mar 2018 22:21:48 +0000 (UTC)
X-Greylist: inspected by milter-greylist-4.5.16 (mx1.redhat.com [10.11.55.1]);
	Tue, 06 Mar 2018 22:21:48 +0000 (UTC) for IP:'10.11.54.5'
	DOMAIN:'int-mx05.intmail.prod.int.rdu2.redhat.com'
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
X-List-Received-Date: Tue, 06 Mar 2018 22:22:00 -0000

On Tue, Mar 06, 2018 at 01:38:58PM -0800, Eric Snowberg wrote:
> The grub_mkimage_load_image function (commit 7542af6, mkimage: refactor a bunch
> of section data into a struct.) introduces a build regression on SPARC:
> 
>   cc1: warnings being treated as errors
>   In file included from util/grub-mkimage32.c:23:
>   util/grub-mkimagexx.c: In function 'grub_mkimage_load_image32':
>   util/grub-mkimagexx.c:1968: error: missing initializer
>   util/grub-mkimagexx.c:1968: error: (near initialization for 'smd.sections')
>   make[2]: *** [util/grub_mkimage-grub-mkimage32.o] Error 1
> 
> Initialize the entire section_metadata structure.

I'm not against this fix.

That said, looking at the longer term: how do we have this problem
still?  Or: can we please add one of -std={gnu99,gnu11}[0] by default
instead of continuing to "fix" things this way?  The C standard has had
this to say about initializer-lists for 19 years now, and even longer in
drafts:

19 The initialization shall occur in initializer list order, each
   initializer provided for a particular subobject overriding any
   previously listed initializer for the same subobject; all subobjects
   that are not initialized explicitly shall be initialized implicitly
   the same as objects that have static storage duration.

The compiler most of us use added this functionality when most of us
were in grade school, and the compiler the rest of us use wasn't written
yet when this part of the C standard was.  I strongly suspect every
compiler we care about works just fine with that if we just ask it to.

Can we eliminate having this issue instead of continuing to have to
"fix" the *better* form of this code piecemeal every time someone
forgets we're hobbled in this particular way?

[0] The current "master" branch seems to work just fine with -std=gnu99
    or -std=gnu11, but it breaks with -std=c99 or -std=c11 due to some
    silly bits of how time.h works.

-- 
  Peter

