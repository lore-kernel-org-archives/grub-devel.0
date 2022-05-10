Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1noVLe-0004ZO-R6
	for mharc-grub-devel@gnu.org; Tue, 10 May 2022 15:16:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43748)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1noVLd-0004Yo-CS
 for grub-devel@gnu.org; Tue, 10 May 2022 15:16:41 -0400
Received: from mail-4323.proton.ch ([185.70.43.23]:40402)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1noVLX-0002H4-A5
 for grub-devel@gnu.org; Tue, 10 May 2022 15:16:40 -0400
Date: Tue, 10 May 2022 19:16:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail; t=1652210170;
 bh=/7HvABAiKzzUYBR9QVJLR3OVH6nUCLRKcggIHaKdaXM=;
 h=Date:To:From:Reply-To:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID;
 b=HNYb/QrAOojC9gD985GmQUNyPd2N8eQ876UfwPeMykOz++PRt2ryRqPJfuaA06NOQ
 /zcWb9GA+FHMqpI05ehMHiqduhWGCDETAnnuYoki+RcLYyjwoxoglRjPgA6t2LDNJs
 gCoThbTZUixU4RbMkiI9Wh0c8AIst1Jwo9k4muejpG5+bIKicpqErHsNr3Aexfa8C/
 eLyzpbxAuZBKXr8qSd/lvNbaUD8+MvHpZyGX3rLMykE/KUe7PkJ0TXG75QtppzGHcA
 1y4zmtaqI9Z6n4cFbQ5Wbs7BKmPCVnmW4ZgjyXgp2GyG/BCKKSAudaTt0DHjQqQTiK
 Tz+XdzbiOHeuQ==
To: development@efficientek.com, "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Reply-To: Maxim Fomin <maxim@fomin.one>
Subject: [PATCH v2 0/1] plainmount: Support plain encryption mode.
Message-ID: <_G8MpxIiQSVpIh1DkvbtjNZ5Y3fks--AsqHyOhIK7OyIwuiuuKSjcgOVj3g7Ybk5G0CnPl0aWRq1UbZHtfuJ-bRL7afvNNDvWiu1HWADBmg=@fomin.one>
In-Reply-To: <20220504220951.7951d551@crass-HP-ZBook-15-G2>
References: <htTS73EoL7cySih0hVYfdV-ZcSaUkasq2EykejgpowVef0w4dRDCFTEs3dJvHjnBlBZk4t_Coa_7TyLwPWnTs-wMtS9MJf03Z4B-dHIUTUA=@fomin.one>
 <20220504220951.7951d551@crass-HP-ZBook-15-G2>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.23; envelope-from=maxim@fomin.one;
 helo=mail-4323.proton.ch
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
X-List-Received-Date: Tue, 10 May 2022 19:16:41 -0000

------- Original Message -------
On Thursday, May 5th, 2022 at 6:09, Glenn Washburn <development@efficientek=
.com> wrote:

> Hi Maxim,
>
> I just want to reiterate Daniel, for v3, please use --threaded when
> using format-patch and send-email. It'll help reviewers see all the
> emails in the patch series together.

It is complicated for me because I write from email service which a) does n=
ot have simple
SMTP connection and b) is blocked in my country (I access it through VPN). =
I think I need to
change my email provider for git commit author to send patches (because gru=
b does not accept
patches when commit author email differs from email sender, right?). I will=
 try to fix these
problems in the next patch version.

> On Sat, 02 Apr 2022 20:02:17 +0000
> Maxim Fomin maxim@fomin.one wrote:
> > +Setup access to encrypted in plain mode device. Password can be specif=
ied in
> > +two ways: as a secret passphrase or as a byte array from keyfile or de=
vice
> > +block with the option @option{-d}. Passphrase can be provided interact=
ively
> > +from console or with option @option{-p}. Keyfile/device block can be a=
 regular
> > +file or some partition/disk. The length of the key from keyfile/device=
 block
>
>
> I think instead of "device block" you mean "block device" here. I think
> the above should be rewritten as:
>
> Setup access to encrypted in plain mode device. Password can be
> specified in two ways: as a secret passphrase or as a byte array from
> a keyfile with the option @option{-d}. Passphrase can be provided
> interactively from console or with option @option{-p}. The keyfile
> can be either a path to a regular file or a block device. The length
> of the key from keyfile

