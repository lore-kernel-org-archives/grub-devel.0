Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nFH39-000283-H6
	for mharc-grub-devel@gnu.org; Wed, 02 Feb 2022 09:56:01 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39570)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1nFH35-00026B-Pu
 for grub-devel@gnu.org; Wed, 02 Feb 2022 09:55:56 -0500
Received: from mail-40136.proton.ch ([185.70.40.136]:48443)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1nFH31-0003CN-0f
 for grub-devel@gnu.org; Wed, 02 Feb 2022 09:55:55 -0500
Date: Wed, 02 Feb 2022 14:55:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1643813746;
 bh=r3i+8UqL7k+zTvjSJ/9Yuy56Yz+IAWEhV9am3sw9MBE=;
 h=Date:To:From:Reply-To:Subject:Message-ID:In-Reply-To:References:
 From:To:Cc;
 b=sD2eliEltmUp4VDOVJJiLcJGUCB1z4ipJQX2SCekOQktn5nBkgJnJfPGPh+nFg0TU
 1TM4h1fo1llbRI5Atb7oFl9rNoLQYRfbAQoCZQPeKlD+K/6qjAb+nd78BkbwFAOHPn
 Az+bODXufbsR96jUzkayjWsyBwnn8hBUXBSZKCZKwyPkA1l+mLfvQVtata/4+XkXGf
 FEWSUVrha54X5+4tELtDuHrop4ucKi6H+T4P63VVYxuBkG4O4UtaBVybVwyS/hfuhb
 RV/mJTUtvZBTMw3fv28QqA6gpz4nAnPWeQmHFBpl4tZSzgZSyqPlGLga7MdQAj0NpB
 PX8oZFA+0HbMA==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Reply-To: Maxim Fomin <maxim@fomin.one>
Subject: Re: [PATCH 1/2] plainmount: Support decryption of devices encrypted
 in plain mode.
Message-ID: <2UA6noY-OFygU3hqP3vsbBoDpbQMIUKOYMo1InkmtNl3zws3ACu2_I-PzB55sVZFxUR3fIr3Wf-iuug9y8SKJJQePw6ft5CsRlSblYEw2YM=@fomin.one>
In-Reply-To: <20220131203038.6acad256@crass-HP-ZBook-15-G2>
References: <HQqG3ipTdbAzwGhGMlJBPk8bhJy2CKxTi6MiFYM4-xS1hePHFTDvgLvXswSRjhLmabVAN5ckbC4QZr4u1WwxsvKFxHJNoj7AnphPNDTztBI=@fomin.one>
 <20220131203038.6acad256@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.136; envelope-from=maxim@fomin.one;
 helo=mail-40136.proton.ch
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
X-List-Received-Date: Wed, 02 Feb 2022 14:55:56 -0000

------- Original Message -------

On Tuesday, February 1st, 2022 at 5:30, Glenn Washburn <development@efficie=
ntek.com> wrote:

> On Sun, 30 Jan 2022 19:40:43 +0000
>
> Maxim Fomin maxim@fomin.one wrote:
>
> > This patch introduces support for plain encryption mode (plain dm-crypt=
) via
> >
> > new module and command named 'plainmount'. The command allows to open d=
evices
> >
> > encrypted in plain mode (without LUKS) with following syntax:
> >
> > plainmount <SOURCE> -h hash -c cipher -o offset -s size -k key-size
> >
> > -z sector-size -d keyfile -O keyfile offset -l keyfile-size
> >
> > <SOURCE> can be some partition or GPT UUID, keyfile can be <UUID>/some/=
path.
>
> I'm not in favor of the keyfile UUID prefix for paths. Why not just use
>
> the normal device syntax?

Normal syntax can be used, it is base case syntax. Not supporting UUID for
keyfile (but supporting for device parameter) significantly limits possible
use cases because keyfile can be located on another drive. For example,
several linux wiki/manuals present one of several setup scenarios where
keyfile is located on a separate disk. This makes having support for UUID
for keyfile is almost surely necessary. However, support for UUID in
plainmount can be temporarily disabled untill the situation with search
command patch is resolved.

