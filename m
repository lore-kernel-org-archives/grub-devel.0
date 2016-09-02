Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bfer7-0004Pu-I8
	for mharc-grub-devel@gnu.org; Thu, 01 Sep 2016 23:09:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57343)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1bfer4-0004Iu-QF
	for grub-devel@gnu.org; Thu, 01 Sep 2016 23:09:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1bfeqz-0006h7-DJ
	for grub-devel@gnu.org; Thu, 01 Sep 2016 23:09:21 -0400
Received: from smtp.nue.novell.com ([195.135.221.5]:34596)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1bfeqz-0006fw-3D
	for grub-devel@gnu.org; Thu, 01 Sep 2016 23:09:17 -0400
Received: from nwb-ext-pat.microfocus.com ([10.120.13.103])
	by smtp.nue.novell.com with ESMTP (TLS encrypted);
	Fri, 02 Sep 2016 05:09:15 +0200
Received: from linux-9gqx.suse.de (nwb-a10-snat.microfocus.com [10.120.13.201])
	by nwb-ext-pat.microfocus.com with ESMTP (TLS encrypted);
	Fri, 02 Sep 2016 04:08:48 +0100
Date: Fri, 2 Sep 2016 11:08:40 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Matz <matz@suse.com>
Subject: Re: Trouble booting EFI grub binaries built using binutils 2.27.
Message-ID: <20160902030840.GB20307@linux-9gqx.suse.de>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>,
	Michael Matz <matz@suse.com>
References: <CACfMzvr_cuf02-T3QZfOLtZ1rBqVLyj=7P00+ViqAHSBnMKHJQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CACfMzvr_cuf02-T3QZfOLtZ1rBqVLyj=7P00+ViqAHSBnMKHJQ@mail.gmail.com>
User-Agent: Mutt/1.5.24 (2015-08-30)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 195.135.221.5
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
X-List-Received-Date: Fri, 02 Sep 2016 03:09:23 -0000

On Thu, Sep 01, 2016 at 04:14:31PM -0400, Mathieu Trudel-Lapierre wrote:
> Hi,
> 
> Is anyone else having issues booting grub EFI images when grub has been
> built using binutils 2.27?
> 
> The build completes successfully, but then I get the following error at
> boot:
> 
> no symbol table
> Aborted. Press any key to exit.

I think you need this patch:

http://git.savannah.gnu.org/cgit/grub.git/commit/?id=67dba97e4598eaf2deb14da044fbfb1c119cf76f

And more background info can be found in the discussion:

https://lists.gnu.org/archive/html/grub-devel/2016-02/msg00011.html

A caveat:

You might face build error on xen platform after, that all_videos module fails
in grub-module-verifier which says no .symtab or .moddep sections found in it.
The check could be overly too active, since it's possible that all_videos
without both sections if the target platform don't have any video module
supported. 

In that we add a band-aided fix by relaxing the check in grub-module-verifier

https://build.opensuse.org/package/view_file/Base:System/grub2/grub2-accept-empty-module.patch?expand=1

CCed the patch author, and I think Andrei might be interested to have a look.

Thanks,
Michael

