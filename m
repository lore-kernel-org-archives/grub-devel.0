Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEC7606A31D
	for <grub-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=PJw8yM6y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iZx+ErQq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=lists1p-gnu-org; h=From:To:Subject:Date:MIME-Version:in-reply-to:references
	; bh=hyqe2posptxGFEUx/w0s8w6PTUdTTRlbiuocE8opQIw=; b=PJw8yM6yz2juPpJqyKsrhBoC
	7+dmsdP+36MylIOYKIBWJ68NH+oVinaqsVvFjIlk9iclgzE/D4HwLQDBvu46HtG0AmpJ/p+EQWD+X
	8lCPyk+0OeP/WPTLaOuMW5mS2hx8NoJv1UYaceK38/XpDYy+XDXpGtXOWPmeSkg/voVf5bMU1kKIg
	BLGioKO+KQf+DHx9qWXQHeKWSXeStzWkNH4fnwJZqJGGZk428W3CGiQPr31AQcnMyXCOOXVLddf9d
	O/cIBKh+GtN5yY+Wh2enH12KkIUASGLkuN7rYyEMljWXjsjIUJ3x/+wx5QDMiSZ9BWWkS1ITrCJgE
	dQAKQSWteg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xb01z-0008I2-Br; Tue, 08 Dec 2026 13:35:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1xb01x-0008Hj-Tn
 for grub-devel@gnu.org; Tue, 08 Dec 2026 13:35:13 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1xb01u-0007Bi-8m
 for grub-devel@gnu.org; Tue, 08 Dec 2026 13:35:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796754908;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type;
 bh=jNCuLRk+mRLoIj6I188oSRsYSq/0lZM/ZMpy8/h/Q40=;
 b=iZx+ErQqegozRg1lW+vP4jfBGNrS9k8fvDnnf+yJhnU8DFz5EaIOd+N0F4O95pqCrNyD3n
 GOccqTw0oCovR1w07C9IthTAh0m8qQVByqf9r/9En7Z8dEZsk4ovRIUltmni9/RfTfgIjQ
 /RI9Kf7oNSYZFPqeSNouzP+DHcoXzNg=
X-MC-Rep: binary re
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-205-DOUT_gxYPVKg2IZzTDWhPA-1; Tue, 8 Dec 2026 18:33:33 +0000
X-MC-Unique: DOUT_gxYPVKg2IZzTDWhPA-1
X-Mimecast-MFC-AGG-ID: DOUT_gxYPVKg2IZzTDWhPA_1796754812
Received: by mail-lf1-f70.google.com with SMTP id
 2adb3069b0e04-5c33c880270so41068e87.1
 for <grub-devel@gnu.org>; Tue, 08 Dec 2026 10:33:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796754811; x=1797359611;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jNCuLRk+mRLoIj6I188oSRsYSq/0lZM/ZMpy8/h/Q40=;
 b=KCQr/bcNrUja7QuD4KX7B/SQJKy48J1M6kecDCDVM9yZNYApuIUfnq2kV/sosQ/qx+
 78gHER6RK9iMEHLw1KD8TWq3VTlu6hAfWCCoQQGDyGhA/Z5bWeHPQeor1cKMu7XlzavU
 O8AvuCd5uUzrlnIqL24jYDPn6uUbG/6utWzAj+jJNFRvgbgASQr0sovcjOhlVqtpVrcY
 MQLDmc9jjteRQfc6x3vcex3onGDRFZ8DVUMiZPvKPpr4iwjbgJWi/oqyNDeLUqq0/E2b
 yM0UBb1pQI1ryyDXRdSL41UL0C9bEAjByYxQSa2VxsZBUkIY511geCTa8Lj0oMsiF58r
 t/uw==
X-Gm-Message-State: AB4q+uE73o6qH/b8+4VDzz07v6tlXNZYz+nKoU/kXuVsk+p6tMa2u7Er
 M/2b/QPVWzuylkh1gnmY+HVJwPrkoT6eWW1mektAfmC3mK4v5pNmrVnx/hHsCxCrhVyRWBdpIvS
 AS4YbVktIJ/lKN59GLpnyA5gwPPeAgzZsHs/mQa7TMa5ovbbMUN02Ae7/y/JOXFLoTd+MH9bBn2
 U0gIOHuzZ/wAAkKRbhkAw4NQ7G/BIHU88tPrFqJg==
