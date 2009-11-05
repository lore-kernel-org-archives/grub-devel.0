Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N5uHI-0000XR-QD
	for mharc-grub-devel@gnu.org; Wed, 04 Nov 2009 23:48:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N5uHG-0000Wi-5g
	for grub-devel@gnu.org; Wed, 04 Nov 2009 23:48:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N5uHB-0000V2-Oz
	for grub-devel@gnu.org; Wed, 04 Nov 2009 23:48:53 -0500
Received: from [199.232.76.173] (port=35860 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N5uHB-0000Uw-HK
	for grub-devel@gnu.org; Wed, 04 Nov 2009 23:48:49 -0500
Received: from mail-px0-f183.google.com ([209.85.216.183]:40251)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1N5uHB-0002tk-4K
	for grub-devel@gnu.org; Wed, 04 Nov 2009 23:48:49 -0500
Received: by pxi13 with SMTP id 13so1314002pxi.28
	for <grub-devel@gnu.org>; Wed, 04 Nov 2009 20:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=4L26pWqpWIwyuj9iL+ZhfMg9FJ0SWubIXY54aPmWKv0=;
	b=mS2gIACEyIPedTOI+wTYb1Ho4h/Ct0OzRTmwjW2FNkKs/+S0IPnHv2lkPKzqRYI1dQ
	mP372UVhrAsTaveORONHOrLWu8FLGMTMhNiqTHrk3taylMCqhe9i7BE+HPpwFrKPBAEM
	EwG99gzz9eHZn7jzJKM3mdUZbTlkIldMaKwiU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	b=DYAw45GdinfGF61AuMVRZVAkZFqzLkFQKJ/bRTaT6AKFUIDqYGcZPb6HDLWt7SfGQP
	TjrE+zD7qbOsU/tI0Iplkwi2pSOHiaZT/afCaZvoEE+hwZTcJj2afmgCvQehCHAu6d79
	0loZ7irvG2TPCXKrVKHFSAEtZQYh0Cm1xzg7o=
MIME-Version: 1.0
Sender: andrew.p.clausen@gmail.com
Received: by 10.140.140.19 with SMTP id n19mr136599rvd.243.1257396527884; Wed, 
	04 Nov 2009 20:48:47 -0800 (PST)
Date: Wed, 4 Nov 2009 23:48:47 -0500
X-Google-Sender-Auth: e8f720f933472945
Message-ID: <57a6d2110911042048v6e48babeva1cf5206a4e28c9e@mail.gmail.com>
From: Andrew Clausen <clausen@econ.upenn.edu>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=000e0cd290ca62e99a0477987168
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: live CDs
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 05 Nov 2009 04:48:54 -0000

--000e0cd290ca62e99a0477987168
Content-Type: text/plain; charset=UTF-8

Hi all,

I wrote a script (attached) to put in /etc/grub.d for automatically
adding live CD iso images from /boot/iso to /boot/grub/grub.cfg

A typical entry looks like this:

menuentry "Live CD ubuntu-9.10-beta-dvd-i386.iso" {
        loopback loop (hd0,1)/boot/iso/ubuntu-9.10-beta-dvd-i386.iso
        linux (loop)/casper/vmlinuz  boot=casper
iso-scan/filename=/boot/iso/ubuntu-9.10-beta-dvd-i386.iso
        initrd (loop)/casper/initrd.lz
}


I have a couple of questions:

 * the script uses convert_system_path_to_grub_path() to construct the
loopback path.  This function is deprecated... is there a better way
to do this?

 * how should this be distributed?  Is this something that should be
distributed with grub, or added down-stream by distribution
maintainers?  My feeling is that it should be distributed by grub
directly, to foster compatibility between live CDs.  That is, it
should be possible to test out a SUSE live CD when running Ubuntu.

Cheers,
Andrew

--000e0cd290ca62e99a0477987168
Content-Type: application/octet-stream; name=50_casper
Content-Disposition: attachment; filename=50_casper
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g1n1ee1e0

IyEgL2Jpbi9iYXNoCgojIGdydWItbWtjb25maWcgaGVscGVyIHNjcmlwdC4KCnByZWZpeD0vdXNy
CmV4ZWNfcHJlZml4PSR7cHJlZml4fQpsaWJkaXI9JHtleGVjX3ByZWZpeH0vbGliCi4gJHtsaWJk
aXJ9L2dydWIvZ3J1Yi1ta2NvbmZpZ19saWIKCmNkIC9ib290L2lzbwppZiAhIFsgLWEgbW50IF07
IHRoZW4KCW1rZGlyIG1udCAyPiYxID4gL2Rldi9udWxsCmZpCgpmb3IgaXNvIGluICppc28KZG8K
CW1vdW50ICRpc28gbW50IC1vIGxvb3AgLXQgaXNvOTY2MAoKCWlmICEgWyAtYSBtbnQvY2FzcGVy
IF07IHRoZW4KCQl1bW91bnQgbW50CgkJY29udGludWUKCWZpCgoJZWNobyAiRm91bmQgbGl2ZSBD
RCBmaWxlLCAke2lzb30iID4mMgoJZWNobyA+JjIKCgllY2hvICJtZW51ZW50cnkgXCJMaXZlIENE
ICR7aXNvfVwiIHsiCgllY2hvICIJbG9vcGJhY2sgbG9vcCAkKGNvbnZlcnRfc3lzdGVtX3BhdGhf
dG9fZ3J1Yl9wYXRoICR7aXNvfSkiCgllY2hvICIJbGludXggKGxvb3ApJChtYWtlX3N5c3RlbV9w
YXRoX3JlbGF0aXZlX3RvX2l0c19yb290IG1udC9jYXNwZXIvdm1saW51eiopICIgXAoJImJvb3Q9
Y2FzcGVyIGlzby1zY2FuL2ZpbGVuYW1lPSQobWFrZV9zeXN0ZW1fcGF0aF9yZWxhdGl2ZV90b19p
dHNfcm9vdCAvYm9vdC9pc28vJHtpc299KSAiCgllY2hvICIJaW5pdHJkIChsb29wKSQobWFrZV9z
eXN0ZW1fcGF0aF9yZWxhdGl2ZV90b19pdHNfcm9vdCBtbnQvY2FzcGVyL2luaXRyZCopIgoJZWNo
byAifSIKCgl1bW91bnQgbW50CmRvbmUKcm1kaXIgbW50Cgo=
--000e0cd290ca62e99a0477987168--


