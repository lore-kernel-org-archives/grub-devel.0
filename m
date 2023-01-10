Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFIGN-0002ZR-UD
	for mharc-grub-devel@gnu.org; Tue, 10 Jan 2023 12:18:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pFIGM-0002Yl-87
 for grub-devel@gnu.org; Tue, 10 Jan 2023 12:18:14 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pFIGK-0005Dt-Li
 for grub-devel@gnu.org; Tue, 10 Jan 2023 12:18:13 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47066 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2159157AbjAJRR7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 10 Jan 2023 18:17:59 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 10 Jan 2023 18:17:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Maxim Fomin <maxim@fomin.one>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 "development@efficientek.com" <development@efficientek.com>,
 "ps@pks.im" <ps@pks.im>
Subject: Re: [PATCH v10] plainmount: Support plain encryption mode
Message-ID: <20230110171757.fawrrwoaxdglrjb3@tomti.i.net-space.pl>
References: <PdpSaOivaW7NHjCqHLwWZnGl0rvfSouys9rD6PLz82_xDYPyeJOHQMLRWf9IztJz4qdCaJbTtaz3AHHBrLn7FmTg4zwTOO6dLcoLqnoNKUc=@fomin.one>
 <9LVQ5ute9BA-Y36g-rLr06EhBeDUHNJ6aYOf_i4EaHQvtQuOizXDdYcqAO84CbOZkQWHahxRkZ0LBeZItrbWw-LW2PgQ05ruiwkSIeM67hk=@fomin.one>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9LVQ5ute9BA-Y36g-rLr06EhBeDUHNJ6aYOf_i4EaHQvtQuOizXDdYcqAO84CbOZkQWHahxRkZ0LBeZItrbWw-LW2PgQ05ruiwkSIeM67hk=@fomin.one>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 10 Jan 2023 17:18:14 -0000

On Wed, Dec 28, 2022 at 05:47:29PM +0000, Maxim Fomin wrote:
> ------- Original Message -------
> On Wednesday, December 28th, 2022 at 5:20 PM, Maxim Fomin <maxim@fomin.one> wrote:
>
> > From e7f54a0b78353c01bf4c966f871b3e3590222743 Mon Sep 17 00:00:00 2001
> > From: Maxim Fomin maxim@fomin.one
> >
> > Date: Wed, 28 Dec 2022 13:19:36 +0000
> > Subject: [PATCH v10] plainmount: Support plain encryption mode
> >
> > This patch adds support for plain encryption mode (plain dm-crypt) via
> > new module/command named 'plainmount'.
> >
> > Signed-off-by: Maxim Fomin maxim@fomin.one
> >
> > ---
> > Interdiff against v9:
> > diff --git a/grub-core/disk/plainmount.c b/grub-core/disk/plainmount.c
> > index eabedf4c3..47e64805f 100644
> > --- a/grub-core/disk/plainmount.c
> > +++ b/grub-core/disk/plainmount.c
> > @@ -326,7 +326,7 @@ grub_cmd_plainmount (grub_extcmd_context_t ctxt, int argc, char *args)
> > * Arbitrary data keys are supported via keyfiles.
> > /
> > password_size = grub_strlen (state[OPTION_PASSWORD].arg);
> > - grub_memcpy (key_data, state[OPTION_PASSWORD].arg, password_size);
> > + grub_strcpy ((char) key_data, state[OPTION_PASSWORD].arg);
> > }
> >
> > / Set cipher mode (tested above) */
> > @@ -334,9 +334,16 @@ grub_cmd_plainmount (grub_extcmd_context_t ctxt, int argc, char **args)
> > mode++ = '\0';
> >
> > / Check cipher */
> > - if (grub_cryptodisk_setcipher (dev, cipher, mode) != GRUB_ERR_NONE)
> > + err = grub_cryptodisk_setcipher (dev, cipher, mode);
> > + if (err != GRUB_ERR_NONE)
> > {
> > - err = grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher %s"), cipher);
> > + if (err == GRUB_ERR_FILE_NOT_FOUND)
> > + err = grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher %s"), cipher);
> > + else if (err == GRUB_ERR_BAD_ARGUMENT)
> > + err = grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid mode %s"), mode);
> > + else
> > + err = grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher %s or mode %s"),
> > + cipher, mode);
> > goto fail;
> > }
> >
>
> Hi, Daniel. Unfortunately I was very busy last time and could not get back to the patch earlier.

No problem...

> I have removed one instance of memcpy() where the function operates on C string. Other calls to
> memcpy() operate on data buffers. Also, I improved error message where cipher was correct, but
> the mode was wrong. In previous version for input 'aes-xts-blah' error was 'invalid cipher aes'.

Now your patch is in the upstream. Thank you for doing this work!

Daniel

