Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oAzD5-0001cs-0r
	for mharc-grub-devel@gnu.org; Mon, 11 Jul 2022 15:36:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49224)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1oAzD3-0001ca-HX
 for grub-devel@gnu.org; Mon, 11 Jul 2022 15:36:45 -0400
Received: from mail-4018.proton.ch ([185.70.40.18]:43480)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1oAzCn-0003H0-Gc
 for grub-devel@gnu.org; Mon, 11 Jul 2022 15:36:36 -0400
Date: Mon, 11 Jul 2022 19:35:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail; t=1657568161; x=1657827361;
 bh=mxMJ2MUz4jY10kpcI5zIgSRCryBqwNiWcXWLLc37IHs=;
 h=Date:To:From:Reply-To:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID;
 b=eKAUKV/Z9dzu8mlfHxKam8YB222XyU+r9j9LUVtBztx49QI1tuqdLNehH3r4s80fi
 vnO0E9OP12XPPUhb+q/ZNUz2jc8N8eGMVl5aitEE7Zf+gUJrM+RdNROuyeTK8068zi
 Pu+sKRIIVo/EDoV+nbsvUoE2OGPdOzqEAkZIowErpFFei/qX/oizqFsZplaS8079lW
 KbHwgCMUYMkqjkr+NfPsci1pMFxPmoVk4ohP9zJOnCAnhxUrrfR7V/vaI75ZX7ZKNu
 vAPSuuVeBpXpsK5IsdT5to3rzK3YUTlzkQDoW+Rv4c0yEbO/BfYslxgsvT5+Tp+8Wt
 ShU9CWtEyhHRQ==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Reply-To: Maxim Fomin <maxim@fomin.one>
Subject: [PATCH v4 1/1] plainmount: Support plain encryption mode
Message-ID: <CoBoeYwTVdvvyog82a7nP5h8wbkd0v1QfTF4k3-wExchYEgcJVJ9Ujt5hs4xej-rtQRedJjlP0u5pIHS2D98EtrkPXcagfuWBjUNG10BnZg=@fomin.one>
In-Reply-To: <20220710160753.7b8a243c@crass-HP-ZBook-15-G2>
References: <mAa5F5ttTvw3qHB4UM8vhRKYYxveJRHjHhha2kcReKDsKDUwDmlQQ6Fe2DIVgiDlKfFW5PiBKyfaeCB0fa2SDqyrto-WAKgs93siVUgv-os=@fomin.one>
 <20220710160753.7b8a243c@crass-HP-ZBook-15-G2>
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
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 11 Jul 2022 19:36:45 -0000

------- Original Message -------
On Sunday, July 10th, 2022 at 9:07 PM, Glenn Washburn <development@efficien=
tek.com> wrote:

> > +
> > +plainmount hd0,gpt1 -o 1048576
> > +
> > +
> > +both create virtual devices with 1MiB offset on top of the specified p=
artition. The
> > +option @option{-o} is useful to specify offset which is not aligned to=
 512 byte
>
>
> I just noticed that the code takes this parameter and turns it into a
> number of sectors that the data is offset from the start of the device.
> Thus internally this gets rounded down to be sector aligned anyway. In
> fact, its aligned to the size of the sector specified with the -S
> option. So we should get rid of the -o entirely. In fact, -o will not
> work if it is not a multiple of the sector size specified with -S.

Option -o is taken as a byte number, not as a sector number, it is not mult=
iplied
by 512 or by sector size. However later, indeed it is truncated to a sector=
 size,
loosing its meaning. I agree with the rest of the comment, this option is i=
rrelevant
and should be removed.

>
> > +sector size. Note: current cryptsetup implementation of plain mode and=
 LUKS v1 restricts
> > +alignment to 512 byte sector size. Specifying arbitrary byte alignment=
 is useful only to
> > +open LUKS v2 volume if master key is known or to open the volume encry=
pted by other
> > +cryptographic implementation. Note: in LUKS revealing master key is no=
t recommended
> > +because it allows to open encrypted device directly bypassing the head=
er and LUKS
> > +security features.
>
>
> These "Notes" should probably be reorganized as @footnote{Put note
> inside of this.} You have two notes here, so perhaps two foot notes,
> although it looks like here you have a nested note. I'm not sure if you
> can have nested footnotes.

I can change them to be just a single note.

> > +
> > +Password can be specified in two ways: as a password data from a keyfi=
le or as a secret
> > +passphrase. The keyfile parameter @option{-d} specifies path to the ke=
yfile containing
> > +password data and has higher priority than the other password method. =
Specified password
> > +data in this mode is not hashed. The option @option{-O} specifies offs=
et in terms of bytes
>
>
> Hmm its not hashed? I thought a keyfile that contains 4 characters
> "pass" would be the same as entering "pass" as the secret passphrase.
> If the keyfile is not hashed, then the derived master key is different.
> Are you Am I mistaken or missing something?

I have taken this behavior from cryptsetup. Having binary key file data dir=
ectly allows
to have arbitrary password (not necessarily typable with a keyboard). Such =
feature is not
very popular, but it exists. This feature is connected with use cases where=
 user types
password in non-English keyboard (possibly, a letter which is not easily en=
coded in UTF,
or which encoding depends on keyboard layout), which cannot be typed at ano=
ther computer.

> > +of the password data from the start of the keyfile. This option has no=
 effect without the
> > +option @option{-d}. Offset of password data in the keyfile can be spec=
ified directly with
> > +option @option{-d} and GRUB blocklist syntax (for example: '-d (hd0,gp=
t1)2048+').
>
>
> Should this be -O instead of -d?

Why? The last part of quoted text says that alternative to option -O is the=
 blocklist syntax
which is part of the -d option.

