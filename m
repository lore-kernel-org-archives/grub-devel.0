Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jWOup-00054o-Oq
	for mharc-grub-devel@gnu.org; Wed, 06 May 2020 14:37:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34714)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <matthewgarrett@google.com>)
 id 1jWOuo-000519-71
 for grub-devel@gnu.org; Wed, 06 May 2020 14:37:06 -0400
Received: from mail-il1-x142.google.com ([2607:f8b0:4864:20::142]:41748)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <matthewgarrett@google.com>)
 id 1jWOun-0007Ab-5Z
 for grub-devel@gnu.org; Wed, 06 May 2020 14:37:05 -0400
Received: by mail-il1-x142.google.com with SMTP id f82so2738204ilh.8
 for <grub-devel@gnu.org>; Wed, 06 May 2020 11:37:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=+SQS458OK5cEDlJQ1KUWYZtsylPRbVwiBUEmh5tlCnw=;
 b=b8R8BXxVNvZvYXXiTbMCsRpDZGgc3jvvenhNrJX604kungvLvVRc62AbdokVNOPwtL
 rsRXS/vrWau/KmBiRYzSlpvSep5rCgHY76rlEU+IaIWgxIJVQD8xU4qFhWi4h7jE3k4n
 kv6CoyiAlOzD0QtEJHJzwHXn5gozFcjpIgKgAqNJPzuZuYeyy8/i5bDL6JeF+8CjhowN
 pluwVl8T/69ZoZxC+VTWtoIheJZ+zPmaVgvIQAJFd8SJInmYqtuo6HjWHzJqLinVolMf
 FUQy4XZkxdOQbHwe870KHTZDpoGKtk3I2c2KBV9lhuwoJ1yHLT59BTow9I9fuSSxU1/s
 og7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=+SQS458OK5cEDlJQ1KUWYZtsylPRbVwiBUEmh5tlCnw=;
 b=hUy+kF6N4fQeFESZwefe1NGFKEwXvZUVCKJM0UnqMbJWo8dtgUBXmNJ5hya61AEUsv
 vR2zGFQ1qAE9YELWMeVWXPFkIetEpsesSNR2xFCZKmlbCFp3w+7m7K75zCejPPo60tBM
 gHI82hFKhBC9z4BcwQwYb0B3L152iNh12ydv4yZ7uvga3P1PCeYJQCOrmeE5BYVsb7Pe
 Ucw2b+Gi0gZ+dWuPHgJRpKO1tmUWwNrROGYEJFL7raOaRYeLgQ66kIq7HJxkbCOZr2S4
 WedhxB3ilEWcHdw2UFR7u6NyomRy0OigWkFxCXk9yzUK37TCYSIfJpjAtBy3gCFjmXu3
 Mwhg==
X-Gm-Message-State: AGi0PuabaSYVvT9YeT37tFzktiiU4kPUUpmRstd1QJil6E+naC+hU/Qv
 0pOT9oqkZ4m8uPkRtxAuqOMbxxDvRMNJ0frtzXljag==
X-Google-Smtp-Source: APiQypKxrod6BbhYUw9n6wJofRB8bXCS7KZdmIPqIP3eXq/lW+vUTQM0VHRaaNA1mibRTxoQfW+qS7CtmtAazGzb6bQ=
X-Received: by 2002:a92:aa48:: with SMTP id j69mr10794636ili.16.1588790221975; 
 Wed, 06 May 2020 11:37:01 -0700 (PDT)
MIME-Version: 1.0
References: <20200504232132.23570-1-daniel.kiper@oracle.com>
 <20200504232132.23570-13-daniel.kiper@oracle.com>
 <CACdnJuszO1_aNXdgKt0_5XigC-AeuBT=gKkECszk7xX2p2TpkA@mail.gmail.com>
 <20200506133306.xrzplgdt4cckgrqc@tomti.i.net-space.pl>
In-Reply-To: <20200506133306.xrzplgdt4cckgrqc@tomti.i.net-space.pl>
From: Matthew Garrett <mjg59@google.com>
Date: Wed, 6 May 2020 11:36:49 -0700
Message-ID: <CACdnJuvsx_sRG=TAQzcgF6E+xdpcR_e0QURH6AnBSwJxVbOE1A@mail.gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::142;
 envelope-from=matthewgarrett@google.com; helo=mail-il1-x142.google.com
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
X-List-Received-Date: Wed, 06 May 2020 18:37:06 -0000

On Wed, May 6, 2020 at 6:33 AM Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> On Tue, May 05, 2020 at 10:29:05AM -0700, Matthew Garrett wrote:
> > On Mon, May 4, 2020 at 4:25 PM Daniel Kiper <daniel.kiper@oracle.com> wrote:
> > >
> > > Otherwise the kernel does not know its state and cannot enable various
> > > security features depending on UEFI Secure Boot.
> >
> > I think this needs more context. If the kernel is loaded via the EFI
> > boot stub, the kernel is aware of the UEFI secure boot state. Why
> > duplicate this functionality in order to avoid the EFI stub?
>
> It seems to me that this issue was discussed here [1] and here [2].
> So, if you want me to improve the commit message I am OK with that.

Yes, I think just providing an explanation for why it's currently
necessary for you to duplicate this is reasonable.

