Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kVwsY-0004nf-OB
	for mharc-grub-devel@gnu.org; Fri, 23 Oct 2020 09:13:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51680)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1kVwsX-0004lH-9K
 for grub-devel@gnu.org; Fri, 23 Oct 2020 09:13:09 -0400
Received: from mail.kernel.org ([198.145.29.99]:52210)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1kVwsT-0008Ij-0b
 for grub-devel@gnu.org; Fri, 23 Oct 2020 09:13:08 -0400
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com
 [209.85.210.42])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mail.kernel.org (Postfix) with ESMTPSA id F0D84221F9
 for <grub-devel@gnu.org>; Fri, 23 Oct 2020 13:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=default; t=1603458782;
 bh=FB255QPtYI9+dDaYI4r55GJqC14tARHAROXFSsQ5GBo=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=nFT3PpfimsaJUMQyGHoXzyXptrtlHnJxJBXCY/D15yea39akO+twEUeD52A/ccp7/
 hs9dk/Y3Ff0qZ/ZrBxcBwbgbUAMOp9LB5eUBZCiyurgCx4ZNeU7IqckfNwcfg3fBSO
 RZ7XmjUpcOE1fwn/EcSiJoPFwLHofC9mDgJ4UufI=
Received: by mail-ot1-f42.google.com with SMTP id o14so1279030otj.6
 for <grub-devel@gnu.org>; Fri, 23 Oct 2020 06:13:01 -0700 (PDT)
X-Gm-Message-State: AOAM530S8Hri8DEFmpNEtO7U2Z+9/YkRcwV6t2jrg6yZa/yfDSXrcyT9
 V6HVsFS/2rlfQ1giNWmMfI+PrytBz2WnG2Pkvp0=
X-Google-Smtp-Source: ABdhPJxdwp1BUE/rr2viqldvqIg2gh3/LrpS15LMwXFV1WpgycpBUXzOAvejaV5uGSB0xwYJ6rzjJwSS1pjTzZaN4+k=
X-Received: by 2002:a05:6830:4028:: with SMTP id
 i8mr1428973ots.90.1603458781184; 
 Fri, 23 Oct 2020 06:13:01 -0700 (PDT)
MIME-Version: 1.0
References: <20201023120825.30466-1-ard.biesheuvel@arm.com>
 <20201023120825.30466-5-ard.biesheuvel@arm.com> <20201023124710.GD1664@vanye>
In-Reply-To: <20201023124710.GD1664@vanye>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Fri, 23 Oct 2020 15:12:50 +0200
X-Gmail-Original-Message-ID: <CAMj1kXFKSf0HVxLt1GdqeuErFH+r-=NxTnPV7TYjg0b-9hXj7w@mail.gmail.com>
Message-ID: <CAMj1kXFKSf0HVxLt1GdqeuErFH+r-=NxTnPV7TYjg0b-9hXj7w@mail.gmail.com>
Subject: Re: [PATCH 4/4] linux: ignore FDT unless we need to modify it
To: Leif Lindholm <leif@nuviainc.com>
Cc: Ard Biesheuvel <ard.biesheuvel@arm.com>,
 linux-efi <linux-efi@vger.kernel.org>, 
 grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=198.145.29.99; envelope-from=ardb@kernel.org;
 helo=mail.kernel.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/23 09:13:02
X-ACL-Warn: Detected OS   = Linux 3.11 and newer
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 23 Oct 2020 13:13:09 -0000

On Fri, 23 Oct 2020 at 14:47, Leif Lindholm <leif@nuviainc.com> wrote:
>
> On Fri, Oct 23, 2020 at 14:08:25 +0200, Ard Biesheuvel wrote:
> > Now that we implemented supported for the LoadFile2 protocol for initrd
> > loading, there is no longer a need to pass the initrd parameters via
> > the device tree. This means there is no longer a reason to update the
> > device tree in the first place, and so we can ignore it entirely.
>
> There is a change in behaviour here which I don't think matters, but
> I'll call it out anyway:
> If there was ever a kernel out there with an EFI stub that depended on
> a chosen node existing in the DT, and the one provide by firmware did
> not contain one, that setup would break from this *if* it didn't use
> an initrd.
>

I checked the Linux source, and the original code contributed by Roy
already contained the logic to create the /chosen node if it wants
there already. So we should be fine here.