> > +configured when creating the encrypted volume. Attempting to decrypt s=
uch volume with
> > +different sector size than it was created with will not result in an e=
rror, but will
> > +decrypt to random bytes and thus prevent accessing the volume.
>
>
> Actually, some sectors will be decrypted correctly. So perhaps we
> should say "but not all sectors will be properly decrypted, generally
> causing the volume to be inaccessible"

I would not complicate explanation. The difference between decrypted in suc=
h 'strange'
scenario FS and normal FS is so large, that no fs will work. For example, I=
 have a BTRFS
on top of -S 4096 encrypted partition. Once on live system (not GRUB) I for=
got to type
-S 4096 and received internal BTRFS error in dmesg saying something about b=
ad internal
metadata state and then general mount error. So yes, BTRFS can recognize th=
at this is a
BTRFS partition, but will refuse to mount. In GRUB mode such device (wrong =
sector size)
is not recognized too. I think what can be added here is at most a line say=
ing that FS
may ocassionally detect underlying FS, but will refuse to mount.


> > +
> > +Successfully decrypted disks are named as (cryptoX) and have linear nu=
meration
> > +with other decrypted by cryptodisk devices. If the encrypted disk host=
s some higher
> > +level abstraction (like LVM2 or MDRAID) it will be created under a sep=
arate device
> > +namespace in addition to the cryptodisk namespace.
>
>
> This is standard cryptomount behavior. I think it makes more sense to
> have some version of this paragraph in cryptomount and make a note here
> that it behaves like cryptomount.

Do you mean to add this information in cryptomount doc as a part of this pa=
tch?


> > +#include <grub/cryptodisk.h>
> > +#include <grub/dl.h>
> > +#include <grub/err.h>
> > +#include <grub/extcmd.h>
> > +#include <grub/partition.h>
> > +#include <grub/file.h>
> > +
> > +
> > +GRUB_MOD_LICENSE ("GPLv3+");
> > +char PLAINMOUNT_DEFAULT_UUID[] =3D "109fea84-a6b7-34a8-4bd1-1c506305a4=
00";
> > +#define BITS_PER_BYTE 8
> > +#define PLAINMOUNT_DEFAULT_SECTOR_SIZE 512
>
>
> Minor nit, I'd rather have these defines before the definition of
> PLAINMOUNT_DEFAULT_UUID.

The comment later says about making it a #define instead of char[]. I made =
it
char[] because it was more convenient for previous version of the code whic=
h
is not true in current version. Yes, I can change that.


>
> > +{
> > + grub_size_t pos =3D 0;
> > +
> > + /* Size of user_uuid is checked in main func /
> > + if (user_uuid)
> > + grub_memcpy (dev->uuid, user_uuid, grub_strlen (user_uuid));
> > + else
> > + {
> > + /
> > + * Set default UUID. Last digits start from 1 and are incremented for
> > + * each new plainmount device.
> > + * snprintf() sets uuid to ' ...x' where x starts from 1.
> > + */
> > + grub_snprintf (dev->uuid, sizeof (dev->uuid)-1, "%36lx", dev->id+1);
> > + while (dev->uuid[pos++] =3D=3D ' ');
> > + grub_memcpy (dev->uuid, PLAINMOUNT_DEFAULT_UUID, pos-1);
>
>
> I'm wondering if there's a good reason to have PLAINMOUNT_DEFAULT_UUID
> not be a #define, which I think makes more sense and would be expected
> if just reading this part of the code.

OK.

> > + if (dev->total_sectors =3D=3D 0)
> > + return grub_error (GRUB_ERR_BAD_DEVICE, N_("cannot set specified sect=
or size on disk %s"),
> > + disk->name);
> > +
> > + /* Configure device offset */
> > + dev->offset_sectors =3D grub_divmod64 (offset, sector_size, NULL);
>
>
> Something I didn't catch before. Since there is only offset_sectors,
> there can be no non-sector aligned offsets. Thus it really doesn't make
> sense to have a '-o' option, blocklists will do everything that is
> needed, and more actually. If you have a plainmount volume with sector
> size 4096 at offset 2048 in (hd0), you can not access it using "-o
> 2048". That will cause grub_divmod64() above to return 0 (2048/4096).
> However creating a loopback device using "(hd0)+4" will work. This is
> partly a limitation of the current cryptodisk code. Perhaps there
> should be a dev->offset_partial that is the number of bytes to add to
>
> the offset_sectors to get the byte offset. That would be a different
> patch series though. And I'm not convinced that its very useful (if you
> have a convincing use-case I'm open to it).

I also think that -o option is useless in current conditions.

> > +
> > + if (len > size)
> > + len =3D size;
> > +
> > + grub_crypto_hash (dev->hash, dh, p, grub_strlen (p));
> > + }
> > + grub_free (p);
> > + return plainmount_setkey (dev, derived_hash, key_size);
> > +}
> > +
> > +
> > +/* Read key material from keyfile */
> > +static grub_err_t
> > +plainmount_configure_keyfile (grub_cryptodisk_t dev, char *keyfile, gr=
ub_uint8_t *key_data,
>
>
> I don't think key_data needs to be passed here. Its only used to put
> data read from the key file, but never used outside of this function.
> My guess is that you're wanting to avoid allocating a buffer of
> GRUB_CRYPTODISK_MAX_PASSPHRASE twice. But its strange to have a
> function that takes a buffer that it unconditionally overwrites and
> where that buffer is not used after the function.
>
> Thinking about it more, plainmount_configure_password and
> plainmount_configure_keyfile should probably be refactored. I'm
> thinking that neither function should call plainmount_setkey(), but
> should have key_data as an out parameter and have plainmount_setkey()
> called from grub_cmd_plainmount(). I'm also open to something other
> than my above suggestion too.

I am OK with moving a call to setkey() outside of these two functions.

