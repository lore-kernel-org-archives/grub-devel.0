Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p7AQM-0006uD-GS
	for mharc-grub-devel@gnu.org; Mon, 19 Dec 2022 02:18:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1p7AQL-0006tU-0W
 for grub-devel@gnu.org; Mon, 19 Dec 2022 02:18:57 -0500
Received: from mail-40136.proton.ch ([185.70.40.136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1p7AQH-0001b3-69
 for grub-devel@gnu.org; Mon, 19 Dec 2022 02:18:56 -0500
Date: Mon, 19 Dec 2022 07:18:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1671434322; x=1671693522;
 bh=2mXJSek3UsM18RaWs9eYuhhWzvL3uSCgOYbSWwQiWTg=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=lSsSKEK4CCHPG7dYMynI3t8qqtVfhtnEPwM6pCKzyFWjSEdWr6kp4WeaWklaTVCPJ
 sFK+dwTmluGW8CzHBeXJIdSDYx328mjd7j1NsP8Y7Gvk6NRgCVddgvhen60ImZzycQ
 m9bGbbog6xPS834dWoChEAsdM3POnjjafGS/4PlF04Zwu64Yva8+mfip03T7em1cr8
 +kAuNeUh2sCFSPfc+IaGbnQCfqgz7lYqtCfKUSkeR0JPdC94wQZwmzAW3473H+wJVK
 IbKY8moINFlIWx6OLUY+WpQ72HdKf2U8g8/MIgVHQuWjWRJEiXVtdXfqW8qZJyN+eY
 Z3sm65+TAywTw==
To: development@efficientek.com
From: Maxim Fomin <maxim@fomin.one>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
 "dkiper@net-space.pl" <dkiper@net-space.pl>
Subject: Re: [PATCH v2 1/1] Fix integer overflow at left shift expression on
 i386-pc platform
Message-ID: <iLJ7H3mlUSueL6Ygj6q-3MHkhuq44mgASl1wKsy-5GCXqybRellgvLEBuNQETGleaykQO2uSxxH__A5HNzRs6ATpGN4M3CxVnW5ZrwsEca8=@fomin.one>
In-Reply-To: <20221218132530.71a24fad@crass-HP-ZBook-15-G2>
References: <X8zOMivD1Lu4eG--wer4d4Kg58P78Bj-lewznTQZgHhb2X9GXcS0ixXyoc06bBvN7JVF-a2nG610xTol8nvkKRX2tJxaKuzsbGl3ixe6hf8=@fomin.one>
 <20221218132530.71a24fad@crass-HP-ZBook-15-G2>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.136; envelope-from=maxim@fomin.one;
 helo=mail-40136.proton.ch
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
X-List-Received-Date: Mon, 19 Dec 2022 07:18:57 -0000

------- Original Message -------
On Sunday, December 18th, 2022 at 7:25 PM, Glenn Washburn <development@effi=
cientek.com> wrote:
>=20
> On Sat, 17 Dec 2022 18:22:35 +0000
> Maxim Fomin maxim@fomin.one wrote:
>=20
> > From 5db28aa0cb98e906adc7cb735bfa1979ce32c228 Mon Sep 17 00:00:00 2001
> > From: Maxim Fomin maxim@fomin.one
> > Date: Sat, 17 Dec 2022 18:11:34 +0000
> > Subject: [PATCH v2 1/1] Fix integer overflow at left shift expression
> > on i386-pc platform.
> >=20
> > In case of large partitions (>1TiB) left shift
> > expression with unsigned 'length' object and
> > signed GRUB_DISK_SECTOR_BITS macro may cause
> > integer overflow making calculated partition
> > size less than true value. This issue is fixed
> > by increasing the size of 'length' integer type
> > and casting GRUB_DISK_SECTOR_BITS to unsigned
> > type prior to shift expression.
> >=20
> > Signed-off-by: Maxim Fomin maxim@fomin.one
> > ---
> > grub-core/kern/fs.c | 4 ++--
> > 1 file changed, 2 insertions(+), 2 deletions(-)
> >=20
> > diff --git a/grub-core/kern/fs.c b/grub-core/kern/fs.c
> > index b9508296d..c196f2bf1 100644
> > --- a/grub-core/kern/fs.c
> > +++ b/grub-core/kern/fs.c
> > @@ -130,7 +130,7 @@ grub_fs_probe (grub_device_t device)
> > struct grub_fs_block
> > {
> > grub_disk_addr_t offset;
> > - unsigned long length;
> > + grub_disk_addr_t length;
> > };
> >=20
> > static grub_err_t
> > @@ -195,7 +195,7 @@ grub_fs_blocklist_open (grub_file_t file, const
> > char *name) goto fail;
> > }
> >=20
> > - file->size +=3D (blocks[i].length << GRUB_DISK_SECTOR_BITS);
> > + file->size +=3D (blocks[i].length << (grub_disk_addr_t)
> > GRUB_DISK_SECTOR_BITS);
>=20
>=20
> I don't know if you saw my response to your V1 patch. I won't repeat
> everything here, but suffice to say I think this is unnecessary and it
> would be ridiculous if it were necessary. And I don't think it does
> what you think it does.
>=20
> In the C99 spec[1] section 6.5.7, it says "The type of the result is
> that of the promoted left operand", which you've just made sure is a
> 64-bit integer in the first change. Also there you'll see that integer
> promotions happen for the left and right operands individually. So
> this cast doesn't affect the left-hand side. This change really only
> does anything if GRUB_DISK_SECTOR_BITS is a negative value. And if
> that's the case we've got bigger problems.
>=20
> > p++;
> > }
>=20
>=20
> Glenn
>=20
> [1] https://www.open-std.org/jtc1/sc22/WG14/www/docs/n1256.pdf

Yes, I saw your response questioning whether cast is necessary. I have
retested both changes (increasing size of struct member and cast) and
indeed cast is unnecessary. I seems I did not reinstalled grub when was
working at the v1 version and this made me think the cast is necessary.

Best regards,
Maxim Fomin

