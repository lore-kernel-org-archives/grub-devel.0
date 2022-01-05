Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n4v9u-0006EB-C7
	for mharc-grub-devel@gnu.org; Tue, 04 Jan 2022 20:32:13 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42238)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n4v9s-0006E0-2G
 for grub-devel@gnu.org; Tue, 04 Jan 2022 20:32:08 -0500
Received: from [2607:f8b0:4864:20::835] (port=37752
 helo=mail-qt1-x835.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n4v9p-0007YQ-Sz
 for grub-devel@gnu.org; Tue, 04 Jan 2022 20:32:07 -0500
Received: by mail-qt1-x835.google.com with SMTP id f9so36036420qtk.4
 for <grub-devel@gnu.org>; Tue, 04 Jan 2022 17:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=qOtJegKH1zbA5fZpm0PX4a6FThXyVZrgIjN4AIuvi88=;
 b=dY/oU8Di7amhwwIKjHKofVlIL3f6PHtNIgTB8qtnPVq27Q/n/+dfTZfZB3E3Mx6AWJ
 6+0KiWtMTY8kpG5JnVTNappZHC1ZSGd5SvW/oCd/1knemz4v88Syj/K9b/b/aPAukaWa
 bthgSIBnQU4IJXgd2WkGs1lYOvfQGwhZ8huwjLFhI2a2Kcyrr34EptFO0u0pjBr3L+8+
 /Wp/XLENlMAH0M97UaITvBfYm6YlhkFQoUNSC8RSur5q9xOQvkWB31JAwaS18nqmU+Lb
 X7526SKLGJp45Z9P+vZ2Eq1kDn/nNHZiOVfvVgZq4tUPmwwGeDzV1qk4jum4NQt6k5hR
 UmeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=qOtJegKH1zbA5fZpm0PX4a6FThXyVZrgIjN4AIuvi88=;
 b=XnzCBm68tJoG3qM8wXbuZxCXBkZvAlfNc4ENCYn/Yz3x8nTpsTnjlX3Pp8KyCB54HM
 Ykp3z++Ag0edAsmtHV4tgTYfgREHNPEhKWBh4IaGqNTbXivgP00u1zYjPk5U7JgyiL7G
 C0j9GPLc8gu071tCnljQiQBgeJd/UDgtqCZ4v6e4lNh/yTLWkMV+FP/5NdU7tiNp7yiy
 cIArobtY7qVk9JBcMl+0cK/oJ2/5oE12t6Cz4JBLVnWKpwIyqaGfzZACc0M+PVMu9EDC
 H+ktVKrVKDTCOzjzXLf/1PptDttD3FsOdVWPuXZNbYQAyNF0aX7AxfVs+Utdryqgd//F
 fYTQ==
X-Gm-Message-State: AOAM530ffbFmn34MnqNT7uRHtI077x6Rg4ND5N8sJ8aZsSrEW5rsye8A
 7xE7+p883N0n7xz7WYfDIrAuJg==
X-Google-Smtp-Source: ABdhPJw7HtR7WyCCTkme6PmU/obbXJyzYMzYe9GxarP9Xbtlu2VUMBAGhjFSvD3OHzgD917AerKAHA==
X-Received: by 2002:a05:622a:411:: with SMTP id
 n17mr46311485qtx.439.1641346324757; 
 Tue, 04 Jan 2022 17:32:04 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id z14sm14854629qtw.59.2022.01.04.17.32.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 04 Jan 2022 17:32:04 -0800 (PST)
Date: Tue, 4 Jan 2022 19:31:56 -0600
From: Glenn Washburn <development@efficientek.com>
To: Dmitry <reagentoo@gmail.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel <grub-devel@gnu.org>,
 "Denis 'GNUtoo' Carikli" <GNUtoo@cyberdimension.org>, Patrick Steinhardt
 <ps@pks.im>, John Lane <john@lane.uk.net>
Subject: Re: [PATCH v8 3/7] cryptodisk: enable the backends to implement
 detached headers
Message-ID: <20220104193156.3580bcc6@crass-HP-ZBook-15-G2>
In-Reply-To: <CABqXoScW+-qnW8T8wtTygKMfEY0+-HCXsuAjYr6+pJ_mqetxXQ@mail.gmail.com>
References: <cover.1641092534.git.development@efficientek.com>
 <ee04480ba63a41ffff2ac55cfb985d0600a21ed8.1641092534.git.development@efficientek.com>
 <20220104154222.142bd77e@crass-HP-ZBook-15-G2>
 <20220104160656.18fbd917@crass-HP-ZBook-15-G2>
 <CABqXoSf2qvsO=-NvSka=SnZk8ce4+2dwLki=zR_RShiwDvWKgg@mail.gmail.com>
 <CABqXoScxMLKNm5A9NzEfZLq9p-jhZ0xdn8qS2wQmi=AzgYLzBQ@mail.gmail.com>
 <CABqXoScW+-qnW8T8wtTygKMfEY0+-HCXsuAjYr6+pJ_mqetxXQ@mail.gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::835
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=development@efficientek.com; helo=mail-qt1-x835.google.com
X-Spam_score_int: 8
X-Spam_score: 0.8
X-Spam_bar: /
X-Spam_report: (0.8 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 05 Jan 2022 01:32:08 -0000

On Wed, 5 Jan 2022 02:50:36 +0300
Dmitry <reagentoo@gmail.com> wrote:

> =D1=81=D1=80, 5 =D1=8F=D0=BD=D0=B2. 2022 =D0=B3. =D0=B2 02:30, Dmitry <re=
agentoo@gmail.com>:
>=20
> >
> >
> > =D1=81=D1=80, 5 =D1=8F=D0=BD=D0=B2. 2022 =D0=B3. =D0=B2 01:57, Dmitry <=
reagentoo@gmail.com>:
> >
> >>
> >>
> >> =D1=81=D1=80, 5 =D1=8F=D0=BD=D0=B2. 2022 =D0=B3. =D0=B2 01:07, Glenn W=
ashburn <development@efficientek.com>:
> >>
> >>> On Tue, 4 Jan 2022 15:42:22 -0600
> >>> Glenn Washburn <development@efficientek.com> wrote:
> >>>
> >>> I'm generally very pro-flexibility, but I'm not sure I like this from=
 a
> >>> user perspective. For the common case, which is detached headers in a
> >>> file, this will cause the user to do more work (create a loopback
> >>> device of the file). What's a reasonable scenario where a user would
> >>> want the detached header on a device as opposed to a file system? Am I
> >>> correct in thinking that you use such functionality?
> >>>
> >>
> >> Actually no, I only use a file for the external header, not a disk.
> >> I have now looked at the patches again and will try to state my point =
of
> >> view in
> >> more detail:
> >>
> >> I don't think the hdr_file field as it stands in the patch set is
> >> relevant. I mean
> >> the hdr_file field of type grub_file_t in the grub_cryptomount_args
> >> structure.
> >> Even the grub_disk_t type may not be relevant here. You could only pass
> >> a header file name or a disk name (as char*) through this structure. T=
his
> >> would
> >>
> >
> So, please ignore these statements. Looks like it's not valid.

I still like the idea of not having to conditionally choose to use the
disk vs. file api for reading the header. I think it would be nice for
the -H argument to be either a file or a device. It seems to me the most
logical place for this to be handled is in the cryptomount arg
handling. If a file is passed, setup a loopback device and pass that as
the header, otherwise if its a device, just open it and pass it along.
This would make cryptodisk module dependent on the loopback module,
which I don't particularly like and may not be acceptable to others.
Dnaiel do you have an opinion about this?

Also, I've looked over the code again and I don't think the benefit of
having detached headers be disk internally is that great at this point
either. If more cryptodisk backends get added that support detached
headers, then the benefit will increase.

I definitely don't want to require that a disk device be passed in as
the detached header argument to cryptomount. So I think the current
approach is acceptable and further down the road someone can propose a
patch to go in the direction you suggest. If you have an alternative
proposal that I'm not thinking of, I'm more than willing to hear it out
and modify these patches if it sounds good.

Glenn

> > reflect the essence of this structure, but further implementation the c=
ode
> >> will
> >> not be pretty in this case.
> >>
> >> I still suggest expanding the number of parameters for the recover_key
> >> function
> >> and use grub_disk_t to pass the header from the user directly.
> >>
> >
> > Although in general I'm quite satisfied with the current patch set. It
> > suits my
> > requirements. Maybe disk may be really useless and I overdid it.. It wi=
ll
> > only
> > remain to add the master key parameter in the future.
> >
> >

