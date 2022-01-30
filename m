Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nEG5e-00037k-MK
	for mharc-grub-devel@gnu.org; Sun, 30 Jan 2022 14:42:22 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42922)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1nEG5Y-00035u-Pp
 for grub-devel@gnu.org; Sun, 30 Jan 2022 14:42:20 -0500
Received: from mail-4317.proton.ch ([185.70.43.17]:50161)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1nEG5U-0002gR-GC
 for grub-devel@gnu.org; Sun, 30 Jan 2022 14:42:15 -0500
Date: Sun, 30 Jan 2022 19:41:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1643571669;
 bh=zbZ3Me/UGD8LqZMII6n4ihauaxDHmBAp4A5bBHMM4gM=;
 h=Date:To:From:Reply-To:Subject:Message-ID:From:To:Cc;
 b=h7SrifnfE9Hw8JITVeijYFgcHv8vIgdk4i1d8DNgJcPcY24EzI6Nc4LvMD4KEvBiL
 ciJl9Wp4lNurSOJtpTSspZG0XiLbWa/oBM2UVRYwS90k4DV7siFPkxr1paOGztJ35h
 mbU2SpMils3cvTp+h0blPXrR2zd4mlDPnEdqRsbRAML48lV1lH63UksIq8JtJ9TyPu
 l3GJVw4bwG0lC3QimNsonDVxc4LqCxKrs/655WkDVeylB5LyYdlvRgGC/3Fck6G/I+
 DR7dFtJcUvmf076IQXNfXn89H/nIoWrUJ4etC5PEKPGT55UK/Imj3teaW965DQ4US0
 S+hhUGnDOUV6w==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Reply-To: Maxim Fomin <maxim@fomin.one>
Subject: [PATCH 2/2] plainmount: Document new command syntax and options.
Message-ID: <yLrbbNh3MfTiaLPQAyH4mp0ECxc4d1_LgKVz8DFRqzadsPlvbnJdJ2hTQerVplZQLNN0kXWfNbnwN8M5p57nnE5dP7VU2zd3eBPo9hKs8qY=@fomin.one>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.17; envelope-from=maxim@fomin.one;
 helo=mail-4317.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sun, 30 Jan 2022 19:42:21 -0000

---
 docs/grub.texi | 52 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/docs/grub.texi b/docs/grub.texi
index a72d73ce3..6ce280389 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4031,6 +4031,7 @@ you forget a command, you can run the command @comman=
d{help}
 * parttool::                    Modify partition table entries
 * password::                    Set a clear-text password
 * password_pbkdf2::             Set a hashed password
+* plainmount::                  Open device encrypted in plain mode.
 * play::                        Play a tune
 * probe::                       Retrieve device info
 * rdmsr::                       Read values from model-specific registers
@@ -4323,6 +4324,9 @@ function is supported, as Argon2 is not yet supported=
.

 Also, note that, unlike filesystem UUIDs, UUIDs for encrypted devices must=
 be
 specified without dash separators.
+
+Support for plain encryption mode (plain dm-crypt) is provided via separat=
e
+plainmount command.
 @end deffn

 @node cutmem
@@ -4889,6 +4893,54 @@ to generate password hashes.  @xref{Security}.
 @end deffn


+@node plainmount
+@subsection plainmount
+
+@deffn Command plainmount device [@option{-h} hash] [@option{-c} cipher] [=
@option{-s} key size] [@option{-o} offset] [@option{-z} disk sector size] [=
@option{-d} keyfile] [@option{-O} keyfile offset] [@option{-l} keyfile size=
]
+
+Setup access to encrypted in plain mode device. Arguments @var{device} and
+@var{keyfile} can be real device names (like hd0,gpt1) or UUIDs. Note, onl=
y
+GPT partition unique UUIDs (different from type UUID) are supported. Unlik=
e
+cryptomount syntax, plainmount accepts UUIDs with dash separators. Keyfile
+can be a regular file or some device block (segment). The length of the ke=
y
+from either keyfile or device block is limited by @option{-O} (offset of
+block from device start) and @option{-l} (key length) options and cannot b=
e
+larger than cryptomount limit (currently 128 bytes). Attempts to use longe=
r
+key (for example, specifying large file or device without option @option{-=
l}
+option) will result in error.
+
+If option @option{-d} is not given, then password is requested interactive=
ly
+(only one attempt is given) and options @option{-O} and @option {-l} are
+ignored. Provided password is hashed with hash specified by option @option=
{-h}.
+If keyfile or device block is provided, hash option is ignored.
+
+Options @option{-c}, @option{-h} and @option{-s} have default values
+aes-cbc-essiv:sha256, ripemd160 and 256 bits respectively. In general, any
+plainmount error (not related to failure to find specified disk and keyfil=
e) is
+caused by mismatch between version of key size and cipher or hash.
+
+Option @option{-z} determines encrypted disk block size and can be 512 (de=
fault)
+or 1024, 2048, 4096. Disk sector size in plain mode is set at encryption
+time. Attempt to decrypt already created device with diffferent sector siz=
e will
+result in error.
+
+Options @option{-o} and @option{-O} must be specified as 512 byte blocks,
+irrespective of whether underlying encrypted disk has 4096 byte sectors. T=
hese
+options are used only to specify the length of the offset and do not impac=
t
+@option{-z} option.
+
+Options @option{-s} and @option{-l} must be specified in bits.
+
+Note, all these arguments (cipher, hash, key size, disk offset and disk se=
ctor
+size) must match those which were used to setup encrypted device in plain =
mode.
+If any of options does not match those used during initial encryption, pla=
inmount
+will return garbage data and GRUB will report that filesystem of opened di=
sk is
+unknown. Decrypted disks are named as (cryptoX) and have linear numeration=
 with
+other decrypted devices opened by cryptodisk. If encrypted disk hosts some=
 high
+level abstraction (like LVM2 or MDRAID) it will be created under separate =
name.
+@end deffn
+
+
 @node play
 @subsection play

--
2.35.1