X-Gm-Gg: AZFdTZfw4zuejfHdXiSV1fGjw6wclsjmGgNsCT4JtjT3L0sNFSCl5mTE1kfUkqnqZIc
 BwAjDcW12yqANZOanL4i0o2mHTgMM00VFnd7NfgEic2p1z/oEW0GlPkhQcNKFvQ4NGVMN/qZLFu
 dYLxeKyOJ0SH50gMKDTTxBvTHi41a4LzW1l8zU/WTptj2I44eDxtzt1BdHlUW33yEbzgZAtpo4y
 Ftbc7g/JiQ98Bg9pMi2wHFn1/2VI7P/e5UWEXILGy7m
X-Received: by 2002:a05:6512:3d0c:b0:5c0:b5c:4052 with SMTP id
 2adb3069b0e04-5c3b4a70dcbmr54391e87.2.1796754811291; 
 Tue, 08 Dec 2026 10:33:31 -0800 (PST)
X-Received: by 2002:a05:6512:3d0c:b0:5c0:b5c:4052 with SMTP id
 2adb3069b0e04-5c3b4a70dcbmr54376e87.2.1796754810603; Tue, 08 Dec 2026
 10:33:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 19:33:19 +0100
X-Gm-Features: Aa3M54reXaSnZSUAX_LPdkfEzMywiEMGMAVjNSvsiQ-ciUz-CeLbB279JYCCTG8
Message-ID: <CA+tGYp7gf6t7hi9Mt=j5q-vQ20Bv+=6nE5uDp=PUrPtgyW9FXg@mail.gmail.com>
Subject: GRUB 2.18~rc1 release
To: The development of GNU GRUB <grub-devel@gnu.org>,
 grub-devel@lists.freedesktop.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: CbZ6Iwp3V-k2xaRKX2g3YEV8Rompuyh8WR8Uq3ehdIY_1796754812
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlewando@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: Marta Lewandowska via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Marta Lewandowska <mlewando@redhat.com>
Content-Type: multipart/mixed; boundary="===============6337775286391638515=="
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6337775286391638515==
Content-Type: multipart/alternative;
	boundary="0000000000003c202a0662239418"

--0000000000003c202a0662239418
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello everyone,

Today we are releasing GRUB 2.18~rc1 [1], which includes a bunch of fixes
for
security vulnerabilities and hardenings, as well as many other patches from
our active community. This release includes patches for 16 CVEs, detailed
below. Many thanks to the reporters for their investigative work,
responsible
disclosure, and patience: aniziki, Shubham Antil, Jeremy Erazo, Andrew
Hamilton,
Alex J., J=C3=A9r=C3=A9my Jean, Gavin John, =C3=96zg=C3=BCn K=C3=BCltekin, =
Omar Nazeer, Anyash
Prasad,
Shreenidhi Shedi, Yasuaki Torimaru, Dickson Wu.

As expected, many of these reports were AI-assisted, and we also used AI to
perform vulnerability assessments and patch effectiveness. Additionally, we
benefitted from a scan of Red Hat's downstream GRUB by AISLE Research. We
are
happy to take AI-assisted submissions, but ask for disclosure of the fact
that
AI was used, and of course that results are checked for relevance.

In the coming weeks, individual Linux distros will release their updates,
including some or most of the security patches. Please make sure to update
your versions of GRUB and shim to stay secure while booting.

As always, thank you to everyone who helped with the present release, and a
special thanks to those that helped with security issues not available in
the
main repository:
Marco Benatto, Red Hat
Andrew Hamilton
Josue Hernandez, Red Hat
Melissa Ing, Red Hat
Peter Jones, Red Hat
Rui Marques, Canonical
Artie Pool, Canonical
Pavel Valena, Red Hat

This first year of GRUB on freedesktop is quickly coming to a close, and so
we
also want to thank everyone who has made it so successful, including all th=
e
contributors, reviewers, and everyone who has given their time and energy t=
o
GRUB! :)

[1] https://gitlab.freedesktop.org/gnu-grub/grub/-/releases/grub-2.18-rc1

---

CVE-2026-13017
disk/luks2: bound key_size to GRUB_CRYPTODISK_MAX_KEYLEN
CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:L/A:H - 6.6

LUKS1 rejects keyBytes larger than GRUB_CRYPTODISK_MAX_KEYLEN before
AF_merge.
LUKS2 parsed JSON key_size / area.key_size without that check, so AF_merge
could write past candidate_key[128] during cryptomount. Reject non-positive
sizes and values above GRUB_CRYPTODISK_MAX_KEYLEN in luks2_parse_keyslot,
and
reject non-positive AF stripes.

