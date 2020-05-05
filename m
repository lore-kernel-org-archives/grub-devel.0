Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jW1Nh-00036a-5x
	for mharc-grub-devel@gnu.org; Tue, 05 May 2020 13:29:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42304)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <matthewgarrett@google.com>)
 id 1jW1Nf-00035e-H8
 for grub-devel@gnu.org; Tue, 05 May 2020 13:29:19 -0400
Received: from mail-il1-x144.google.com ([2607:f8b0:4864:20::144]:34950)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <matthewgarrett@google.com>)
 id 1jW1Ne-0000kx-MK
 for grub-devel@gnu.org; Tue, 05 May 2020 13:29:19 -0400
Received: by mail-il1-x144.google.com with SMTP id b18so3067219ilf.2
 for <grub-devel@gnu.org>; Tue, 05 May 2020 10:29:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=xy0GdGgxyPD00QqDkyUEiOPwjQ3So7k/pckviAaq4FE=;
 b=NVCV1RM5ClAIH/6mqNJ7trrSjA5zx7rqNmi1XAPBnUwH3G84JzpFtbYEhIS1TxN+Nh
 ZvBbY6NXJMbQUQyw5h7dUQ4HYy0dAKwUqNy4VxrOltngn/CwJWwyu1Lay3aCoVaHMbJS
 zx+guv1/Av6Z+kVoiQOO+cuj9PXoEMG1/W5BZh45EcYWL6/aFmmuLFyKbsnhylrBuH9Z
 PsHBYYEZZOXF3Puv5guv58xdg8/9xQmU2wWKhXQG0Szv9o3uOFLJuNAPpgxvV5LSusSF
 MenQ8NxLweqZS4NvxVqAlhDxGVmzYhllAA0Y+ndyzOX2qIRNHJC4zoQjISeDKsxWKSTP
 3AcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=xy0GdGgxyPD00QqDkyUEiOPwjQ3So7k/pckviAaq4FE=;
 b=MgTDOgat3Bl1iSbrjR8v1rZeIT9EnOASPV9H8tSxilJW71+3lXTvwRy7GpYGqFU+xq
 vCDFJLmaPHoEXPgWD8p4+iC9yvpOJf4CvZmvSYQ0L9slhSEdOs9Fn6emrpKN/tlU5EGD
 GkczE0w34QUX5Pxz4VLKx31WQgitIRhHEQAOqRkAZ1rANfeOnPBbQOUg2NRYZIq1saIK
 yIcC+nndFCQeIzoeJJAes5oSpoxE+CPvqVRdnnjIppCttBUSEMB7bLkYHv5t/HBXKyOG
 Q182fQLIShzEs/gf6eDUnzfJBJ3EPKFniqk95ltWgahFMam/Q+5yRAk1mXmiqyCWZjMt
 sqyQ==
X-Gm-Message-State: AGi0PubUyno4qAM9MjJkBvmWWC7BGfg/60uoYODBrlEDSia8IBaTO4vx
 PeNSuiXSyEvW+bg8A9ELBQ5vjLWaFYAksSwvqcpqOA==
X-Google-Smtp-Source: APiQypI4jYvugc4TUYQVRke+ITxljwe+0qzc+gd6lvUOSCwaOtsQ6YyqzZd+izTlmcgOBXehrSe2YaYjXxtYVldeJa8=
X-Received: by 2002:a92:1944:: with SMTP id e4mr5031740ilm.46.1588699756509;
 Tue, 05 May 2020 10:29:16 -0700 (PDT)
MIME-Version: 1.0
References: <20200504232132.23570-1-daniel.kiper@oracle.com>
 <20200504232132.23570-13-daniel.kiper@oracle.com>
In-Reply-To: <20200504232132.23570-13-daniel.kiper@oracle.com>
From: Matthew Garrett <mjg59@google.com>
Date: Tue, 5 May 2020 10:29:05 -0700
Message-ID: <CACdnJuszO1_aNXdgKt0_5XigC-AeuBT=gKkECszk7xX2p2TpkA@mail.gmail.com>
Subject: Re: [GRUB PATCH RFC 12/18] i386/efi: Report UEFI Secure Boot status
 to the Linux kernel
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, 
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 trenchboot-devel@googlegroups.com, 
 "the arch/x86 maintainers" <x86@kernel.org>, alexander.burmashev@oracle.com, 
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Ard Biesheuvel <ard.biesheuvel@linaro.org>, 
 "Daniel P. Smith" <dpsmith@apertussolutions.com>, eric.snowberg@oracle.com, 
 Javier Martinez Canillas <javierm@redhat.com>, kanth.ghatraju@oracle.com,
 konrad.wilk@oracle.com, 
 krystian.hebel@3mdeb.com, lukasz.hawrylko@linux.intel.com, 
 michal.zygowski@3mdeb.com, "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
 pirot.krol@3mdeb.com, 
 Peter Jones <pjones@redhat.com>, Ross Philipson <ross.philipson@oracle.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::144;
 envelope-from=matthewgarrett@google.com; helo=mail-il1-x144.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -170
X-Spam_score: -17.1
X-Spam_bar: -----------------
X-Spam_report: (-17.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001, URIBL_BLOCKED=0.001,
 USER_IN_DEF_DKIM_WL=-7.5, USER_IN_DEF_SPF_WL=-7.5 autolearn=_AUTOLEARN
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
X-List-Received-Date: Tue, 05 May 2020 17:29:19 -0000

On Mon, May 4, 2020 at 4:25 PM Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> Otherwise the kernel does not know its state and cannot enable various
> security features depending on UEFI Secure Boot.

I think this needs more context. If the kernel is loaded via the EFI
boot stub, the kernel is aware of the UEFI secure boot state. Why
duplicate this functionality in order to avoid the EFI stub?