> >
> > +static const struct grub_arg_option options[] =3D
> >
> > -   {
> > -   /* TRANSLATORS: It's still restricted to this module only. */
>
> It would be nice to allow specifying a password as an argument (-p)
>
> like in cryptomount for consistency. It'll allow tests to no need to
>
> write a keyfile also.

I agree if this option is alternative way of requesting password and the
ability to type password remains.

>
> > -   {"hash", 'h', 0, N_("Password hash."), 0, ARG_TYPE_STRING},
> > -   {"cipher", 'c', 0, N_("Password cipher."), 0, ARG_TYPE_STRING},
> > -   {"offset", 'o', 0, N_("Device offset (512 bit blocks)."), 0, ARG_TY=
PE_INT},
>
> s/bit/byte/
>
> And why 512-byte blocks? The LUKS2 header stores offset as bytes,
>
> perhaps bytes should be used here too.

I followed cryptsetup command syntax for plain mode - it asks offset in ter=
ms of
512 byte segments because it is easier to type such number than number in b=
ytes.
In general offset can be large and also inconvenient to type, but in practi=
ce
offset starts from 1-100 MiB, so this number is easier to remember (why it =
is
done this way in cryptsetup is my guess). Anyway, specifying in this way is=
 more
familiar for cryptsetup users, but this can be changed.

> >
> > +/* Disk iterate callback */
> >
> > +static int grub_plainmount_scan_real (const char *name, void *data)
> >
> > +{
> >
> > -   int ret =3D 0;
> > -   struct grub_plainmount_iterate_args *args =3D data;
> > -   grub_disk_t source =3D NULL, disk =3D NULL;
> > -   struct grub_partition *partition;
> > -   struct grub_gpt_partentry entry;
> > -   grub_gpt_part_guid_t *guid;
> > -   /* UUID format: AAAABBBB-CCCC-DDDD-EEEE-FFFFFFFFFFFF + '\0' */
> > -   char uuid[37] =3D "";
> >
> > -   source =3D grub_disk_open (name);
> > -   if (!source)
> > -        goto exit;
> >
> >
> > -   if (!source->partition)
> > -        goto exit;
> >
> >
> > -   partition =3D source->partition;
> > -   if (grub_strcmp (partition->partmap->name, "gpt") !=3D 0)
> > -        goto exit;
> >
> >
>
> As noted elsewhere, I'm not in favor of these checks, nor the forcing
>
> of the volume to be on a partition.

I didn't consider the case for disk instead of partition, will think about =
it.

> >
> >
> > -        default:
> >
> >
> > -          grub_error (GRUB_ERR_BAD_ARGUMENT,
> >
> >
> > -                      N_("invalid sector size -z %"PRIuGRUB_SIZE
> >
> >
> > -                         ", only 512/1024/2048/4096 are allowed"),
> >
> >
> > -                      cargs->sector_size);
> >
> >
> > -          grub_print_error ();
> >
> >
> > -          return GRUB_ERR_BAD_ARGUMENT;
> >
> >
>
> Should just set the error and return. Further up the call stack the
>
> error should be printed. So do something like
>
> return grub_error (GRUB_ERR_BAD_ARGUMENT,
>
> N_("invalid sector size -z %"PRIuGRUB_SIZE
>
> ", only 512/1024/2048/4096 are allowed"),
>
> cargs->sector_size);

Meaning move error printing from different places to the near of end of
grub_cmd_plainmount() (and possibly use grub_error_push/grub_error_pop)?
OK, I will take closer look at existing cryptodisk/luks behavior.


> > -                                         cargs->sector_size, NULL);
> >
> >
> >
> > -   if (cargs->size)
> > -   total_sectors =3D cargs->size;
> > -   else
> > -   total_sectors =3D grub_disk_native_sectors (cargs->disk);
> >
> > -   /* Calculate disk sectors in terms of log_sector_size */
> > -   total_sectors =3D grub_convert_sector (total_sectors, GRUB_DISK_SEC=
TOR_BITS,
> > -                                         dev->log_sector_size);
> >
> >
> > -   dev->total_sectors =3D total_sectors - dev->offset_sectors;
> > -   grub_dprintf ("plainmount", "log_sector_size=3D%d, total_sectors=3D=
%"PRIuGRUB_SIZE
> > -                  ", offset_sectors=3D%"PRIuGRUB_SIZE"\\n", dev->log_s=
ector_size,
> >
> >
> > -                  dev->total_sectors, dev->offset_sectors);
> >
> >
> > -   return GRUB_ERR_NONE;
> >
> >     +}
> >
> > +/* Hashes a password into a key and stores it with cipher. */
> >
> > +static grub_err_t
> >
> > +plainmount_configure_password (grub_cryptodisk_t dev, grub_plainmount_=
args_t cargs)
> >
> > +{
> >
> > -   const gcry_md_spec_t *hash =3D NULL;
> > -   grub_uint8_t derived_hash[GRUB_CRYPTODISK_MAX_KEYLEN * 2], *dh =3D =
derived_hash;
> > -   char *p;
> > -   unsigned int round, i;
> > -   unsigned int len, size;
> > -   char *part =3D NULL;
> > -   gcry_err_code_t code;
> >
> > -   /* Check hash */
> > -   hash =3D grub_crypto_lookup_md_by_name (cargs->hash);
> > -   if (!hash)
> > -   return grub_error (GRUB_ERR_FILE_NOT_FOUND,
> > -                         N_("couldn't load %s hash (perhaps a typo?)")=
,
> >
> >
> > -                         cargs->hash);
> >
> >
> >
> > -   /* Check key size */
> > -   if (cargs->key_size > GRUB_CRYPTODISK_MAX_KEYLEN ||
> > -          hash->mdlen > GRUB_CRYPTODISK_MAX_KEYLEN)
> >
> >
>
> Should this check for the message digest length of the hash function be
>
> a different error? And why is it needed anyway?

Probably yes. This code hasn't been changed from John Lane patch (this func=
tion
is the only code which preserved itself well after reimplementing from scra=
tch).

