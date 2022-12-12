Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p4jwo-0005VQ-H0
	for mharc-grub-devel@gnu.org; Mon, 12 Dec 2022 09:38:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p4jwn-0005SI-9n
 for grub-devel@gnu.org; Mon, 12 Dec 2022 09:38:25 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p4jwl-0003QD-HP
 for grub-devel@gnu.org; Mon, 12 Dec 2022 09:38:25 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43130 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2169707AbiLLOcs (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 12 Dec 2022 15:32:48 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 12 Dec 2022 15:32:45 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Thomas Schmitt <scdbackup@gmx.net>
Cc: grub-devel@gnu.org, fengtao40@huawei.com, yanan@huawei.com
Subject: Re: Possible memory fault in fs/iso9660 (correction)
Message-ID: <20221212143245.yxggzd5i23ptwxhd@tomti.i.net-space.pl>
References: <3ad04de3-aece-fa0a-278f-cf30210722b4@huawei.com>
 <50363882005823433@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <50363882005823433@scdbackup.webframe.org>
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
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 12 Dec 2022 14:38:25 -0000

Hi,

Sorry for top posting...

I have just realized colleague of mine is doing some work in the ISO 9660
code including part which we are discussing here. I asked her to post the
patches on the grub-devel. You can expect them soon. Please take a look
at them and comment/review.

Daniel

On Tue, Nov 29, 2022 at 07:47:22PM +0100, Thomas Schmitt wrote:
> Hi,
>
> Fengtao wrote:
> > I think:
> >         (char *) entry < (char *) sua + sua_size - 3 && entry->len > 0
> > is ok, or:
> >         (char *) entry <= (char *) sua + sua_size - 4 && entry->len > 0
>
> "4" would be overdone. There are SUSP and RRIP entries of length 4,
> which would be ignored if appearing at the end of the SUSP controlled area.
>
>
> > I am also not familiar with ISO format.
>
> I seem to be the last active programmer on that topic.
>
> As stated on 24 Nov, i see other potential memory faults in the code of
> grub-core/fs/iso9660.c if the ISO image contains incorrect SUSP entries.
>
> ---------------------------------------------------------------------------
>
> I began to hack an ISO image so that it shows non-SUSP data after the
> SUSP data. (See below.)
>
> But now i am having noob problems with grub-fstest.
>
> I pulled the source from git://git.savannah.gnu.org/grub on Debian 11 and
> built it as prescribed in INSTALL.
> Nevertheless grub-fstest does not show a memory fault with:
>
>   valgrind ./grub-fstest /dvdbuffer/grub_test_non_susp.iso ls /
>
> gdb says that the execution enters grub_iso9660_susp_iterate()
>   Breakpoint 1, 0x000055555557dde4 in grub_iso9660_susp_iterate ()
> but gives no further information, because
>   (No debugging symbols found in ./grub-fstest)
>
> Next i tried to insert visible messages into grub_iso9660_susp_iterate():
>   grub_error (GRUB_ERR_BAD_NUMBER, "grub_iso9660_susp_iterate: called");
>   ...
>   grub_error (GRUB_ERR_BAD_NUMBER, "grub_iso9660_susp_iterate: before loop");
>   ...
>     grub_error (GRUB_ERR_BAD_NUMBER,
>                 "grub_iso9660_susp_iterate: sua + sua_size - entry = %ld",
>                 (long int) ((char *) sua + sua_size - (char *) entry));
> I do not see any of them when running with above arguments.
>
> So how can i make grub-core/fs/iso9660.c debuggable or let it emit visible
> messages ?
>
> ---------------------------------------------------------------------------
> The test ISO is made by these commands in bash:
>
>   # Create an ISO with a playground of SUSP data.
>   echo dummy >dummy_file
>   test -e grub_test_non_susp.iso && rm grub_test_non_susp.iso
>   xorriso \
>      -xattr on \
>      -outdev grub_test_non_susp.iso \
>      -map dummy_file /dummy_file \
>      -setfattr user.x y /dummy_file -- \
>      -padding 0
>
>   # Search for the AL entry of length 0x0c which holds attribute user.x.
>   # (AL is the entry type of my invention AAIP. It gets ignored by all
>   #  readers except xorriso. So it is a good playground for manipulations.)
>   # (There is also another AL entry of size 0x10 in the CE area of the root
>   #  directory.)
>   al=$(grep -a -o -b 'AL'$'\x0c'$'\x01' grub_test_non_susp.iso | \
>        sed -e 's/:/ /' | awk '{print $1}')
>
>   # Replace length field value 0x0c by 0x0a.
>   # This leaves the last 2 bytes of the AL entry as trailing non-SUSP data
>   # in the System Use field of the directory entry.
>   al_length_offset=$(expr $al + 2)
>   echo $'\x0a' | \
>     dd of=grub_test_non_susp.iso \
>        bs=1 count=1 seek="$al_length_offset" conv=notrunc
>
> Inspection by a hex dumper shows that the AL entry indeed announces the
> desired (short) length of 10.
>
> ---------------------------------------------------------------------------
>
> I also learned by doing and then by reading specs that a padding byte after
> the System Use data is present if needed to get an even number of bytes
> as size of the directory record.
>
> This could explain the existing "- 1" in GRUB's code.
>
> Above ISO is supposed to show 3 non-SUSP bytes at the end of the System Use
> field: 2 from my dd manipulation, 1 as regular padding.
>
> Have a nice day :)
>
> Thomas

