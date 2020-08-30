Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kCPIE-00085w-33
	for mharc-grub-devel@gnu.org; Sun, 30 Aug 2020 11:30:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57588)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hardenedarray@protonmail.com>)
 id 1kCPIB-00085h-QE
 for grub-devel@gnu.org; Sun, 30 Aug 2020 11:30:51 -0400
Received: from mail-40132.protonmail.ch ([185.70.40.132]:57898)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hardenedarray@protonmail.com>)
 id 1kCPI9-0006Cq-5M
 for grub-devel@gnu.org; Sun, 30 Aug 2020 11:30:51 -0400
Date: Sun, 30 Aug 2020 15:30:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail; t=1598801445;
 bh=uk8wUt13qXl70j5qg6vNxW7KcHy7eJvowjQRv3sJmc0=;
 h=Date:To:From:Reply-To:Subject:In-Reply-To:References:From;
 b=dESct8gHxp56ArCAwUBx9QkVusHUbxx/IshkR5NY0bLfZma8oTWwCdBzydJj/AnvO
 iZ3ZQtBFqOb3vLF7CvYJehF1P/++1yhjzQ30eHc7CgAI7Gw+aP4W3Va7PLEUA85lOo
 BiVpPrrpegcIbyQk1SUxcGWKlwS5vWRtnPvkAE+g=
To: The development of GNU GRUB <grub-devel@gnu.org>
From: HardenedArray <hardenedarray@protonmail.com>
Reply-To: HardenedArray <hardenedarray@protonmail.com>
Subject: Re: Can grub-git be used to decrypt a LUKS2 encrypted partition?
 Testing Results
Message-ID: <lpQpRKEtxO2etQ7J0AHouSry5Yvo6gShqXPs7bKq0LSXUVZXL9K0I7gVBC6sfFdDc7jRjdkJZK0nD8ucIFH2hmOkJkAs2Itu3pK7kIJMqik=@protonmail.com>
In-Reply-To: <0d7df8e8-ceff-2ef7-9924-b2968180f7df@archlinux.org>
References: <20200828165258.GA2097@tanuki.pks.im>
 <eUqTjqZwGIAyBtQbvNQU8oV7K2udoTycRCVryVDcEninFOu5hq4VNI6pm4APu4E4usaOKiSOdYzZ0zmMD-U48xkOufWhLgM2J6LRdrYSdwY=@protonmail.com>
 <20200829111924.GA863@ncase.pks.intern>
 <vbddZdrifPz0oHjsfUGNCnQxSj416HpSZTFyyrEXp80-bSDuHI5haK8yGUWqINpqUCQIZXLOlp0CGedm422NXmZaSYxKLmAnfu3j0YQZ_hA=@protonmail.com>
 <20200829174741.GA1010@tanuki.pks.im>
 <0d7df8e8-ceff-2ef7-9924-b2968180f7df@archlinux.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.132;
 envelope-from=hardenedarray@protonmail.com; helo=mail-40132.protonmail.ch
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/30 11:30:46
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 30 Aug 2020 15:30:52 -0000

Hi Patrick,

As a direct consequence of your valuable `--modules=3D` input, I have taken=
 the time and attempted to carefully document my entire LUKS2 unlocking enc=
rypted /boot process for the benefit of others, similarly situated.

My procedure and comments are posted at:  https://aur.archlinux.org/package=
s/grub-git/ under an intentionally Five Eyes 'unlinked' nick.  I know you u=
nderstand.

Please take a moment to review my boot sequence comments within Step 11 and=
 following Step 13, both of which are in concordance with my understanding =
of the GRUB encrypted /boot unlocking sequence.

If either statement needs modification, please let me know, as I do not wan=
t others to adopt an incorrect understanding of how both GRUB and the kerne=
l go about unlocking Keyslot 1, then Keyslot 0.

Patrick, I've also noted Eli's further input, immediately below.

Given that you now know exactly how I've encrypted / and how I unlock my en=
crypted:  /boot, swap and /, if you can indeed 'hack' a suitable `grub-mkim=
age` command for me to test, I would be happy to test it.

However, please be sure to tell me whether you intend any such `grub-mkimag=
e` directive to be a REPLACEMENT for `grub-mkconfig` or as a supplemental c=
ommand.

All the best...Patrick

Cheers!


=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90 Original Me=
ssage =E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90
On Sunday, August 30, 2020 1:38 AM, Eli Schwartz <eschwartz@archlinux.org> =
wrote:

> On 8/29/20 1u47 PM, Patrick Steinhardt wrote:
>
> > This is usually done automatically by GRUB when starting. But as it'll
> > not know to first decrypt the volume, it fails executing both of those
> > commands just to show you the rescue prompt afterwards. So they are lef=
t
> > to you now after manually decrypting. I could've added a note up-front
> > to spare you the hours-long research, but it got so natural to me that =
I
> > completely forgot.
> > You should be able to manually create a bootable image with GRUB with
> > `grub-mkimage`. The upside of this is that you can add your own early
> > configuration to automatically decrypt and do the `normal` dance. I
> > didn't care enought to do that myself yet, though, so I can't provide a
> > working invocation of that.
>
> Is grub-install failing to add the relevant cryptomount invocation in
> the embedded stub, due to not realizing luks2 can be decrypted like that?
>
> I wonder if you could hack this to work by relying on autodetection with
> grub-install --modules=3D"..." to force luks2 modules to be included, but
> with a luks1 "/" root partition. Then after, convert the partition
> from luks1 to luks2. The grubx64.efi image should both support luks2 due
> to manually added modules, AND automatically Do The Right Thing with the
> generic cryptomount command.
>
> -------------------------------------------------------------------------=
---------------------------------------------------------------------------=
---------------------------------------------------------------------------=
---------------------------------------------------------------------------=
---------------------------------------------------------------------------=
---------------------------------------------------------------------------=
---------------------------------------------------------------------------=
-----------
>
> Eli Schwartz
> Arch Linux Bug Wrangler and Trusted User
>
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