When I wrote 'device block' I meant to say 'piece' of 'block device' becaus=
e
writing just 'block device' could be wrongly intepreted that the whole part=
ition
acts as passphrase which is strange. I think specifying 'segment' in the se=
ntence
'path to a regular file or a block device segment' will be more clear.

> > +static const struct grub_arg_option options[] =3D
> > + {
> > + / TRANSLATORS: It's still restricted to this module only. */
> > + {"hash", 'h', 0, N_("Password hash"), 0, ARG_TYPE_STRING},
> > + {"cipher", 'c', 0, N_("Password cipher"), 0, ARG_TYPE_STRING},
> > + {"offset", 'o', 0, N_("Device offset"), 0, ARG_TYPE_STRING},
> > + {"disk-size", 'b', 0, N_("Device size"), 0, ARG_TYPE_STRING},
>
>
> I'm failing to see why this option is needed. What's the reasoning
> behind wanting this? Would it be sufficient to create a loopback device
> of the required size using the blocklist syntax?

Probably yes, I didn't think about loopback device. This option allows to
set disk size explicitly when for some reason disk firmware reports wrong
size to grub. If such feature can be provided with loopback device, than it
can be removed from here. I will check this in the next version.

> > + {"key-size", 's', 0, N_("Key size (in bits)"), 0, ARG_TYPE_INT},
> > + {"sector-size", 'S', 0, N_("Device sector size"), 0, ARG_TYPE_INT},
> > + {"password", 'p', 0, N_("Password (key)"), 0, ARG_TYPE_STRING},
> > + {"keyfile", 'd', 0, N_("Keyfile/disk path"), 0, ARG_TYPE_STRING},
> > + {"keyfile-offset", 'O', 0, N_("Keyfile offset."), 0, ARG_TYPE_STRING}=
,
> > + {0, 0, 0, 0, 0, 0}
> > + };
> > +
> > +struct grub_plainmount_args
> > +{
> > + char *key_data, *cipher, *mode, *hash, *keyfile;
> > + grub_size_t offset, size, key_size, sector_size, keyfile_offset;
> > + grub_disk_t disk;
> > +};
> > +typedef struct grub_plainmount_args *grub_plainmount_args_t;
>
>
> The reason that I created the cargs code in cryptomount was to not have
> to change the backend function interfaces when new features were added.
> I don't think this quite applies here, since there are not backends. I
> don't really like that this struct is being used instead of decent
> function signatures. I'm not adamantly opposed to using this struct,
> but I would prefer that it not be used and only pass in needed data to
> each function.

Yes, initially I wrote the module as a backend to cryptomount.
I will fix it in the next version.