Reported-by: AISLE Research
Reported-by: aniziki
Reported-by: Jeremy Erazo
Reported-by: Andrew Hamilton
Reported-by: =C3=96zg=C3=BCn K=C3=BCltekin, Wakefield
Reported-by: Omar Nazeer
-----------------------------------------------------------------------

CVE-2026-92728
net/dns: Prevent heap overflow in CNAME reparse handling
CVSS:3.1/AV:A/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:H - 8.1

Heap buffer write overflow in DNS A / AAAA record parsing: A packet with to=
o
many CNAME redirects can cause the A / AAAA record parsing to write outside
the buffer. grub_calloc(ancount, ...) allocates exactly ancount slots. The
goto
reparse on a CNAME redirect resets the loop index i to 0 but leaves
*data->naddresses unchanged. A crafted packet with multiple CNAME redirects
can therefore accumulate more than ancount A or AAAA records across passes,
writing past the end of the allocated array.

Reported-by: AISLE Research
Reported-by: aniziki
Reported-by: Shubham Antil, Octane Security
Reported-by: Andrew Hamilton
Reported-by: Yasuaki Torimaru
Reported-by: Dickson Wu, Certik
-----------------------------------------------------------------------

CVE-2026-103945
net/tcp: bound out-of-order segment retention and make sequence comparisons
wrap-aware
CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H - 5.9

Unbounded heap growth when a peer floods out-of-window or duplicate /
out-of-order segments during a TCP (e.g. HTTP) transfer, which previously
exhausted the pre-OS heap ('out of memory').

Reported-by: anziki
-----------------------------------------------------------------------

CVE-2026-112713
loader/arm64/xen: Fix integer overflow in allocation size
CVSS:3.1/AV:A/AC:H/PR:H/UI:N/S:C/C:H/I:H/A:N - 7.3

Heap Buffer Overflow in ARM64 Xen Loader via Integer Overflow: unchecked
size
arithmetic in the ARM64 Xen loader can wrap during EFI page allocation and
then
read a larger Xen image or module into the undersized buffer, causing
pre-boot
memory corruption.

Reported-by: AISLE Research
-----------------------------------------------------------------------

CVE-2026-112817
fs/hfsplus: Validate compressed chunk size to prevent heap overflow
CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:L/A:H - 6.6

Heap Buffer Overflow in HFS+ Compression Reader: out-of-bounds heap write
when
GRUB parses a crafted HFS+ compressed resource chunk whose on-disk size
exceeds
the fixed 64 KiB heap buffer used for reads.

Reported-by: AISLE Research
Reported-by: Alex J.
-----------------------------------------------------------------------

CVE-2026-113747
net/ip: Fix use-after-free write in IPv4 fragment reassembly
CVSS:3.1/AV:A/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:H - 5.9
Dangling `prev` Pointer in IPv4 Reassembly Can Cause Use-After-Free Write:
crafted fragmented IPv4 traffic can cause `grub_net_recv_ip4_packets()` to
retain a stale list-link pointer across fragment cleanup and later write
through it, corrupting reassembly state and likely causing a crash during
network boot.

Reported-by: AISLE Research
Reported-by: =C3=96zg=C3=BCn K=C3=BCltekin, Wakefield
-----------------------------------------------------------------------

CVE-2026-115872
disk/luks: Round the AF split-key buffer up to the sector size
CVSS:3.1/AV:P/AC:L/PR:N/UI:R/S:U/C:N/I:L/A:H - 4.9

Heap buffer overflow triggered by a crafted LUKS image, reachable from
untrusted on-disk input: The split-key buffer length is computed as a plain
C
multiplication of two on-disk values (keysize * stripes). Integer wraparoun=
d
produces a smaller-than-expected allocation, after which grub_disk_read and
grub_cryptodisk_decrypt write past the buffer end.

Reported-by: Andrew Hamilton
Reported-by: =C3=96zg=C3=BCn K=C3=BCltekin, Wakefield
Reported-by: Shreenidhi Shedi, VMware by Broadcom
-----------------------------------------------------------------------

CVE-2026-128418
fs/btrfs: Fix heap overflow reading a short inline extent
CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:H - 6.1

