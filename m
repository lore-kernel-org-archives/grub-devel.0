Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oS2lb-0005oC-1v
	for mharc-grub-devel@gnu.org; Sat, 27 Aug 2022 16:50:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58238)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1oS2lY-0005mi-0I
 for grub-devel@gnu.org; Sat, 27 Aug 2022 16:50:52 -0400
Received: from mail-4018.proton.ch ([185.70.40.18]:20853)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1oS2lU-0000gu-So
 for grub-devel@gnu.org; Sat, 27 Aug 2022 16:50:51 -0400
Date: Sat, 27 Aug 2022 20:50:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail; t=1661633441; x=1661892641;
 bh=NdObubd0Y48j+I7Z5mHsxsBC2cBjKgMxWKxBDdMwOSA=;
 h=Date:To:From:Cc:Reply-To:Subject:Message-ID:In-Reply-To:
 References:Feedback-ID:From:To:Cc:Date:Subject:Reply-To:
 Feedback-ID:Message-ID;
 b=i7wEWKUZfezhIVv+i5mvx0h+9ToGvl6kopR3YLt7WbdAbSbdvykHHcYjG/oTiUAWX
 4ZGdTSVdZsad/IXCreOjYbMLscriQBLQ5wEWiHNzW7n+KTgmC858wu/z76Y0yBd7Px
 M8kOnQVmH1YllkkofORm5wMNEMe+nRgKvF5vpL2dKhyx4Qu5k5C/C2vXuUuV6McT75
 0jUR/ZCoMoHIqgfnB+PEc7O5tIMQVWUXFxePnFHAqNVHbfMqz4N8+mb3L2AsXHfM7k
 X1qeUthel3MgfaSYxkn/oQsxY1nawOjwdB4Z1zE5LRm6WlzvBEuVW2fAkHmcx/Zjo/
 wgxezk/NLdqrQ==
To: development@efficientek.com
From: Maxim Fomin <maxim@fomin.one>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, "ps@pks.im" <ps@pks.im>
Reply-To: Maxim Fomin <maxim@fomin.one>
Subject: Re: [PATCH v6 1/1] plainmount: Support plain encryption mode
Message-ID: <MRFM7SKA5m3d_nyhW26gqvDrXV-3nfUDAhzj4AXzxraly3DvdqVLjh7708ewYw0bPxyWg4LqeMB4A4o8v-Xq7FDmHLfakcyVWOYY0kyZRMg=@fomin.one>
In-Reply-To: <20220827120519.262d4c06@crass-HP-ZBook-15-G2>
References: <A4xXyFnWk7olgGo4EprgiU_Vez1zS5a0qiEdkWAo6CV2U8h6SBjIW9EH7tcIbTr-He_9Iw03Mb_ePxgCSk_WpEZtl8PkcV_m3_wO90kBVuI=@fomin.one>
 <20220823011417.2598923f@crass-HP-ZBook-15-G2>
 <E0MUwj-Y3ZOKmEG6Pt2fIhHnDAIhBIV0AnnNDzSseXbEo47eSX-s1Nm0FLAC8FH6lvdPVF-BYEmCl3iWery_RoohohKn9UhfcjKwPlZAk7Q=@fomin.one>
 <20220827120519.262d4c06@crass-HP-ZBook-15-G2>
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
X-List-Received-Date: Sat, 27 Aug 2022 20:50:53 -0000


------- Original Message -------
On Saturday, August 27th, 2022 at 5:05 PM, Glenn Washburn <development@effi=
cientek.com> wrote:
>=20
>=20
> On Sat, 27 Aug 2022 12:06:30 +0000
> Maxim Fomin maxim@fomin.one wrote:
>=20
> > Also, I am confused about maximum key data and password size allowed by=
 cryptomount.h. It
> > limits GRUB_CRYPTODISK_MAX_KEYLEN to 128, GRUB_CRYPTODISK_MAX_PASSPHRAS=
E to 256 and
> > GRUB_CRYPTODISK_MAX_KEYFILE_SIZE to 8192. So, it looks like the passphr=
ase (before hashing)
> > is limited to 256 bytes, when it is hashed - it is limited to hash size=
, which cannot be
> > larger than 128 bytes. Why then GRUB_CRYPTODISK_MAX_KEYFILE_SIZE is lim=
ited to 8192 bytes
> > (or bits?)? Also, if password is not hashed (-h plain) then 129 byte pa=
ssword becomes illegal,
> > because it is used directly as a key, which is limited to 128 bytes. Am=
 I correct?
>=20
>=20
> The max keyfile size 4096 bytes, and I believe that is the cryptsetup
> default compiled in maximum. Yes, an unhashed 129 byte password will be
> longer than the max key length, this is okay because it should just be
> truncated to keysize. Cryptsetup looks like it fails when the password
> using the plain hash is of length less than key size. If it is more
> than keysize, then its fine, it just copies up to keysize bytes.
>=20
> As far as keyfiles, plainmount is different than cryptomount, because
> keyfile data in plainmount is used as the encryption key, but in
> cryptomount its used as the password (ie the keyfile is hashed). I'm
> actually not sure if this conforms with cryptsetup, can you verify
> this? The documentation doesn't seem to specify.
>=20

Yes, it specified in man cryptsetup in this section:

NOTES
   Passphrase processing for PLAIN mode
       Note that no iterated hashing or salting is done in plain mode. If h=
ashing is done, it is a single direct hash. This means
       that low-entropy passphrases are easy to attack in plain mode.

       From a terminal: The passphrase is read until the first newline, i.e=
. '\n'. The input without the newline character is
       processed with the default hash or the hash specified with --hash. T=
he hash result will be truncated to the key size of the
       used cipher, or the size specified with -s.

       From stdin: Reading will continue until a newline (or until the maxi=
mum input size is reached), with the trailing newline
       stripped. The maximum input size is defined by the same compiled-in =
default as for the maximum key file size and can be
       overwritten using --keyfile-size option.

       The data read will be hashed with the default hash or the hash speci=
fied with --hash. The hash result will be truncated to
       the key size of the used cipher, or the size specified with -s.

       Note that if --key-file=3D- is used for reading the key from stdin, =
trailing newlines are not stripped from the input.

       If "plain" is used as argument to --hash, the input data will not be=
 hashed. Instead, it will be zero padded (if shorter than
       the key size) or truncated (if longer than the key size) and used di=
rectly as the binary key. This is useful for directly
       specifying a binary key. No warning will be given if the amount of d=
ata read from stdin is less than the key size.

       From a key file: It will be truncated to the key size of the used ci=
pher or the size given by -s and directly used as a
       binary key.

       WARNING: The --hash argument is being ignored. The --hash option is =
usable only for stdin input in plain mode.

       If the key file is shorter than the key, cryptsetup will quit with a=
n error. The maximum input size is defined by the same
       compiled-in default as for the maximum key file size and can be over=
written using --keyfile-size option.

Btw, it says also about keydata being truncated.

