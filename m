Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NjWc2-0006lP-Ap
	for mharc-grub-devel@gnu.org; Mon, 22 Feb 2010 06:38:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NjWc1-0006lK-2d
	for grub-devel@gnu.org; Mon, 22 Feb 2010 06:38:05 -0500
Received: from [140.186.70.92] (port=44841 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NjWbz-0006lC-Ag
	for grub-devel@gnu.org; Mon, 22 Feb 2010 06:38:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1NjWby-0003za-L0
	for grub-devel@gnu.org; Mon, 22 Feb 2010 06:38:03 -0500
Received: from mail-vw0-f41.google.com ([209.85.212.41]:40006)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1NjWby-0003zW-IK
	for grub-devel@gnu.org; Mon, 22 Feb 2010 06:38:02 -0500
Received: by vws1 with SMTP id 1so999759vws.0
	for <grub-devel@gnu.org>; Mon, 22 Feb 2010 03:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=lgl9eihqasiQEblQgTQeBAOXsUycBMFfpNk/r8ZuRL8=;
	b=cdFbp3SgLE2SjsJP/jiq13hwLwCTbh2oGpXjDyV5sckezxzhg4ayUCLEO+7Q/H5UPt
	gAlOgKPmjqj3QIXm1222XGCEPfhsh5vJZvNAckqMztRQj5rp9Y7vzi0Jz9TFANTnlWMw
	Ftpej3V0+WMfuSFH8BHZ82+pNM15St+P6d5P8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=f42CEbZB9Mxph5DGrZqaz9ZUycOvhOOlFyI0kGGtLYF463vczFSCcse5GDAibsg2qz
	MeOhQYt6XAeAj8ULb1rx13iil5es7EbGiTWB32dRGUyhQZnEdcG/o80WN4/kbo466QwR
	Uwr9i2rwsPit59f5qT52f37p/Adj/2N9RUOB8=
MIME-Version: 1.0
Received: by 10.220.58.69 with SMTP id f5mr1733322vch.81.1266838681763; Mon, 
	22 Feb 2010 03:38:01 -0800 (PST)
Date: Mon, 22 Feb 2010 17:08:01 +0530
Message-ID: <d019d53c1002220338m5aa8f43dhbd67acf64e3a2bfd@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: GRUB with Automake build system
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
X-List-Received-Date: Mon, 22 Feb 2010 11:38:05 -0000

Hi,


Initial phase of automake based build system is ready for testing.  It
is now available in branches/automake branch.  It currently has native
build support for only i386-pc architecture.  Make rules for other
architectures needs to be ported from rmk files.

Since it uses nested packages approach, it can, in theory, support
cross compiling with different TARGETCC and HOSTCC compilers, but this
is yet to be tested.

Changes are fairly big.  For example, all modules and images that
needs to be compiled with TARGETCC are moved into a nested package
(grub-core) sub directory, etc.  I did not like some changes myself,
(like sharing header files and source files directly from nested
package, but I did not see any other easy approach) so please let me
know your comments.


thanks,
-- 
bvk.chaitanya