Heap Out-of-Bounds Read in Btrfs Inline Extent Handling: a crafted Btrfs
inline
extent can cause GRUB to read past the heap allocation that backs the exten=
t
item when the uncompressed inline-extent path is used.

Reported-by: AISLE Research
Reported-by: Andrew Hamilton
Reported-by: =C3=96zg=C3=BCn K=C3=BCltekin, Wakefield
Reported-by: Omar Nazeer
-----------------------------------------------------------------------

CVE-2026-128419
fs/zfs: Reject block pointers whose physical size exceeds the logical size
CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:L/A:H - 6.6

Heap buffer overflow in GRUB ZFS `zio_read()` when `psize > lsize`
(uncompressed non-embedded path): crafted ZFS block metadata can cause GRUB
to
allocate `lsize` bytes and then read `psize` bytes into that heap buffer
before
checksum verification, leading to memory corruption during boot-time
filesystem
parsing.

Reported-by: AISLE Research
Reported-by: Andrew Hamilton
Reported-by: Omar Nazeer
-----------------------------------------------------------------------

CVE-2026-128421
fs/zfs: Bound gang sub-block sizes against the outer block's psize
CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:L/A:H - 6.6

Heap Overflow in ZFS zio_read_gang component reading: crafted ZFS gang chil=
d
block pointers can make cumulative child reads exceed the parent heap
buffer,
causing an out-of-bounds heap write before the parent block checksum is
verified.

Reported-by: AISLE Research
Reported-by: Andrew Hamilton
Reported-by: Omar Nazeer
-----------------------------------------------------------------------

CVE-2026-128422
xz decoder state desync after a rejected block header
CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:C/C:H/I:H/A:H - 8.6

A chained vulnerability that uses the fact that xz assumes their temp buffe=
r
is always at least eight bytes and the fact that grub_xzio_read correctly
identifies a bad block but doesn't reset the decoder, leaving the decoder
with
its temp buffer 4 bytes smaller than expected. If grub_xzio_read is called
enough times that when s->temp.size -=3D 4; is hit, s->temp.size < 4, we ge=
t
an
underflow and s->temp.size becomes ~the maximum value of size_t. All of thi=
s
can be used to overwrite xz_dec_lzma2 dict and grub_file file, which overla=
p
in heap memory and control file.

Reported-by: Gavin John (Pandapip1)
-----------------------------------------------------------------------

CVE-2026-136524
dyncmd: unlink bug enables code execution under Secure Boot
CVSS:3.1/AV:L/AC:L/PR:H/UI:N/S:C/C:H/I:H/A:H - 8.2

An error in the way Grub handles the linked list of registered commands:
read_command_list() removes DYNCMD entries by updating only the forward lin=
k
but does not repair the successor's pointer-to-pointer prev field. An
attacker
can place a DYNCMD immediately before an embedded command, reload
command.lst,
and leave that command's prev pointing into freed memory.

Reported-by: J=C3=A9r=C3=A9my Jean, ANSSI
-----------------------------------------------------------------------

CVE-2026-136678
xfs: directory bounds bug enables code execution under Secure Boot
CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:C/C:H/I:H/A:H - 7.5

In grub_xfs_iterate_dir() leaf_count, leaf_stale, and the free-space skip
are
all read from the disk, without any checks. On x86-64, leaf_count=3DUINT32_=
MAX
makes the pointer subtraction wrap to a numerically high address.
leaf_stale=3DUINT32_MAX-2 still leaves entries equal to two. The loop and
filename check therefore accept a used entry placed beyond the 4096-byte
allocation, after which filename[len] writes a controlled zero byte to
another
heap object.

Reported-by: J=C3=A9r=C3=A9my Jean, ANSSI
-----------------------------------------------------------------------

CVE-2026-138620
video_fb: gfxmenu theme viewport wrap causes GOP OOB write
CVSS:3.1/AV:L/AC:L/PR:H/UI:N/S:C/C:H/I:H/A:H - 8.2

A framebuffer OOB write reachable from an external gfxmenu theme under
Secure
Boot: An attacker with write access to unsigned GRUB theme assets can set a
nested box child width or height to -1. The box layout stores that signed
value
in an unsigned rectangle. grub_video_fb_set_viewport() then clamps it with
x + width or y + height, which wraps and leaves the viewport size as
UINT_MAX.
A circular progress widget can then use that viewport to draw past the GOP
shadow framebuffer.

