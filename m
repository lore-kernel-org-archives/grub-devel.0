Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kCSnq-0002Nw-TS
	for mharc-grub-devel@gnu.org; Sun, 30 Aug 2020 15:15:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33274)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hardenedarray@protonmail.com>)
 id 1kCSnp-0002Lv-35
 for grub-devel@gnu.org; Sun, 30 Aug 2020 15:15:45 -0400
Received: from mail-40135.protonmail.ch ([185.70.40.135]:23429)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hardenedarray@protonmail.com>)
 id 1kCSnm-0003ZR-Fn
 for grub-devel@gnu.org; Sun, 30 Aug 2020 15:15:44 -0400
Date: Sun, 30 Aug 2020 19:15:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail; t=1598814938;
 bh=xqAj28UvlA2J9Lda5TPoptvBZYkp2GQ8M54nJcCTB4s=;
 h=Date:To:From:Reply-To:Subject:In-Reply-To:References:From;
 b=LXTS/Y2KutRHfaPuLNoWQwekrF5gqfAcAVJfp4yuxZGfknqYw3tmlTvwUD6qLK0uV
 YfWPHMYtdJDhqmdGmWOtknhjckK+M/nV/HztyqO5c1L+08TUitnqeoalQocuS5xDiz
 GheXCHN6azj4z5v52kig5bjd9Yt/ER6YlZmVKMeo=
To: The development of GNU GRUB <grub-devel@gnu.org>
From: HardenedArray <hardenedarray@protonmail.com>
Reply-To: HardenedArray <hardenedarray@protonmail.com>
Subject: Re: Can grub-git be used to decrypt a LUKS2 encrypted partition?
 Testing Results
Message-ID: <mXuKPH4ef9Mrbyedyza4a4UBwL9sasNWb2lQca8HqTfe7Mn6XVAIFuw2JyZyoYwtz0DTFtfDxNH7xRtvPqGDd-cVHHkJmc-_NR8IsZzoqDI=@protonmail.com>
In-Reply-To: <20200830181908.GB62141@tanuki.pks.im>
References: <20200828165258.GA2097@tanuki.pks.im>
 <eUqTjqZwGIAyBtQbvNQU8oV7K2udoTycRCVryVDcEninFOu5hq4VNI6pm4APu4E4usaOKiSOdYzZ0zmMD-U48xkOufWhLgM2J6LRdrYSdwY=@protonmail.com>
 <20200829111924.GA863@ncase.pks.intern>
 <vbddZdrifPz0oHjsfUGNCnQxSj416HpSZTFyyrEXp80-bSDuHI5haK8yGUWqINpqUCQIZXLOlp0CGedm422NXmZaSYxKLmAnfu3j0YQZ_hA=@protonmail.com>
 <20200829174741.GA1010@tanuki.pks.im>
 <0d7df8e8-ceff-2ef7-9924-b2968180f7df@archlinux.org>
 <lpQpRKEtxO2etQ7J0AHouSry5Yvo6gShqXPs7bKq0LSXUVZXL9K0I7gVBC6sfFdDc7jRjdkJZK0nD8ucIFH2hmOkJkAs2Itu3pK7kIJMqik=@protonmail.com>
 <20200830181908.GB62141@tanuki.pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.135;
 envelope-from=hardenedarray@protonmail.com; helo=mail-40135.protonmail.ch
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/30 15:15:39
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
X-List-Received-Date: Sun, 30 Aug 2020 19:15:45 -0000

Hi Patrick,

Thank you for taking the time to have a look and if that LUKS2 unlocking pr=
ocess seems useful, please feel free to copypasta it, as needed.

Surely, I understand on the changing partitions part, which is why I attemp=
ted to keep `/dev/sdXYZ` as generic as possible.

Furthermore, I am locked onto your 'it's not a replacement' section of your=
 comments.

Patrick: when/if you think you can crack this puzzle, please let me know.

Only waiting upon the receipt of the game 'rules' ;p

Cheers!


=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90 Original Me=
ssage =E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90
On Sunday, August 30, 2020 6:19 PM, Patrick Steinhardt <ps@pks.im> wrote:

> On Sun, Aug 30, 2020 at 03:30:39PM +0000, HardenedArray via Grub-devel wr=
ote:
>
> > As a direct consequence of your valuable `--modules=3D` input, I have
> > taken the time and attempted to carefully document my entire LUKS2
> > unlocking encrypted /boot process for the benefit of others, similarly
> > situated.
>
> Great to have some documentation of the process, thanks!
>
> > My procedure and comments are posted at:
> > https://aur.archlinux.org/packages/grub-git/ under an intentionally
> > Five Eyes 'unlinked' nick. I know you understand.
> > Please take a moment to review my boot sequence comments within Step
> > 11 and following Step 13, both of which are in concordance with my
> > understanding of the GRUB encrypted /boot unlocking sequence.
> > If either statement needs modification, please let me know, as I do
> > not want others to adopt an incorrect understanding of how both GRUB,
> change between installation, but I guess people can figure that out on
> their own.
>
> > Patrick, I've also noted Eli's further input, immediately below.
> > Given that you now know exactly how I've encrypted / and how I unlock
> > my encrypted: /boot, swap and /, if you can indeed 'hack' a suitable
> > `grub-mkimage` command for me to test, I would be happy to test it.
>
> I currently don't have any available, sorry. I never did the custom
> config thing yet, even though it shouldn't be too hard. I hope to find
> some time in the next few days to give it a test and will report back.
>
> > However, please be sure to tell me whether you intend any such
> > `grub-mkimage` directive to be a REPLACEMENT for `grub-mkconfig` or as
> > a supplemental command.
>
> It's not a replacement of`grub-mkconfig`, but is part of what
> `grub-install` does. `grub-mkimage` will create the executable loaded by
> your bootloader, which includes any pre-loaded modules as well as the
> early boot config. `grub-mkconfig` will create the configuration that's
> used after this early boot step and is loaded when you execute `normal`.
>
> Patrick
>
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