> > + return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > + N_("cannot set key from password. "
> > + "Check keysize/hash/cipher options."));
> > + }
> > + return GRUB_ERR_NONE;
> > +}
> > +
> > +
> > +/* Parse disk size suffix */
> > +static grub_size_t plainmount_parse_suffix (char arg)
> > +{
> > + const char p =3D NULL;
> > + grub_errno =3D GRUB_ERR_NONE;
> > + grub_size_t val =3D grub_strtoull (arg, &p, 0);
> > + switch (p)
> > + {
> > + case 'K':
> > + case 'k':
> > + val =3D val * 1024;
> > + break;
> > + case 'M':
> > + case 'm':
> > + val =3D val * 10241024;
> > + break;
> > + case 'G':
> > + case 'g':
> > + val =3D val * 102410241024;
> > + break;
> > + case '\0':
> > + break;
> > + default:
> > + val =3D (grub_size_t) -1;
> > + }
>
>
> If there is are non-NULL characters after p[0], they will be silently
> ignored. Its not the most terrible thing, and it would allow for 'KB'
> and other cases where the user didn't read the documentation closely. On
> the otherhand, it doesn't sit well with me that "100GiB" is parsed fine
> and will not error nor do what the user expects.

Yes, if user types 100GB assuming base 10, it will not match his/her expect=
ation.

> > + return val;
> > +}
> > +
> > +/* Configure cryptodisk uuid */
> > +static void plainmount_set_uuid (grub_cryptodisk_t dev)
> > +{
> > + grub_size_t pos =3D 0;
> > + static const char *uuid =3D "00000000-0000-0000-0000-000000000000";
> > + grub_snprintf (dev->uuid, sizeof (dev->uuid)-1, "%32lu", dev->id+1);
>
>
> So this generates a UUID based on the cryptodisk device id. This means
> it will be potentially different on different boots where there are
> multiple cryptodisk devices and they are opened in differing orders.
> That doesn't seem like a great idea. On the otherhand, I'm not coming
> up with a better solution right now. Any ideas?
>
> Also what do you think about creating a random 16 byte prefix to use
> for the UUID for plain mounts (this you would generate once and put in
> the source). It seems more likely (although still unlikely) that a user
> might created a LUKS volume and set a UUID in the range used above
> (since its not very random).

Yes, current UUID is not random and can clash with those UUIDs which are
created by user manually, and UUID can change during boot. On the other han=
d,
creating random UUID each boot defeats the purpose of using such UUID in
grub.cfg. Besides, does grub have random generator? Perhaps drop this idea
altogether and leave blank UUID?

>
> > + while (dev->uuid[pos++] =3D=3D ' ');
>
>
> I'm failing to see where dev->uuid gets filled with spaces. It seems to
>
> me that it should be NULL filled from when dev was created using
> grub_zalloc().

It is the result of grub_snprintf when the size of the 'buf' is larger than
specified number (in particular, when size is 32 and number of digits is le=
ss
than 32).

> > + grub_memcpy (dev->uuid, uuid, pos-1);
> > + COMPILE_TIME_ASSERT (sizeof (dev->uuid) >=3D sizeof (uuid));
> > +}
> > +
> > +
> > +/* Configure cryptodevice sector size (-S option) /
> > +static grub_err_t
> > +plainmount_configure_sectors (grub_cryptodisk_t dev, grub_plainmount_a=
rgs_t cargs)
> > +{
> > + grub_disk_addr_t total_sectors;
> > +
> > + / cryptsetup allows only 512/1024/2048/4096 byte sectors */
> > + if (!(cargs->sector_size =3D=3D 512 || cargs->sector_size =3D=3D 1024=
 ||
> > + cargs->sector_size =3D=3D 2048 || cargs->sector_size =3D=3D 4096))
> > + return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > + N_("invalid sector size -S %"PRIuGRUB_SIZE
> > + ", only 512/1024/2048/4096 are allowed"),
> > + cargs->sector_size);
>
>
> This check is true for LUKS2, but is it true here? Shouldn't plainmount
> support arbitrary power of 2 sector sizes? It may be the case that
> cryptsetup only supports these sector sizes, but do we care? Someone
> could have a plain mount not created by cryptsetup. I do think we
> should check for power of 2.

Technically you are correct, although I would bet cryptsetup is 99%
implementation which was used for initial encryption. Bitlocker does not
support plain mode, so it leaves only BSD tools (if they support plain mode
with more types of disk sector than cryptsetup).

> > + if (!hash)
> > + return grub_error (GRUB_ERR_FILE_NOT_FOUND,
> > + N_("couldn't load %s hash (perhaps a typo?)"),
> > + cargs->hash);
> > +
> > + if (hash->mdlen > GRUB_CRYPTODISK_MAX_KEYLEN)
> > + return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > + N_("hash length %"PRIuGRUB_SIZE
> > + " exceeds maximum %d bits"),
> > + hash->mdlen, GRUB_CRYPTODISK_MAX_KEYLEN * 8);
>
>
> s/8/BITS_PER_BYTE/
>
> Its odd here that the first number is hash length in bytes and the next
> number, max hash size, is in bits. The first number should be in bits
> and have "bits" after it.

I followed cryptsetup which specified key size in bits and key file size in
bytes, I will change this in the next version.