Reported-by: =C3=96zg=C3=BCn K=C3=BCltekin, Wakefield
Reported-by: J=C3=A9r=C3=A9my Jean, ANSSI
-----------------------------------------------------------------------

CVE-2026-138623
fs/zfs: Fix heap overflows in fzap_iterate()
CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H - 7.8

Two heap buffer overflows in fzap_iterate() that a crafted ZFS pool can
trigger
during directory iteration: fzap_iterate() mixed endian-converted and raw
on-disk lengths when sizing and filling buffers:
Name terminator: the terminating zero was written using the raw
le_name_length,
while the buffer was sized from the converted value. On a pool of the
opposite
endianness, this writes a zero byte up to ~64 KiB past the buffer.
Value buffer: the allocation uses the length product truncated to 16 bits,
but
the copy uses the full product. A crafted ZAP leaf entry can overflow the
heap
with up to ~16 MB of attacker-chosen data.
Both are reachable from attacker-controlled pool metadata before any kernel
is
loaded, for example in an attacker-supplied-filesystem.

Reported-by: Andrew Hamilton
Reported-by: Omar Nazeer
-----------------------------------------------------------------------

CVE-2026-138643
fs/btrfs: Bound tree traversal against crafted images
CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:U/C:N/I:L/A:H - 4.7

The btrfs reader trusts several counts and pointers taken straight from
on-disk
metadata, and GRUB verifies no checksums, so a tiny crafted image can drive
effectively unbounded work. The fuzzer hit multiple libFuzzer timeouts (and
a
potential out-of-bounds write) this way. Add the missing invariants, all of
which hold for any valid filesystem

Reported-by: Andrew Hamilton
-----------------------------------------------------------------------


Signed,
Your GRUB maintainers
Alex, Leo, Sudhakar, Vladimir & Marta

--0000000000003c202a0662239418
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello everyone,<br><br>Today we are releasing GRUB 2.18~rc=
1 [1], which includes a bunch of fixes for<br>security vulnerabilities and =
hardenings, as well as many other patches from<br>our active community. Thi=
s release includes patches for 16 CVEs, detailed<br>below. Many thanks to t=
he reporters for their investigative work, responsible<br>disclosure, and p=
atience: aniziki, Shubham Antil, Jeremy Erazo, Andrew Hamilton,<br>Alex J.,=
 J=C3=A9r=C3=A9my Jean, Gavin John, =C3=96zg=C3=BCn K=C3=BCltekin, Omar Naz=
eer, Anyash Prasad,<br>Shreenidhi Shedi, Yasuaki Torimaru, Dickson Wu.<br><=
br>As expected, many of these reports were AI-assisted, and we also used AI=
 to<br>perform vulnerability assessments and patch effectiveness. Additiona=
lly, we<br>benefitted from a scan of Red Hat&#39;s downstream GRUB by AISLE=
 Research. We are<br>happy to take AI-assisted submissions, but ask for dis=
closure of the fact that<br>AI was used, and of course that results are che=
cked for relevance.<br><br>In the coming weeks, individual Linux distros wi=
ll release their updates,<br>including some or most of the security patches=
. Please make sure to update<br>your versions of GRUB and shim to stay secu=
re while booting.<br><br>As always, thank you to everyone who helped with t=
he present release, and a<br>special thanks to those that helped with secur=
ity issues not available in the<br>main repository:<br>Marco Benatto, Red H=
at<br>Andrew Hamilton<br>Josue Hernandez, Red Hat<br>Melissa Ing, Red Hat<b=
r>Peter Jones, Red Hat<br>Rui Marques, Canonical<br>Artie Pool, Canonical<b=
r>Pavel Valena, Red Hat<br><br>This first year of GRUB on freedesktop is qu=
ickly coming to a close, and so we<br>also want to thank everyone who has m=
ade it so successful, including all the<br>contributors, reviewers, and eve=
ryone who has given their time and energy to<br>GRUB! :)<br><br>[1] <a href=
=3D"https://gitlab.freedesktop.org/gnu-grub/grub/-/releases/grub-2.18-rc1">=
https://gitlab.freedesktop.org/gnu-grub/grub/-/releases/grub-2.18-rc1</a><b=
r><br>---<br><br>CVE-2026-13017<br>disk/luks2: bound key_size to GRUB_CRYPT=
ODISK_MAX_KEYLEN<br>CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:L/A:H - 6.6<br><=
br>LUKS1 rejects keyBytes larger than GRUB_CRYPTODISK_MAX_KEYLEN before AF_=
merge.<br>LUKS2 parsed JSON key_size / area.key_size without that check, so=
 AF_merge<br>could write past candidate_key[128] during cryptomount. Reject=
 non-positive<br>sizes and values above GRUB_CRYPTODISK_MAX_KEYLEN in luks2=