>
> > -            return grub_error (GRUB_ERR_BAD_ARGUMENT,
> >
> >
> > -                               N_("invalid key size %"PRIuGRUB_SIZE
> >
> >
> > -                                  " (exceeds maximum %d bits)"),
> >
> >
> > -                               cargs->key_size, GRUB_CRYPTODISK_MAX_KE=
YLEN * 8);
> >
> >
> > -   dev->hash =3D hash;
> >
> > -   grub_disk_t source =3D cargs->disk;
> > -   part =3D grub_partition_get_name (source->partition);
> > -   grub_printf_ (N_("Enter passphrase for %s%s%s: "), source->name,
> > -           source->partition !=3D NULL ? "," : "",
> >
> >
> > -           part !=3D NULL ? part : N_("UNKNOWN"));
> >
> >
> > -   grub_free (part);
> >
> > -   if (!grub_password_get (cargs->key_data, GRUB_CRYPTODISK_MAX_PASSPH=
RASE))
> > -        grub_error (GRUB_ERR_BAD_ARGUMENT, N_("password not supplied")=
);
> >
> >
>
> It would be nice if this was refactored to look like the recent changes
>
> to cryptodisk (ie. not asking for password here, but passing in the
>
> password/keyfile data).

What exactly do you mean: add additional way to provide password via '-p'
option, remove ability to provide password interactively from console or
something else? Plainmount can receive key either from keyfile or from
user (via '-p' which can be implemented or via grub_password_get). There ar=
e
three separate functions which deal with each case (keyfile/keydisk are
separate cases). So, it is natural that function which deals with password
requests it.

>
> > -   if (code !=3D GPG_ERR_NO_ERROR)
> > -         return grub_error (GRUB_ERR_BAD_ARGUMENT,
> >
> >
> > -                            N_("cannot set key from password. "
> >
> >
> > -                               "Check keysize/hash/cipher options."));
> >
> >
>
> I don't like that the GPG error is getting swallowed. Perhaps reutrn
>
> grub_crypto_gcry_error (code) here.

