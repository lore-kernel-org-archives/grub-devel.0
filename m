Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mPmh7-0003kG-15
	for mharc-grub-devel@gnu.org; Mon, 13 Sep 2021 10:12:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47584)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mPmh0-0003iw-IL
 for grub-devel@gnu.org; Mon, 13 Sep 2021 10:12:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38658)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mPmgx-0007Ze-TB
 for grub-devel@gnu.org; Mon, 13 Sep 2021 10:12:18 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55362 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2104723AbhIMOMG (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 13 Sep 2021 16:12:06 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 13 Sep 2021 16:12:02 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Erwan Velu <e.velu@criteo.com>
Cc: Erwan Velu <erwanaliasr1@gmail.com>, grub-devel@gnu.org,
 alexander.burmashev@oracle.com, phcoder@gmail.com
Subject: Re: [PATCH v2] kern/efi: Adding efi-watchdog command
Message-ID: <20210913141202.tjskva2minz3rsf6@tomti.i.net-space.pl>
References: <20210902165035.1986540-1-e.velu@criteo.com>
 <20210909154649.me2l7z5wn2x6zf7a@tomti.i.net-space.pl>
 <0fd67cfd-fcdd-bc2a-c532-0be66f5b0206@criteo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <0fd67cfd-fcdd-bc2a-c532-0be66f5b0206@criteo.com>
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
X-List-Received-Date: Mon, 13 Sep 2021 14:12:19 -0000

On Fri, Sep 10, 2021 at 12:34:54PM +0200, Erwan Velu wrote:
> Thanks for your review, I'll rework my patch according to your comments.
> I just kept the open points in this thread.
>
> Le 09/09/2021 à 17:46, Daniel Kiper a écrit :
> >
> > +static grub_err_t grub_efi_set_watchdog_timer(unsigned long timeout)
> > Please use grub_efi_uintn_t instead of unsigned long. However, please
> > remember that its size depends on architecture. So, it can be 32-bits or
> > 64-bits...
> I'll follow the uefi spec here so grub_efi_uintn_ is fine.

At the end of my previous email I suggested it should be u32, i.e. grub_efi_uint32_t.
I think we should stick with it and only do conversion during UEFI watchdog call.
Of course it means you have to be very careful what you get from grub_strtoul().

> > > +    The numeric code to log on a watchdog timer timeout event.
> > > +    The firmware reserves codes 0x0000 to 0xFFFF.
> > > +    Loaders and operating systems may use other timeout codes.
> > This comment says you cannot use 0xb007. I would use 0xdeadb007deadb007
> > by default. However, I would give an option to change the default by user.
>
> Stupid me ....
>
> I was wondering if the code should be configurable.
>
> In the initial patch it was the case but though this would give an easier
> command line interface to users.
>
> I mean, the aim of this code is to report mostly 'who' manipulated the
> watchdog, so sound good to me to get a value that is more grub depend than
> user centric.

The GRUB should provide default but user should be able to change it.

> > > +  */
> > Please format comments according to [2].
> >
> > > +  grub_efi_uint64_t code = 0xB007;
> > > +  grub_efi_status_t status = 0;
> > > +
> > > +  if (timeout >= 0xFFFF)
> > > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("efi-watchdog: timeout must be lower than 65535"));
> > Why do you artificially limit the timeout value? Please do not do that.
>
> Mistake of my own, make sense to remove that.

Please be aware of my note WRT grub_efi_uint32_t type above.

> > > +  if (timeout > 0)
> > > +    grub_printf("grub %s: Arming EFI watchdog at %lu seconds\n", PACKAGE_VERSION, timeout);
> > If you want debug messages please use grub_dprintf() instead of grub_printf().
>
> Maybe my print isn't ideal but I found important to warn the user a watchdog
> is armed.
>
> If the user is not informed and the watchdog fires, the user could think
> there is a hardware issue on the host.
>
> So to me, this message is mandatory to say users : "beware, the system will
> be reset within x seconds if you don't boot"

If user have problems with watchdog they can enable debugging and see what
is going on. That is why I suggested grub_dprintf() usage.

Daniel

