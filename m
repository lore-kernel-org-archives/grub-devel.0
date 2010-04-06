Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nz43y-0000yq-5b
	for mharc-grub-devel@gnu.org; Tue, 06 Apr 2010 04:23:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nz43v-0000wA-Pt
	for grub-devel@gnu.org; Tue, 06 Apr 2010 04:23:07 -0400
Received: from [140.186.70.92] (port=56841 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nz43t-0000tw-3g
	for grub-devel@gnu.org; Tue, 06 Apr 2010 04:23:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <simon.kitching@xnet.co.nz>) id 1Nz43p-0007mz-FF
	for grub-devel@gnu.org; Tue, 06 Apr 2010 04:23:04 -0400
Received: from ananke.wxnz.net ([58.28.4.122]:46389)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <simon.kitching@xnet.co.nz>) id 1Nz43p-0007lk-5l
	for grub-devel@gnu.org; Tue, 06 Apr 2010 04:23:01 -0400
Received: from [192.168.1.81] (ip-118-90-14-220.xdsl.xnet.co.nz
	[118.90.14.220])
	by ananke.wxnz.net (Postfix) with ESMTP id 8E205170752
	for <grub-devel@gnu.org>; Tue,  6 Apr 2010 20:22:55 +1200 (NZST)
From: Simon Kitching <simon.kitching@xnet.co.nz>
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 06 Apr 2010 20:22:44 +1200
Message-ID: <1270542164.5667.36.camel@simon-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.3 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: search and boot using GPT GUID values
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 06 Apr 2010 08:23:08 -0000

Hi All,

I've been experimenting with booting linux from a GPT-formatted drive on
a BIOS-based x86 pc.

=== (1)
Is there a grub "search" command variant to find the (hdx,y) value for a
GPT partition GUID? (I can't see one).

If not, do you think this would be a useful thing? I might be interested
in trying to code this up.

Yes, search.fs_uuid can also be used; AFAICS there isn't a *huge*
advantage to using partition GUID here, but it fits well with (2) below.

=== (2)
When linux is started without an initrd, the root= param supports only
   * root=major:minor
   * root=number         where number is major<<n + minor
   * root=/dev/sd{n}{p}  
      where n depends on the order in which linux discovers the disks,
      and p is the partition index.

None of these options are robust against hardware changes that change
the linux disk enumeration order. When an initrd is used, then
UUID/LABEL can work around this but without initrd these are not
available.

So what do you think about
  (a) adding root=GUID as a kernel option
  (b) optionally using the search command from (1) above
so that something like the following can be done:

      set ROOTGUID=ABCD1234ABCD5678
      search.gpt_guid $ROOTGUID
      linux /mykernel root=$ROOTGUID

It seems to me that both the grub and kernel parts are reasonably
simple. The kernel just needs to be enhanced to store the GUID value on
the relevant device objects as it creates them. File do_mounts.c already
iterates over all devices to handle "/dev/sda1" style paths, so this can
just be enhanced to check the new GUID value too. And the "guidmap"
command should be really trivial.

Note that root=GUID can be implemented with just support for
partition-schemes compiled in to the linux kernel (which is usual; GPT
support is there by default). The GUID is just an array of 16 bytes in
the partition table, and linux scans the partition tables already.

This solution also appears to be reasonably cross-platform, as GPT is a
platform-independent and bootloader-independent specification.

Supporting filesystem UUID in the kernel without an initrd just isn't
going to happen; it requires filesystem drivers.

===
Any thoughts?

Regards,
Simon




