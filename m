Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ewBdQ-0005Ya-Gj
	for mharc-grub-devel@gnu.org; Wed, 14 Mar 2018 15:00:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53921)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grub@jelmail.com>) id 1ewBdL-0005WC-LC
	for grub-devel@gnu.org; Wed, 14 Mar 2018 15:00:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grub@jelmail.com>) id 1ewBdH-0003RD-6d
	for grub-devel@gnu.org; Wed, 14 Mar 2018 15:00:19 -0400
Received: from avasout06.plus.net ([212.159.14.18]:47136)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <grub@jelmail.com>) id 1ewBdG-0003Ps-LH
	for grub-devel@gnu.org; Wed, 14 Mar 2018 15:00:15 -0400
Received: from [10.0.200.1] ([212.159.104.145]) by smtp with ESMTP
	id wBdDeqmQAy3jiwBdEePd35; Wed, 14 Mar 2018 19:00:12 +0000
X-CM-Score: 0.00
X-CNFS-Analysis: v=2.3 cv=fL8XI6Se c=1 sm=1 tr=0
	a=LmiDhuzNXzDmzyv3sIr6Rw==:117 a=LmiDhuzNXzDmzyv3sIr6Rw==:17
	a=IkcTkHD0fZMA:10 a=Yv3tON_IAAAA:8 a=mDV3o1hIAAAA:8
	a=1CALN5EzPhW0oQV9aWsA:9
	a=QEXdDO2ut3YA:10 a=m0VDXwQ369AA:10 a=3E8qFo_yYKEA:10 a=wwjtu2PbjG4A:10
	a=7zFqgv20ht9qUai4wfZW:22 a=_FVE-zBwftR9WsbkzFJk:22
Subject: Re: [PATCH 1/7] Cryptomount support LUKS detached header
To: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <20180314094504.6177-1-grub@jelmail.com>
	<20180314130551.GC21143@router-fw-old.local.net-space.pl>
From: John Lane <grub@jelmail.com>
Message-ID: <593f8408-d54b-ab12-2660-f15d55418acb@jelmail.com>
Date: Wed, 14 Mar 2018 19:00:11 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180314130551.GC21143@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-GB
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4wfDv0xTv4PBoB5GQLJQdQmq4rWlPog3T9JfJLGhKIWdHXJmU17YumHcXAxInIVM3RZCUyDPVJckQOLPELm267btljx0sMiQL69PH6Zn0NzBiZBsfNm1sV
	l+BN+4ejz19xCtEflRS9gEpq3Js/1NwC3QdtCbaaSiMWTUBEzzBwOoPi
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 212.159.14.18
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
X-List-Received-Date: Wed, 14 Mar 2018 19:00:23 -0000

On 14/03/18 13:05, Daniel Kiper wrote:
> On Wed, Mar 14, 2018 at 09:44:58AM +0000, John Lane wrote:
>> From: John Lane <john@lane.uk.net>
> 
> I have just skimmed through the series. First of all, most if not
> all patches beg for full blown commit messages. Just vague statements
> in the subject are insufficient for me. And please add patch 0 which
> introduces the series. git send-email --compose is your friend.
> 
> Daniel
> 

Sorry Daniel, this isn't something I do that often - submitting patches
to ML. Do you want me to resubmit them again, or is the below ok for you ?



These patches provide extensions to the "cryptomount" command. There are
my original five patches, plus an additional two patches from other
contributors who sent pull requests.

 [PATCH 1/7] Cryptomount support LUKS detached header
 Support LUKS detached headers so that the header can be separated from
the data payload, e.g. by storing on external removable media such as a
USB key.

 [PATCH 2/7] Cryptomount support key files
 Support key files so that passphrase entry can be suppressed. The
passphrase can be stored in a "key file" that can be stored, for
example, on external removable media such as a USB key.

 [PATCH 3/7] cryptomount luks allow multiple passphrase attempts
 Allow a second attempt to enter a passphrase. If unlocking fails on the
first attempt then the user is presented with the passphrase entry
prompt again. If a key file is given that does not unlock the device
then the user is given the opportunity to enter a passphrase.

This feature was added following feedback from Andrei Borzenkov back in
2015 when I first submitted these patches.

 [PATCH 4/7] Cryptomount support plain dm-crypt
 Support plain dm-crypt mode. Allow plain volumes to be opened. This is
largely a re-factoring of exisitng code to allow the crypto routines be
used independently of LUKS.

 An important thing to recognise with this patch is that it largely
moves code from luks to cryptodisk so that it can be used outside of
luks (i.e. as plain dm-crypt). The crypto implementation was not changed
- most of the code in this patch already existed.

A little explanation of what the patch does:

I extracted the in-line code from "luks.c" that creates the crypto disk
into a new cryptomount function called "grub_cryptodisk_create" that is
then used by the luks module and is also avilable to the cryptomount
module.

I extracted the "set_passphrase" function from the "devmapper.c"
committed (e7f405ab) in the "peter/devmapper" branch so that I could use
it in cryptomount to hash a manually entered passphrase.

I then wrote some additional options and a small block of code to
implement plain mode using the above.


 [PATCH 5/7] Cryptomount support for hyphens in UUID
 Support for hyphens in UUID. The "-u" option of cryptomount accepts a
UUID. This option allows that to be delimited with hyphens so that the
same format can be given to Grub as is passed to the Linux kernel boot
options.

Contributor patches

 [PATCH 6/7] Retain constness of parameters.
  Don't drop constness on the parameters since they are being only read
anyway. Without this patch, compilation may fail if the compiler
complains that the constness of passed in parameters is being dropped.

 [PATCH 7/7] Add support for using a whole device as a keyfile
 This fixes the situation where a device is passed as a parameter to
--keyfile instead of the path to a file.

It is probably worth reviewing the email threads beginning with [1] and
[2], and especially my reply [3] in which I answer FAQs about this work.
discusses the self-generation (grub-mkconfig) aspects of this,
especially with respect to plain mode (there isn't any - but I had some
ideas in that mail about how it could possibly be achieved).

[1] http://lists.gnu.org/archive/html/grub-devel/2015-06/msg00109.html
[2] http://lists.gnu.org/archive/html/help-grub/2017-02/msg00017.html
[3] http://lists.gnu.org/archive/html/help-grub/2017-02/msg00029.html

end

