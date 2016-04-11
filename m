Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1apT1c-00074y-KH
	for mharc-grub-devel@gnu.org; Mon, 11 Apr 2016 00:00:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40767)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1apT1Z-00071E-L5
	for grub-devel@gnu.org; Mon, 11 Apr 2016 00:00:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1apT1W-0002Ug-FF
	for grub-devel@gnu.org; Mon, 11 Apr 2016 00:00:29 -0400
Received: from smtp.nue.novell.com ([195.135.221.5]:57654)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1apT1W-0002U7-6w
	for grub-devel@gnu.org; Mon, 11 Apr 2016 00:00:26 -0400
Received: from nwb-ext-pat.microfocus.com ([10.120.13.103])
	by smtp.nue.novell.com with ESMTP (TLS encrypted);
	Mon, 11 Apr 2016 06:00:23 +0200
Received: from linux-9gqx.suse (nwb-a10-snat.microfocus.com [10.120.13.202])
	by nwb-ext-pat.microfocus.com with ESMTP (TLS encrypted);
	Mon, 11 Apr 2016 05:00:09 +0100
Date: Mon, 11 Apr 2016 12:00:02 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] grub-file: fix segmentation fault
Message-ID: <20160411040002.GA4508@linux-9gqx.suse>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20160408064322.GA15761@linux-9gqx.suse>
	<57087EAE.6070903@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <57087EAE.6070903@gmail.com>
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
X-List-Received-Date: Mon, 11 Apr 2016 04:00:30 -0000

On Sat, Apr 09, 2016 at 07:01:50AM +0300, Andrei Borzenkov wrote:
> 08.04.2016 09:43, Michael Chang пишет:
> > In grub_file_open the file handle returned by file filters has no file->name
> > set which leads to segmentation fault later referenced by grub_elf_file. We
> > move the file->name value assignment after file filters to make sure it will be
> > set and returned.
> > 
> 
> This now makes filename unavailable to progress module (which gets the
> last grub_file in a chain) and it still does not cover corner case of
> failing grub_strdup in grub_file_open.

I don't get why the filename would, in the other way round to this patch trying
to fix, become unavailable to progress module? As far as I see the file
progress read hook in grub_file_read would use the file handle returned
from grub_file_open and do not hold another chaining of opened files ..

About covering the grub_strdup failure, the patch didn't do because it's not
the cause for the segfault so leaving it as it is, if you think it necessary we
can handle the error by returning null handle of course.
> 
> Fixing the former requires some redesign. But as long as we allow
> filename to remain empty in grub_file_open every user must explicitly
> check for it being NULL.

For what reason the filename returned by grub_file_open would be empty and how
to know it reasonable from the user ? Adding the check is fine, but still a bug
to me a filename is provided during grub_file_open but get ditched in returned
handle without a reason.

Thanks,
Michael