Agree that swallowing GPG error is bad, but grub_crypto_gcry_error (code) i=
s not very helpful
because it returns GRUB_ACCESS_DENIED if gcry_error_t is not GCRY_ERR_NONE.=
 This behavior
probably makes sense in LUKS where all crypto parameters are stored in head=
er and cannot be
wrong, so failure to open means almost surely the password was wrong and 'a=
ccess denined'
makes sense (although I consider such error message less informative than '=
incorrect password').

In plain mode the situation is different. What makes plainmount to fail is =
not wrong password.
Providing wrong password will not make error, plainmount will silently crea=
te virtual device
full of random data. What makes set_cipher()/set_key(0 to fail is inconsist=
ency between cipher
parameters (cipher, key size and hash). So, current grub_crypto_gcry_error =
implementation
definitely does not suit here.

I will think how this error can be improved. In any way passing information=
 "Check keysize
/hash/cipher options" is reasonable because according to my experince and t=
esting this
mismatch is the only case when set_key()/set_cipher() can return error.


> > +cleanup:
> >
> > -   grub_free (keydisk_name);
> > -   if (keydisk)
> > -   grub_disk_close (keydisk);
> > -   return err;
> >
> >     +}
> >
> > +/* Plainmount command entry point */
> >
> > +static grub_err_t
> >
> > +grub_cmd_plainmount (grub_extcmd_context_t ctxt, int argc, char **args=
)
> >
> > +{
> >
> > -   struct grub_arg_list *state =3D ctxt->state;
> > -   struct grub_plainmount_args cargs =3D {0};
> > -   grub_cryptodisk_t dev =3D NULL;
> > -   char *diskname =3D NULL, *disklast =3D NULL;
> > -   grub_size_t len;
> > -   grub_err_t err =3D GRUB_ERR_BUG;
> > -   const char *p =3D NULL;
> >
> > -   if (argc < 1)
> > -   return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("device name required"=
));
> >
> > -   /* Open SOURCE disk */
> > -   diskname =3D args[0];
> > -   len =3D grub_strlen (diskname);
> > -   if (len && diskname[0] =3D=3D '(' && diskname[len - 1] =3D=3D ')')
> > -   {
> > -        disklast =3D &diskname[len - 1];
> >
> >
> > -        *disklast =3D '\\0';
> >
> >
> > -        diskname++;
> >
> >
> > -   }
> > -   cargs.disk =3D grub_disk_open (diskname);
> > -   if (!cargs.disk)
> > -   {
> > -        if (disklast)
> >
> >
> > -          *disklast =3D ')';
> >
> >
> > -        char *real_name =3D plainmount_get_diskname_from_uuid (disknam=
e);
> >
> >
> > -        if (real_name)
> >
> >
> > -          {
> >
> >
> > -            /* diskname must point to hdX,gptY, not to UUID */
> >
> >
> > -            diskname =3D real_name;
> >
> >
> > -            grub_dprintf ("plainmount", "deduced partition %s from UUI=
D %s\\n",
> >
> >
> > -                          real_name, args[0]);
> >
> >
> > -            cargs.disk =3D grub_disk_open (diskname);
> >
> >
> > -            if (!cargs.disk)
> >
> >
> > -              {
> >
> >
> > -                err =3D grub_error (GRUB_ERR_BAD_ARGUMENT,
> >
> >
> > -                                  N_("cannot open disk %s specified as=
 UUID %s"),
> >
> >
> > -                                  diskname, args[0]);
> >
> >
> > -                goto error;
> >
> >
> > -              }
> >
> >
> > -          }
> >
> >
> > -        else
> >
> >
> > -          {
> >
> >
> > -            err =3D grub_error (GRUB_ERR_BAD_ARGUMENT,
> >
> >
> > -                              N_("cannot open disk %s by name or by UU=
ID"), diskname);
> >
> >
> > -            goto error;
> >
> >
> > -          }
> >
> >
> > -   }
> >
> > -   /* Process plainmount command arguments */
> > -   cargs.hash =3D grub_strdup (state[0].set ? state[0].arg : GRUB_PLAI=
NMOUNT_DIGEST);
> > -   cargs.cipher =3D grub_strdup (state[1].set ? state[1].arg : GRUB_PL=
AINMOUNT_CIPHER);
> > -   cargs.keyfile =3D state[6].set ? grub_strdup (state[6].arg) : NULL;
> > -   if (!cargs.hash || !cargs.cipher || (!cargs.keyfile && state[6].set=
))
> > -   {
> > -        err =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
> >
> >
> > -        goto error;
> >
> >
> > -   }
> > -   cargs.offset =3D state[2].set ? grub_strtoul (state[2].arg, &p, 0) =
: 0;
>
> Why not use grub_strtoull? And its a good idea to se grub_errno =3D
>
> GRUB_ERR_NONE before this so you don't get false positives.

I will check this in next version.


> > -   /* Check keyfile size */
> > -   if (cargs.keyfile && cargs.keyfile_size > GRUB_CRYPTODISK_MAX_KEYLE=
N)
> > -   {
> > -        err =3D grub_error (GRUB_ERR_OUT_OF_RANGE,
> >
> >
> > -                          N_("key file size exceeds maximum size (%d)"=
),
> >
> >
> > -                          GRUB_CRYPTODISK_MAX_KEYLEN);
> >
> >
> > -        goto error;
> >
> >
> > -   }
> >
> > -   /* Create cryptodisk object and test cipher */
> > -   dev =3D grub_zalloc (sizeof *dev);
> > -   if (!dev)
> > -   {
> > -        err =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"=
));
> >
> >
> > -        goto error;
> >
> >
> > -   }
> >
> > -   /* Check cipher */
> > -   if (grub_cryptodisk_setcipher (dev, cargs.cipher, cargs.mode) !=3D =
GRUB_ERR_NONE)
> > -   {
> > -        err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher =
%s"), cargs.cipher);
> >
> >
> > -        goto error;
> >
> >
> > -   }
> >
> > -   /* Warn if hash and keyfile are both provided */
> > -   if (cargs.keyfile && state[0].arg)
> > -   grub_printf_ (N_("warning: hash parameter is ignored if keyfile is =
specified\n"));
> >
> > -   /* Warn if key file args are provided without key file */
> > -   if (!state[6].set && (state[7].set || state[8].set))
> > -   grub_printf_ (N_("warning: keyfile offset (-O) and size (-l) argume=
nts "
> > -                       "are ignored without keyfile (-d)\\n"));
> >
> >
> >
> > -   /* Warn if hash was not set */
> > -   if (!state[0].set && !cargs.keyfile)
> > -   grub_printf_ (N_("warning: using password and hash is not set, usin=
g default %s\n"),
> > -                    cargs.hash);
> >
> >
> >
> > -   /* Warn if cipher was not set */
> > -   if (!state[1].set)
> > -   grub_printf_ (N_("warning: cipher not set, using default %s\n"),
> > -                    GRUB_PLAINMOUNT_CIPHER);
> >
> >
> >
> > -   /* Warn if key size was not set */
> > -   if (!state[4].set)
> > -   grub_printf_ (N_("warning: key size not set, using default %"PRIuGR=
UB_SIZE" bits\n"),
> > -                    cargs.key_size * 8);
> >
> >
> >
> > -   err =3D plainmount_configure_sectors (dev, &cargs);
> > -   if (err !=3D GRUB_ERR_NONE)
> > -   goto error;
> >
> > -   grub_dprintf ("plainmount",
> > -                "parameters: cipher=3D%s, hash=3D%s, key_size=3D%"PRIu=
GRUB_SIZE", keyfile=3D%s, "
> >
> >
> > -                "keyfile offset=3D%"PRIuGRUB_SIZE", key file size=3D%"=
PRIuGRUB_SIZE"\\n",
> >
> >
> > -                cargs.cipher, cargs.hash, cargs.key_size,
> >
> >
> > -                cargs.keyfile ? cargs.keyfile : NULL,
> >
> >
> > -                cargs.keyfile_offset, cargs.keyfile_size);
> >
> >
> >
> > -   dev->modname =3D "plainmount";
> > -   dev->source_disk =3D cargs.disk;
> > -   grub_memcpy (dev->uuid, GRUB_PLAINMOUNT_UUID, sizeof (dev->uuid));
>
> I don't like this because this makes the collection of all dev uuids
>
> not unique if there are more than one plainmount volume mounted. I
>
> haven't thought about how this might cause related problems, but its a
>
> concern. Would it better to create a ramdom prefix and allow for say
>
> 256 plainmounts? Maybe use a module level static global to keep track
>
> of number of plain mounts.

I will think about this.

>
> > -   COMPILE_TIME_ASSERT (sizeof (dev->uuid) >=3D sizeof (GRUB_PLAINMOUN=
T_UUID));
> >
> > -   /* For password or keyfile */
> > -   cargs.key_data =3D grub_zalloc (GRUB_CRYPTODISK_MAX_PASSPHRASE);
> > -   if (!cargs.key_data)
> > -   {
> > -        err =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"=
));
> >
> >
> > -        goto error;
> >
> >
> > -   }
> >
> > -   /* Configure keyfile/keydisk/password */
> > -   if (cargs.keyfile)
> > -   if (grub_strchr (cargs.keyfile, '/'))
> > -        err =3D plainmount_configure_keyfile (dev, &cargs);
> >
> >
> > -   else
> > -        err =3D plainmount_configure_keydisk (dev, &cargs);
> >
> >
> > -   else /* password */
> > -   err =3D plainmount_configure_password (dev, &cargs);
> > -   if (err !=3D GRUB_ERR_NONE)
> > -   goto error;
> >
> > -   err =3D grub_cryptodisk_insert (dev, diskname, cargs.disk);
> > -   if (err =3D=3D GRUB_ERR_NONE)
> > -   {
> > -        grub_printf_ ("disk %s mounted as crypto%"PRIuGRUB_SIZE" in pl=
ain mode.\\n",
> >
> >
> > -                       dev->source, dev->id);
> >
> >
>
> This should be a grub_dprintf().

I think some text mesage should be printed to indicate the status, because =
if nothing is
printed the user will not know what happened (if we think about working in =
shell). LUKS
currently prints message 'Slot 0 opened'. I will try to add fs probe checks=
 after creating
'crypto0' device and reconsider what should be printed (or not) in differen=
t cases.

> > +error:
> >
> > -   grub_free (cargs.hash);
> > -   grub_free (cargs.cipher);
> > -   grub_free (cargs.keyfile);
> > -   grub_free (cargs.key_data);
>
> These frees should be done even if no error, otherwise you're going to
>
> have a memory leak in the successful case.

Does key_data memory must be freed to? I run a test with freeing it and
received memory error like ('Alloc bad magic') when cryptdisk.c/disk.c were
reading disk. I looked at cryptodisk internals - it appeared cryptodisk sav=
es
pointers to some of these parameters, so my impression was that this memory
is needed for cryptodisk, but may I got it wrong. I will recheck this issue=
.

> > -   if (cargs.disk)
> > -   grub_disk_close (cargs.disk);
> > -   return err;
> >
> >     +}
> >
> > +static grub_extcmd_t cmd;
> >
> > +GRUB_MOD_INIT (plainmount)
> >
> > +{
> >
> > -   cmd =3D grub_register_extcmd ("plainmount", grub_cmd_plainmount, 0,
> > -       =09      N_("[-h hash] [-c cipher] [-o offset] [-s size] "
> >
> >
> > -       =09      "[-k key-size] [-z sector-size] [-d keyfile] "
> >
> >
> > -       =09      "[-O keyfile offset] [-l keyfile-size] <SOURCE>"),
> >
> >
>
> This might be more accurate if this
>
> [-d keyfile] [-O keyfile offset] [-l keyfile-size]
>
> were prelaced by
>
> [-d keyfile [-O keyfile offset] [-l keyfile-size]]

Do you mean the entire list of arguments must be placed in []
brackets? Like [ ... [-d keyfile] ... [-l keyfile-size] ] ?

Best regards,
Maxim Fomin


