Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pXnvL-00063l-IN
	for mharc-grub-devel@gnu.org; Thu, 02 Mar 2023 13:45:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pXnvJ-0005wI-N0
 for grub-devel@gnu.org; Thu, 02 Mar 2023 13:45:01 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pXnvH-0004FT-Vm
 for grub-devel@gnu.org; Thu, 02 Mar 2023 13:45:01 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54200 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2179437AbjCBSow (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Mar 2023 19:44:52 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Mar 2023 19:44:49 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: Robbie Harwood <rharwood@redhat.com>, grub-devel@gnu.org,
 Peter Jones <pjones@redhat.com>
Subject: Re: [PATCH v6 09/14] gdb: Add more support for debugging on EFI
 platforms
Message-ID: <20230302184449.lel5jocy6pfrakul@tomti.i.net-space.pl>
References: <20230110215041.1247699-1-development@efficientek.com>
 <20230110215041.1247699-10-development@efficientek.com>
 <jlgmt58kso9.fsf@redhat.com>
 <20230220210728.038264c1@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230220210728.038264c1@crass-HP-ZBook-15-G2>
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
X-List-Received-Date: Thu, 02 Mar 2023 18:45:02 -0000

On Mon, Feb 20, 2023 at 09:07:28PM -0600, Glenn Washburn wrote:
> On Mon, 20 Feb 2023 15:06:46 -0500
> Robbie Harwood <rharwood@redhat.com> wrote:
> > Glenn Washburn <development@efficientek.com> writes:
> >
> > > If the configure option --enable-efi-debug is given, then enable the
> > > printing early in EFI startup of the command needed to load symbols
> > > for the GRUB EFI kernel. This is needed because EFI firmware
> > > determines where to load the GRUB EFI at runtime, and so the
> > > relevant addresses are not known ahead of time.
> >
> > Does this actually need to be configurable as opposed to always
> > enabled where applicable?  I would want to turn it on in distro
> > builds, much like the similar patch we carry is.
>
> Daniel suggested to make it configurable, originally it wasn't. I could
> see someone annoyed with the flash of text and rather have it disabled.
> Personally, I don't care much. I don't think it makes sense to have the
> gdbinfo module configurable, it should always be enabled (which it
> isn't currently).
>
> Also, Daniel was concerned about this breaking silent boot. How does this affect things for you?
>
> > > This is not printed when secure boot is enabled.
> >
> > This will mean that any debugging first requires disabling secureboot.
> > That's potentially annoying and I'm not sure I see a security benefit
> > to doing so.
>
> This was also requested by Daniel, and I have no preference. I confess
> to not seeing a security benefit also. It also seems reasonable to
> think that it might. Perhaps Daniel has something specific in mind.

I think leaking info about the GRUB image addresses on the Secure Boot
enabled systems is not the best idea. Or do you think having this feature
enabled by default overweight potential dangers coming from its misuse?

Daniel