_parse_keyslot, and<br>reject non-positive AF stripes.<br><br>Reported-by: =
AISLE Research<br>Reported-by: aniziki<br>Reported-by: Jeremy Erazo<br>Repo=
rted-by: Andrew Hamilton<br>Reported-by: =C3=96zg=C3=BCn K=C3=BCltekin, Wak=
efield<br>Reported-by: Omar Nazeer<br>-------------------------------------=
---------------------------------- <br><br>CVE-2026-92728<br>net/dns: Preve=
nt heap overflow in CNAME reparse handling<br>CVSS:3.1/AV:A/AC:L/PR:N/UI:N/=
S:U/C:N/I:H/A:H - 8.1<br><br>Heap buffer write overflow in DNS A / AAAA rec=
ord parsing: A packet with too<br>many CNAME redirects can cause the A / AA=
AA record parsing to write outside<br>the buffer. grub_calloc(ancount, ...)=
 allocates exactly ancount slots. The goto<br>reparse on a CNAME redirect r=
esets the loop index i to 0 but leaves<br>*data-&gt;naddresses unchanged. A=
 crafted packet with multiple CNAME redirects<br>can therefore accumulate m=
ore than ancount A or AAAA records across passes,<br>writing past the end o=
f the allocated array.<br><br>Reported-by: AISLE Research<br>Reported-by: a=
niziki<br>Reported-by: Shubham Antil, Octane Security<br>Reported-by: Andre=
w Hamilton<br>Reported-by: Yasuaki Torimaru<br>Reported-by: Dickson Wu, Cer=
tik<br>--------------------------------------------------------------------=
---<br><br>CVE-2026-103945<br>net/tcp: bound out-of-order segment retention=
 and make sequence comparisons wrap-aware<br>CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S=
:U/C:N/I:N/A:H - 5.9<br><br>Unbounded heap growth when a peer floods out-of=
-window or duplicate /<br>out-of-order segments during a TCP (e.g. HTTP) tr=
ansfer, which previously<br>exhausted the pre-OS heap (&#39;out of memory&#=
39;).<br><br>Reported-by: anziki<br>---------------------------------------=
--------------------------------<br><br>CVE-2026-112713<br>loader/arm64/xen=
: Fix integer overflow in allocation size<br>CVSS:3.1/AV:A/AC:H/PR:H/UI:N/S=
:C/C:H/I:H/A:N - 7.3<br><br>Heap Buffer Overflow in ARM64 Xen Loader via In=
teger Overflow: unchecked size<br>arithmetic in the ARM64 Xen loader can wr=
ap during EFI page allocation and then<br>read a larger Xen image or module=
 into the undersized buffer, causing pre-boot<br>memory corruption.<br><br>=
Reported-by: AISLE Research<br>--------------------------------------------=
---------------------------<br><br>CVE-2026-112817<br>fs/hfsplus: Validate =
compressed chunk size to prevent heap overflow<br>CVSS:3.1/AV:L/AC:L/PR:N/U=
I:R/S:U/C:L/I:L/A:H - 6.6<br><br>Heap Buffer Overflow in HFS+ Compression R=
eader: out-of-bounds heap write when<br>GRUB parses a crafted HFS+ compress=
ed resource chunk whose on-disk size exceeds<br>the fixed 64 KiB heap buffe=
r used for reads.<br><br>Reported-by: AISLE Research<br>Reported-by: Alex J=
.<br>----------------------------------------------------------------------=
-<br><br>CVE-2026-113747<br>net/ip: Fix use-after-free write in IPv4 fragme=
nt reassembly<br>CVSS:3.1/AV:A/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:H - 5.9<br>Dang=
ling `prev` Pointer in IPv4 Reassembly Can Cause Use-After-Free Write:<br>c=
rafted fragmented IPv4 traffic can cause `grub_net_recv_ip4_packets()` to<b=
r>retain a stale list-link pointer across fragment cleanup and later write<=
br>through it, corrupting reassembly state and likely causing a crash durin=
g<br>network boot.<br><br>Reported-by: AISLE Research<br>Reported-by: =C3=
=96zg=C3=BCn K=C3=BCltekin, Wakefield<br>----------------------------------=
-------------------------------------<br><br>CVE-2026-115872<br>disk/luks: =
Round the AF split-key buffer up to the sector size<br>CVSS:3.1/AV:P/AC:L/P=
R:N/UI:R/S:U/C:N/I:L/A:H - 4.9<br><br>Heap buffer overflow triggered by a c=
rafted LUKS image, reachable from<br>untrusted on-disk input: The split-key=
 buffer length is computed as a plain C<br>multiplication of two on-disk va=
