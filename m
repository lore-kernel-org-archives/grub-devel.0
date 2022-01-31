Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nEafr-0005kK-Sx
	for mharc-grub-devel@gnu.org; Mon, 31 Jan 2022 12:41:08 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58606)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1nEafj-0005db-Sx
 for grub-devel@gnu.org; Mon, 31 Jan 2022 12:41:01 -0500
Received: from mail-4018.proton.ch ([185.70.40.18]:28200)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1nEafd-0004Yw-VB
 for grub-devel@gnu.org; Mon, 31 Jan 2022 12:40:57 -0500
Date: Mon, 31 Jan 2022 17:40:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1643650825;
 bh=JsrwF7yTqhRcH8acxoyIXjCMCZMYS8301oBSqashoqQ=;
 h=Date:To:From:Reply-To:Subject:Message-ID:In-Reply-To:References:
 From:To:Cc;
 b=wMEd/UT97Hih7u82Je0/6f8ZyoFlfxzkY+3mKacWGEoLiF6iaL0mjz0UMdwB7JfBL
 RuQILYLvMG/lqcQkiZpHC0CsKlQFmc7co3SjaTKOGg2Pnm/gGYJV3iAYOCEp0Hfrk+
 n1NDIkTLFhMyixfdKtk8FIqzGqBLaGJL31kA6qfyb7J80tX3EJYrdc+4hMxaDcVpOi
 FZ+K+2CGAfBvcWLL2QihJ948qzaeRtNAiQ7/dF3ywMA+fq1+GTNp9BphPK3GNpJqL6
 tLOxqktVm9QuN2RoQltTIowHR1vi0L1d+VBPo6Kc5DsY8q9LuDnDOPnYypUzGliGME
 7TqXuA6Vhejxw==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Reply-To: Maxim Fomin <maxim@fomin.one>
Subject: Re: [PATCH 1/2] plainmount: Support decryption of devices encrypted
 in plain mode.
Message-ID: <DqBUvBZqJ_7NZFLV0TxBLkS9GL7czP_QvPZasuQCSEFriZQR7-2kzAhkCDlz-vuAXsYRd5-tb5g5gAunUramXqC9aJrwbNT8ulFh6SiIosQ=@fomin.one>
In-Reply-To: <73548fe6-5f26-3883-d069-33806b76bc0d@gmail.com>
References: <HQqG3ipTdbAzwGhGMlJBPk8bhJy2CKxTi6MiFYM4-xS1hePHFTDvgLvXswSRjhLmabVAN5ckbC4QZr4u1WwxsvKFxHJNoj7AnphPNDTztBI=@fomin.one>
 <73548fe6-5f26-3883-d069-33806b76bc0d@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.18; envelope-from=maxim@fomin.one;
 helo=mail-4018.proton.ch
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
X-List-Received-Date: Mon, 31 Jan 2022 17:41:05 -0000

------- Original Message -------

On Monday, January 31st, 2022 at 14:15, Milan Broz <gmazyland@gmail.com> wr=
ote:

> On 30/01/2022 20:40, Maxim Fomin wrote:
>
> > This patch introduces support for plain encryption mode (plain dm-crypt=
) via
> >
> > new module and command named 'plainmount'. The command allows to open d=
evices
> >
> > encrypted in plain mode (without LUKS) with following syntax:
> >
> > +
>
> ...
>
> > +#define GRUB_PLAINMOUNT_UUID "00000000000000000000000000000000"
> >
> > +#define GRUB_PLAINMOUNT_CIPHER "aes-cbc-essiv:sha256"
> >
> > +#define GRUB_PLAINMOUNT_DIGEST "ripemd160"
> >
> > +#define GRUB_PLAINMOUNT_KEY_SIZE 256
> >
> > +#define GRUB_PLAINMOUNT_SECTOR_SIZE 512
>
> Sooner or later we will have to change this default in cryptsetup
>
> (as ripemd and CBC mode are no longer the best options) and you
>
> you will create data corruption here (as there is no way in plain
>
> mode to check that the mode is set correctly).
>
> Not sure if it is possible, but in normal system it should be required
>
> that these parameters are set in /etc/crypttab, grub should perhaps
>
> require explicit setting them in config too?
>
> Milan

These default values can be fixed or removed altogether. Some additional po=
ints.

1. Just to clarify - mounting device in plain mode with wrong parameters (i=
t is irrelevant
whether default values or explicitly set arguments are wrong) does not case=
 data corruption
per se, data corruption requires writing to such device. And writing to unf=
ormatted device
is complicated by the fact that no command operating on files will work wit=
h such device.
User can corrupt data only if he uses some grub command which has functiona=
lity to write
arbitrary byte data to arbitrary device (like 'dd' command) at arbitrary de=
vice offset.

2. Still, solving this problem may be possible. After decryption additional=
 check can be added -
test whether some fs is recognized on target device (or some additional vir=
tual device like
'lvm' appeared). I will investigate whether this is technically possible an=
d add such checks in
the next version of the patch.

3. The question of how to keep settings (on live system) is still open beca=
use plainmount
command is not supported by grub-mkconfig yet. I agree that support in grub=
-mkconfig must
require explicit parameter setting. These parameters can be specified in /e=
tc/default/grub
like GRUB_CRYPTODISK_PLAINMOUNT_CIPHER=3Dxxx (and similar for additional pa=
rameters). Then
grub-mkconfig must be changed to recognize such variables.

Currently plainmount just processes arguments - whether they were generated=
 by mkconfig and
came from /etc/default/grub (hypothetically) or user directly edited grub.c=
fg is not in scope.

What can be done at this step is removing default arguments for cipher/hash=
/key size
- this will stimulate user to check arguments correctness. Under current im=
plementation plainmount
will silently create incorrect disk when these parameters are omiited, so s=
uch change will
impove data safety. Also, from my understanding these cipher/hash types are=
 used rarely nowadays,
(meaning these default values will likely not be used anyway) so this is ad=
ditional argument
to remove them.

Best regards,
Maxim Fomin


