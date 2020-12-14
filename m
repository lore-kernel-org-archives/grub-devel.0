Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1komj8-0008JD-Sl
	for mharc-grub-devel@gnu.org; Mon, 14 Dec 2020 07:13:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:40720)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1komj7-0008J7-QQ
 for grub-devel@gnu.org; Mon, 14 Dec 2020 07:13:17 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:54750)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1komj5-0007Ar-OW
 for grub-devel@gnu.org; Mon, 14 Dec 2020 07:13:17 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42042 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S171391AbgLNMNI (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 14 Dec 2020 13:13:08 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 14 Dec 2020 13:13:06 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v8 00/18] Cryptodisk fixes for v2.06 redux
Message-ID: <20201214121306.tvnhjvuevwf34qhn@tomti.i.net-space.pl>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1607466704.git.development@efficientek.com>
 <20201210162059.g67tnm2rv3wdj7gz@tomti.i.net-space.pl>
 <X9R9SGTEZ/uHW98N@ncase>
 <20201212144030.dmhq4qs3trtwqr73@tomti.i.net-space.pl>
 <X9T/uoCdBOGTXzOO@tanuki>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <X9T/uoCdBOGTXzOO@tanuki>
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
X-List-Received-Date: Mon, 14 Dec 2020 12:13:18 -0000

On Sat, Dec 12, 2020 at 06:36:58PM +0100, Patrick Steinhardt wrote:
> On Sat, Dec 12, 2020 at 03:40:30PM +0100, Daniel Kiper wrote:
> > On Sat, Dec 12, 2020 at 09:20:24AM +0100, Patrick Steinhardt wrote:
> > > On Thu, Dec 10, 2020 at 05:20:59PM +0100, Daniel Kiper wrote:
> > > > On Tue, Dec 08, 2020 at 04:45:31PM -0600, Glenn Washburn wrote:
> > > > > This patch series, fixes issues with v7 series. Some of those patches had
> > > > > changes applied to the wrong patch. The added structure member was renamed
> > > > > again, this time to idx. And there is an added patch that renames some json
> > > > > index variables to note that they are such.
> > > > >
> > > > > Glenn
> > > > >
> > > > > Glenn Washburn (18):
> > > > >   disk: Rename grub_disk_get_size to grub_disk_native_sectors
> > > > >   misc: Add parentheses around ALIGN_UP and ALIGN_DOWN arguments
> > > > >   whitespace: convert 8 spaces to tabs
> > > > >   luks2: Remove unused argument in grub_error
> > > > >   luks2: Make sure all fields of output argument in luks2_parse_digest()
> > > > >     are written to
> > > > >   luks2: Add idx member to struct grub_luks2_keyslot/segment/digest
> > > > >   luks2: Use more intuitive object name instead of json index in user
> > > > >     messages
> > > > >   luks2: Rename json index variables to names that they are obviously
> > > > >     json indexes
> > > > >   luks2: Add string "index" to user strings using a json index.
> > > > >   cryptodisk: Add macro GRUB_TYPE_BITS() to replace some literals
> > > > >   cryptodisk: Add macros GRUB_TYPE_U_MAX/MIN(type) to replace literals
> > > > >   luks2: grub_cryptodisk_t->total_sectors is the max number of device
> > > > >     native sectors
> > > > >   cryptodisk: Properly handle non-512 byte sized sectors
> > > > >   luks2: Better error handling when setting up the cryptodisk
> > > > >   luks2: Error check segment.sector_size
> > > > >   mips: Enable __clzdi2()
> > > > >   misc: Add grub_log2ull macro for calculating log base 2 of 64-bit
> > > > >     integers
> > > > >   luks2: Use grub_log2ull to calculate log_sector_size and improve
> > > > >     readability
> > > >
> > > > I will get all the patches except #14 and maybe some changes after that
> > > > one which does not apply due to lack of it.
> >
> > Thanks! However, I have pushed some of these patches before you did review.
> >
> > Daniel
>
> I thought as much, though I didn't check. I don't really mind, thought
> it might make sense to send them out in any case.

Yeah, at least I am more sure I did not miss any mistakes... :-)

Daniel