lues (keysize * stripes). Integer wraparound<br>produces a smaller-than-exp=
ected allocation, after which grub_disk_read and<br>grub_cryptodisk_decrypt=
 write past the buffer end.<br><br>Reported-by: Andrew Hamilton<br>Reported=
-by: =C3=96zg=C3=BCn K=C3=BCltekin, Wakefield<br>Reported-by: Shreenidhi Sh=
edi, VMware by Broadcom<br>------------------------------------------------=
-----------------------<br><br>CVE-2026-128418<br>fs/btrfs: Fix heap overfl=
ow reading a short inline extent<br>CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:=
N/A:H - 6.1<br><br>Heap Out-of-Bounds Read in Btrfs Inline Extent Handling:=
 a crafted Btrfs inline<br>extent can cause GRUB to read past the heap allo=
cation that backs the extent<br>item when the uncompressed inline-extent pa=
th is used.<br><br>Reported-by: AISLE Research<br>Reported-by: Andrew Hamil=
ton<br>Reported-by: =C3=96zg=C3=BCn K=C3=BCltekin, Wakefield<br>Reported-by=
: Omar Nazeer<br>----------------------------------------------------------=
-------------<br><br>CVE-2026-128419<br>fs/zfs: Reject block pointers whose=
 physical size exceeds the logical size<br>CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U=
/C:L/I:L/A:H - 6.6<br><br>Heap buffer overflow in GRUB ZFS `zio_read()` whe=
n `psize &gt; lsize`<br>(uncompressed non-embedded path): crafted ZFS block=
 metadata can cause GRUB to<br>allocate `lsize` bytes and then read `psize`=
 bytes into that heap buffer before<br>checksum verification, leading to me=
mory corruption during boot-time filesystem<br>parsing.<br><br>Reported-by:=
 AISLE Research<br>Reported-by: Andrew Hamilton<br>Reported-by: Omar Nazeer=
<br>-----------------------------------------------------------------------=
<br><br>CVE-2026-128421<br>fs/zfs: Bound gang sub-block sizes against the o=
uter block&#39;s psize<br>CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:L/A:H - 6.=
6<br><br>Heap Overflow in ZFS zio_read_gang component reading: crafted ZFS =
gang child<br>block pointers can make cumulative child reads exceed the par=
ent heap buffer,<br>causing an out-of-bounds heap write before the parent b=
lock checksum is<br>verified.<br><br>Reported-by: AISLE Research<br>Reporte=
d-by: Andrew Hamilton<br>Reported-by: Omar Nazeer<br>----------------------=
-------------------------------------------------<br><br>CVE-2026-128422<br=
>xz decoder state desync after a rejected block header<br>CVSS:3.1/AV:L/AC:=
L/PR:N/UI:R/S:C/C:H/I:H/A:H - 8.6<br><br>A chained vulnerability that uses =
the fact that xz assumes their temp buffer<br>is always at least eight byte=
s and the fact that grub_xzio_read correctly<br>identifies a bad block but =
doesn&#39;t reset the decoder, leaving the decoder with<br>its temp buffer =
4 bytes smaller than expected. If grub_xzio_read is called<br>enough times =
that when s-&gt;temp.size -=3D 4; is hit, s-&gt;temp.size &lt; 4, we get an=
<br>underflow and s-&gt;temp.size becomes ~the maximum value of size_t. All=
 of this<br>can be used to overwrite xz_dec_lzma2 dict and grub_file file, =
which overlap<br>in heap memory and control file.<br><br>Reported-by: Gavin=
 John (Pandapip1)<br>------------------------------------------------------=
-----------------<br><br>CVE-2026-136524<br>dyncmd: unlink bug enables code=
 execution under Secure Boot<br>CVSS:3.1/AV:L/AC:L/PR:H/UI:N/S:C/C:H/I:H/A:=
