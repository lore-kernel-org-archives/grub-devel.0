Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e2cAL-0005Go-4D
	for mharc-grub-devel@gnu.org; Thu, 12 Oct 2017 08:00:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53141)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1e2cAJ-0005Fk-59
	for grub-devel@gnu.org; Thu, 12 Oct 2017 08:00:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1e2cAF-0002jk-TM
	for grub-devel@gnu.org; Thu, 12 Oct 2017 08:00:39 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:44476)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1e2cAF-0002gz-HJ
	for grub-devel@gnu.org; Thu, 12 Oct 2017 08:00:35 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1810900AbdJLMAa (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 12 Oct 2017 14:00:30 +0200
Date: Thu, 12 Oct 2017 14:00:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: eric.snowberg@oracle.com
Cc: phcoder@gmail.com, dkiper@net-space.pl, daniel.kiper@oracle.com,
	grub-devel@gnu.org
Subject: Re: [PATCH v2] sparc64: Add blocklist GPT support for SPARC
Message-ID: <20171012120030.GA3950@router-fw-old.local.net-space.pl>
References: <1494552324-191766-1-git-send-email-eric.snowberg@oracle.com>
	<20171006140421.GA2075@router-fw-old.local.net-space.pl>
	<D294366A-E686-44C1-9BAB-C36E18EE6245@oracle.com>
	<20171009115742.GA1111@router-fw-old.local.net-space.pl>
	<EDBF8C77-00EF-4F3D-B142-A6E976B7DB53@oracle.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <EDBF8C77-00EF-4F3D-B142-A6E976B7DB53@oracle.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Thu, 12 Oct 2017 12:00:40 -0000

On Mon, Oct 09, 2017 at 08:42:04AM -0600, Eric Snowberg wrote:
> > On Oct 9, 2017, at 5:57 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
> > On Fri, Oct 06, 2017 at 02:58:30PM -0600, Eric Snowberg wrote:
> >>> On Oct 6, 2017, at 8:04 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
> >>> On Thu, May 11, 2017 at 06:25:24PM -0700, Eric Snowberg wrote:
> >>>> Add block-list GPT support for SPARC.  The OBP "load" and "boot" methods
> >>>> are partition aware and neither command can see the partition table. Also
> >>>> neither command can address the entire physical disk. When the install
> >>>> happens, grub generates the block-list entries based on the beginning of the
> >>>> physical disk, not the beginning of the parition. This patch fixes the
> >>>> block-list entries so they match what OBP expects during boot for a GPT
> >>>> disk.
> >>>>
> >>>> T5 and above now supports GPT as well as VTOC.
> >>>>
> >>>> This patch has been tested on T5-2 and newer SPARC systems.
> >>>>
> >>>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> >>>> ---
> >>>> Changes in v2:
> >>>> Do all GPT offset calculations in setup
> >>>> ---
> >>>> util/setup.c |   26 +++++++++++++++++++++++---
> >>>> 1 files changed, 23 insertions(+), 3 deletions(-)
> >>>>
> >>>> diff --git a/util/setup.c b/util/setup.c
> >>>> index 8aa5a39..8036307 100644
> >>>> --- a/util/setup.c
> >>>> +++ b/util/setup.c
> >>>> @@ -138,6 +138,9 @@ struct blocklists
> >>>> #ifdef GRUB_SETUP_BIOS
> >>>>  grub_uint16_t current_segment;
> >>>> #endif
> >>>> +#ifdef GRUB_SETUP_SPARC64
> >>>> +  grub_uint64_t gpt_offset;
> >>>> +#endif
> >>>
> >>> This does not seem to be used below???
> >>
> >> After looking into this further, I don???t see a problem...
> >
> > Sorry, it is a problem. It declares the gpt_offset variable here???
>
> No, it is not declaring a variable here.  It is adding a member
> to a structure, the same way x86 does with current_segment.

Ugh... Sorry, you are right. Patch is formated in a bit unfortunate way
and I have to look at original file to spot it. So, in this situation LGTM.
If there are no objections then I will apply it in a week or so.

Daniel