> > + for (round =3D 0, size =3D cargs->key_size; size; round++, dh +=3D le=
n, size -=3D len)
> > + {
> > + for (i =3D 0; i < round; i++)
> > + p[i] =3D 'A';
> > +
> > + grub_strcpy (p + i, cargs->key_data);
> > +
> > + if (len > size)
> > + len =3D size;
> > +
> > + grub_crypto_hash (dev->hash, dh, p, grub_strlen (p));
> > + }
> > + grub_free (p);
> > + return plainmount_setkey (dev, derived_hash, cargs->key_size);
> > +}
> > +
> > +
> > +/* Read keyfile as a file */
> > +static grub_err_t
> > +plainmount_configure_keyfile (grub_cryptodisk_t dev, grub_plainmount_a=
rgs_t cargs)
> > +{
> > + grub_file_t keyfile =3D grub_file_open (cargs->keyfile, GRUB_FILE_TYP=
E_NONE);
> > + if (!keyfile)
> > + return grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("cannot open keyfile %=
s"),
> > + cargs->keyfile);
> > +
> > + if (grub_file_seek (keyfile, cargs->keyfile_offset) =3D=3D (grub_off_=
t)-1)
> > + return grub_error (GRUB_ERR_FILE_READ_ERROR,
> > + N_("cannot seek keyfile at offset %"PRIuGRUB_SIZE),
> > + cargs->keyfile_offset);
> > +
> > + if (cargs->key_size > (keyfile->size - cargs->keyfile_offset))
> > + return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > + N_("Specified key size (%"PRIuGRUB_SIZE") is too small"
> > + " for keyfile size (%"PRIuGRUB_SIZE") and offset (%"
> > + PRIuGRUB_SIZE")"),
> > + cargs->key_size, keyfile->size,
> > + cargs->keyfile_offset);
> > + else
> > + cargs->key_size =3D keyfile->size - cargs->keyfile_offset;
>
>
> Why is cargs->key_size clobbered here? Shouldn't cargs->key_size only
>
> get set if its not already set? If I set -s 512 -k (dev)/some/file -O
> 16, where (dev)/some/file is 4096 bytes, does this mean that
> cargs->key_size is getting set to (4096 - 16)?
>
>
> Its probably prudent to have cargs->key_size be set to
>
> grub_min(cargs->key_size, GRUB_CRYPTODISK_MAX_PASSPHRASE).

This code allows to omit key size when keyfile and offset is specified -
in that case key size is deduced to be file size - offset, if it is less
than cryptomount limit. In your example - yes, it will be 4096-16.

On the other hand, I have forgotten that in new patch version the '-s' opti=
on
is required, so this feature is useless. I will remove this issue in the ne=
xt
version.

> > +
> > + if (grub_file_read (keyfile, cargs->key_data, cargs->key_size) !=3D
> > + (grub_ssize_t) cargs->key_size)
>
>
> Since cargs->key_data is a buffer of size
>
> GRUB_CRYPTODISK_MAX_PASSPHRASE (128 bytes), but in the above example
> cargs->key_size is 4080, I'm overflowing the buffer. Or am I missing
>
> something here?

Good catch! In previous version there was 'MAX_PASSPHRASE' condition, but i=
t was
refactored to grub_cmd_plainmount() leaving this function unprotected. This=
 feature
will be definitely removed.

> > +
> > + /* Parse cmdline arguments */
> > + if (state[2].set)
> > + {
> > + cargs.offset =3D plainmount_parse_suffix (state[2].arg);
> > + if (cargs.offset =3D=3D (grub_size_t)-1)
> > + {
> > + err =3D grub_error (GRUB_ERR_BAD_ARGUMENT,
> > + N_("unrecognized offset suffix"));
> > + goto exit;
> > + }
> > + }
> > + if (state[3].set)
> > + {
> > + cargs.size =3D grub_strtoull (state[3].arg, &p, 0);
> > + cargs.size =3D plainmount_parse_suffix (state[3].arg);
> > + if (cargs.size =3D=3D (grub_size_t)-1)
> > + {
> > + err =3D grub_error (GRUB_ERR_BAD_ARGUMENT,
> > + N_("unrecognized disk size suffix"));
> > + goto exit;
> > + }
> > + }
> > + grub_errno =3D GRUB_ERR_NONE;
> > + cargs.key_size =3D grub_strtoull (state[4].arg, &p, 0) / 8;
>
>
> s/8/BITS_PER_BYTE/
>
> And define BITS_PER_BYTE at the top of the file. I considered using
> GRUB_CHAR_BITS, but I don't think that's semantically correct.
>
> Also calling grub_strtoull() on state[4].arg when state[4].set =3D=3D 0,
> seems like not a good idea.

There is a check above that state[4].arg is set. Perhaps 'state[4].set'
can be set, but 'state[4].arg' can be NULL - i didn't looked at grub
internals. It appears that grub does not allow to set empty option like
'-s -some_other_option', so if the state is set, than arg should point to
at least one byte. I agree that for safety reasons this can be checked.

> This was a fair amount to review, hopefully I didn't miss anything.
>
> Glenn

Thanks for the review!

Maxim Fomin

