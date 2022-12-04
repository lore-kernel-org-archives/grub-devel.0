Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p1pHs-0000vz-Ik
	for mharc-grub-devel@gnu.org; Sun, 04 Dec 2022 08:44:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1p1pHp-0000vR-O3
 for grub-devel@gnu.org; Sun, 04 Dec 2022 08:44:05 -0500
Received: from mail-4018.proton.ch ([185.70.40.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1p1pHl-0005HE-G7
 for grub-devel@gnu.org; Sun, 04 Dec 2022 08:44:05 -0500
Date: Sun, 04 Dec 2022 13:43:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1670161436; x=1670420636;
 bh=q2vhBokMoeRIQV04akPDs9GvcuIkN9SaHZUn93ZlM6w=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=PgySVr996vkcrF213qRZI4PPLUniAX0Le0ilz0ojlFttaRyaCBDBhEJaCkm/q6E//
 Hr8tTYOqTkT66537yTZsPGfqnqPIJnEybhsUCuP8Jdw/po3cvo/nKVr/FN6DpzVu0u
 2A3xUW7dyhtM7o6kffcWdMuhwZXQR6Q7EY3dwHW8h4dAti+wRHx1zJUPWr+LZvufi8
 RpQvdEtz2ysSlKGQ7860oleBtpYEfjUGcZgpkWzWlNcZGMft7pXP6NHOLIhO5JzJiD
 GPq2xHsFNu+Tp2fSscujVfhi4rt8yan1CqJzVcqpS3M4oFKNcz2xHcXIdV0DEImaDL
 dhEmXCcK189Ug==
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Cc: "dkiper@net-space.pl" <dkiper@net-space.pl>,
 "development@efficientek.com" <development@efficientek.com>
Subject: Re: [PATCH] Fix integer overflow at left shift expression
Message-ID: <6IokjK803nUTTlxeTMjHkjgx3ghGXqAtyPswslsr9bEw5pBm6zJu1QsQEo_kcWc5uUy6s3mZ5Lt4E-r1i-ZFCopA78l2zXKKW8UNZnpgj3I=@fomin.one>
In-Reply-To: <OZwDXq_di-WnejPzEu4N0fr216ZgKRGLAJo53Gwa3EXydgHptvSvTrAVQPYD1aysS4G1L8xrOVmTw-eX9UduMKTDFAeIR0Fhz0lbEnKyAJs=@fomin.one>
References: <OZwDXq_di-WnejPzEu4N0fr216ZgKRGLAJo53Gwa3EXydgHptvSvTrAVQPYD1aysS4G1L8xrOVmTw-eX9UduMKTDFAeIR0Fhz0lbEnKyAJs=@fomin.one>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.18; envelope-from=maxim@fomin.one;
 helo=mail-4018.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Sun, 04 Dec 2022 13:44:05 -0000

------- Original Message -------
On Sunday, December 4th, 2022 at 1:06 PM, Maxim Fomin <maxim@fomin.one> wro=
te:
>=20
> From db82faafba5e7eccd9fd6c0b7314f7322c1aecbd Mon Sep 17 00:00:00 2001
> From: Maxim Fomin maxim@fomin.one
>=20
> Date: Sun, 4 Dec 2022 12:05:34 +0000
> Subject: [PATCH] Fix integer overflow at left shift expression.
>=20
> In case of large partitions (>1TiB) left shift
>=20
> with signed int GRUB_DISK_SECTOR_BITS macro may
> cause integer overflow which results in wrong
> partition size.
> ---
> grub-core/kern/fs.c | 4 ++--
> 1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/grub-core/kern/fs.c b/grub-core/kern/fs.c
> index b9508296d..c196f2bf1 100644
> --- a/grub-core/kern/fs.c
> +++ b/grub-core/kern/fs.c
> @@ -130,7 +130,7 @@ grub_fs_probe (grub_device_t device)
> struct grub_fs_block
> {
> grub_disk_addr_t offset;
> - unsigned long length;
> + grub_disk_addr_t length;
> };
>=20
> static grub_err_t
> @@ -195,7 +195,7 @@ grub_fs_blocklist_open (grub_file_t file, const char =
*name)
> goto fail;
> }
>=20
> - file->size +=3D (blocks[i].length << GRUB_DISK_SECTOR_BITS);
>=20
> + file->size +=3D (blocks[i].length << (grub_disk_addr_t) GRUB_DISK_SECTO=
R_BITS);
>=20
> p++;
> }
>=20
> --
> 2.38.1
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

Some comments. This issue was found during work on plainmount
patch. Previously I tested patch on i386-pc platform only
partially because 'loopback name (disk,part)offset+' command
was giving wrong partition sizes. These partition sizes looked
like there is UINT truncation happening when I boot from my 2
TB drive. I considered this as a BIOS bug because there are
other bugs with this laptop (not related to GRUB).

Recently I discovered that exactly the same bug occurs booting
postUEFI laptop in i386-pc mode on the same 2TB drive. Loopback
module sets size from 'dev->file->size' (loopback.c:166) which
is set in file.c:111 by calling '(file->fs->fs_open) (file, file_name)'
which is blocklist callback (fs.c:137). The root of the bug
is that the expression 'blocks[i].length << GRUB_DISK_SECTOR_BITS'
yields low value in i386-pc mode and correct value in x86_64-efi mode.


Best regards,
Maxim Fomin