H - 8.2<br><br>An error in the way Grub handles the linked list of register=
ed commands:<br>read_command_list() removes DYNCMD entries by updating only=
 the forward link<br>but does not repair the successor&#39;s pointer-to-poi=
nter prev field. An attacker<br>can place a DYNCMD immediately before an em=
bedded command, reload command.lst,<br>and leave that command&#39;s prev po=
inting into freed memory.<br><br>Reported-by: J=C3=A9r=C3=A9my Jean, ANSSI<=
br>-----------------------------------------------------------------------<=
br><br>CVE-2026-136678<br>xfs: directory bounds bug enables code execution =
under Secure Boot<br>CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:C/C:H/I:H/A:H - 7.5<br>=
<br>In grub_xfs_iterate_dir() leaf_count, leaf_stale, and the free-space sk=
ip are<br>all read from the disk, without any checks. On x86-64, leaf_count=
=3DUINT32_MAX<br>makes the pointer subtraction wrap to a numerically high a=
ddress.<br>leaf_stale=3DUINT32_MAX-2 still leaves entries equal to two. The=
 loop and<br>filename check therefore accept a used entry placed beyond the=
 4096-byte<br>allocation, after which filename[len] writes a controlled zer=
o byte to another<br>heap object.<br><br>Reported-by: J=C3=A9r=C3=A9my Jean=
, ANSSI<br>----------------------------------------------------------------=
-------<br><br>CVE-2026-138620<br>video_fb: gfxmenu theme viewport wrap cau=
ses GOP OOB write<br>CVSS:3.1/AV:L/AC:L/PR:H/UI:N/S:C/C:H/I:H/A:H - 8.2<br>=
<br>A framebuffer OOB write reachable from an external gfxmenu theme under =
Secure<br>Boot: An attacker with write access to unsigned GRUB theme assets=
 can set a<br>nested box child width or height to -1. The box layout stores=
 that signed value<br>in an unsigned rectangle. grub_video_fb_set_viewport(=
) then clamps it with<br>x + width or y + height, which wraps and leaves th=
e viewport size as UINT_MAX.<br>A circular progress widget can then use tha=
t viewport to draw past the GOP<br>shadow framebuffer.<br><br>Reported-by: =
=C3=96zg=C3=BCn K=C3=BCltekin, Wakefield<br>Reported-by: J=C3=A9r=C3=A9my J=
ean, ANSSI<br>-------------------------------------------------------------=
----------<br><br>CVE-2026-138623<br>fs/zfs: Fix heap overflows in fzap_ite=
rate()<br>CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H - 7.8<br><br>Two hea=
p buffer overflows in fzap_iterate() that a crafted ZFS pool can trigger<br=
>during directory iteration: fzap_iterate() mixed endian-converted and raw<=
br>on-disk lengths when sizing and filling buffers:<br>Name terminator: the=
 terminating zero was written using the raw le_name_length,<br>while the bu=
ffer was sized from the converted value. On a pool of the opposite<br>endia=
nness, this writes a zero byte up to ~64 KiB past the buffer.<br>Value buff=
er: the allocation uses the length product truncated to 16 bits, but<br>the=
 copy uses the full product. A crafted ZAP leaf entry can overflow the heap=
<br>with up to ~16 MB of attacker-chosen data.<br>Both are reachable from a=
ttacker-controlled pool metadata before any kernel is<br>loaded, for exampl=
e in an attacker-supplied-filesystem.<br><br>Reported-by: Andrew Hamilton<b=
r>Reported-by: Omar Nazeer<br>---------------------------------------------=
--------------------------<br><br>CVE-2026-138643<br>fs/btrfs: Bound tree t=
raversal against crafted images<br>CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:U/C:N/I:L=
/A:H - 4.7<br><br>The btrfs reader trusts several counts and pointers taken=
 straight from on-disk<br>metadata, and GRUB verifies no checksums, so a ti=
ny crafted image can drive<br>effectively unbounded work. The fuzzer hit mu=
ltiple libFuzzer timeouts (and a<br>potential out-of-bounds write) this way=
. Add the missing invariants, all of<br>which hold for any valid filesystem=
<br><br>Reported-by: Andrew Hamilton<br>-----------------------------------=
------------------------------------<br><div><br></div><div><br></div><div>=
Signed,</div><div>Your GRUB maintainers</div>Alex, Leo, Sudhakar, Vladimir =
&amp; Marta</div>

--0000000000003c202a0662239418--



--===============6337775286391638515==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6337775286391638515==--


