Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iSJdr-00029v-QD
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2019 06:38:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:39705)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iSJdo-00023A-6m
 for grub-devel@gnu.org; Wed, 06 Nov 2019 06:38:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iSJdm-00023g-T6
 for grub-devel@gnu.org; Wed, 06 Nov 2019 06:38:24 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:54725)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iSJdm-00022l-IB
 for grub-devel@gnu.org; Wed, 06 Nov 2019 06:38:22 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52244 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1925715AbfKFLhf (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 6 Nov 2019 12:37:35 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 6 Nov 2019 12:37:33 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Max Tottenham <mtottenh@akamai.com>,
 Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>,
 Mathieu Trudel-Lapierre <mathieu.tl@gmail.com>, mjg59@google.com
Subject: Re: [PATCH] tpm: Pass unknown error as non-fatal, but debug print
 the error we got
Message-ID: <20191106113733.vrd5v2czqueyhbuv@tomti.i.net-space.pl>
References: <20191025142754.1514-1-mathieu.trudel-lapierre@canonical.com>
 <CAF_rnBTmaYMpAK9SfRvv1t+HwpRznuctjKUK=34a3vJJZcQ3xQ@mail.gmail.com>
 <7bc13635-52bd-9caa-14f5-312bffe682e2@redhat.com>
 <20191029104903.GD11778@akamai.com>
 <9e889498-9c31-fd92-eaeb-9b107d440fce@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9e889498-9c31-fd92-eaeb-9b107d440fce@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 06 Nov 2019 11:38:26 -0000

CC-ing Matthew...

On Tue, Oct 29, 2019 at 01:12:34PM +0100, Javier Martinez Canillas wrote:
> Hello Max,
>
> On 10/29/19 11:49 AM, Max Tottenham via Grub-devel wrote:
> > On 10/25, Javier Martinez Canillas wrote:
>
> [snip]
>
> >>>
> >>
> >> I think that we should go even further and make all the TPM measurement
> >> errors to be non-fatal. For example something like the following patch [0].
> >>
> >
> > This poses a slight problem. For folks who rely on TPM sealed values
> > this would potentially make the issue harder to address.
> >
>
> I fail to see how making it a non-fatal error would make this harder for users
> that rely on TPM sealed values.
>
> If the HashLogExtendEvent failed and the PCR were not extended, then the sealed
> values won't be unsealed by the TPM. So it won't be less secure for users while
> still allowing the system to boot for users that aren't relying on PCR values.
>
> And even for users that rely on it, I think that halting the boot is too extreme.
> For example a user could have a LUKS volume key sealed with a TPM but still have
> another key slot with a passphrase as fallback in case the PCR measurements fail.
>
> Even for the case you mentioned that EFI firmware could return an EFI_VOLUME_FULL
> meaning that the extend operation occurred but the event could not be written to
> the event log, then attestation software that not only check the PCR values but
> also the event logs will determine that the logs are not correct and report that
> the system is not healthy.
>
> Then you could reboot your machine enabling debug logs for grub and check if the
> call to HashLogExtendEvent is failing and what error code is returning to address
> the issue and troubleshoot.
>
> In other words, preventing the system from booting should be the last option in
> my opinion and only for situations where there is really no other choice.
>
> > Maybe a compile time (or install time) option that allows a strictness
> > policy to be set - those who don't care about TPM capability can let it
> > default to printing warnings, those who rely on keying material sealed
> > to TPM state can explicitly configure GRUB to halt the boot process on
> > error?
>
> Yes, having a compile time or runtime option to choose this could work. But
> I'm still not convinced that halting the boot process due a TPM measurement
> failure is the correct thing to do.

I full agree with Javier. So, I think that by default GRUB should print
warning about TPM failures and continue booting. Though user should have
a choice during installation to disable that behavior and enforce halt
at boot. Maybe even he/she should be able to choose which kind of errors
(numeric values) he/she is going to ignore if any. Of course we can
suggest in the docs which errors are pretty safe to ignore at boot
phase. Or even we can set a reasonable default in the GRUB config.

Daniel

